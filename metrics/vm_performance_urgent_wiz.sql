---
metric_id: vm_performance_urgent
title: Vulnerability - Systems without overdue urgent vulnerabilities
domain: Vulnerability
type: performance
description: |
  Systems seen in the last 30 days that have no urgent vulnerability detected on them more than 14 days ago (VM_URGENT_SLA_DAYS). Urgent ones should still be patched straight away: this is the outer limit.
  Urgent means the CVE is on the KEV list, or can be attacked over the network (AV:N) with no login (PR:N) and no user action (UI:N) and gives full control (C:H/I:H/A:H). Everything else is normal.
how: |
  Takes assets with a Wiz vulnerability finding detected in the last 30 days (an
  asset that never had a finding is not listed), and findings that are open or
  in progress. cve-db supplies the details that decide whether a CVE is urgent.
  A system is compliant if no urgent vulnerability was first detected on it
  longer ago than the allowed days.
slo: [0.9, 0.95]
weight: 0.9
controls: [VM-005]
tags: [wiz, vulnerability, urgency]
params:
  vm_urgent_sla_days: 14
---
WITH hosts AS (
  -- Wiz only lists an asset against a finding, so an asset that never had one is not counted
  SELECT DISTINCT coalesce(asset_name, asset_external_id, asset_id) || ' (' || asset_id || ')' AS host, asset_id AS host_key
  FROM src_wiz_vulnerabilities
  WHERE asset_id IS NOT NULL AND date_diff('day', CAST(last_detected_at AS DATE), CURRENT_DATE) <= 30
),
findings AS (
  SELECT h.host, v.name AS cve_id,
    min(v.first_detected_at) AS detected,
    CAST(NULL AS TIMESTAMPTZ) AS published,
    bool_or(v.has_cisa_kev_exploit) AS kev,
    max(v.vendor_severity) AS severity,
    bool_or(coalesce(v.fixed_version, '') <> '') AS patchable
  FROM src_wiz_vulnerabilities AS v
  JOIN hosts AS h ON h.host_key = v.asset_id
  WHERE upper(v.status) IN ('OPEN', 'IN_PROGRESS') AND v.name IS NOT NULL
  GROUP BY h.host, v.name
),
-- Urgent: on the KEV list, or remote, no login, no user action and full control
cve AS (
  SELECT cve_id,
    min(published) AS published,
    max(TRY_CAST(epss AS DOUBLE)) AS epss,
    coalesce(bool_or(
      CAST(is_kev AS INTEGER) = 1
      OR (
        coalesce(vuln_status, '') <> 'Rejected'
        AND CAST(is_remote AS INTEGER) = 1
        AND CAST(requires_auth AS INTEGER) = 0
        AND coalesce(CAST(requires_user_interaction AS INTEGER), 0) = 0
        AND (cvss_vector LIKE '%/C:H/I:H/A:H%'
          OR cvss_vector LIKE '%/VC:H/VI:H/VA:H%'
          OR cvss_vector LIKE '%/C:C/I:C/A:C%')
      )
    ), false) AS urgent
  FROM src_cve_db_cve_summary
  WHERE cve_id IN (SELECT cve_id FROM findings)
  GROUP BY cve_id
),
scored AS (
  SELECT f.host, f.cve_id, f.detected, f.severity, f.patchable, c.epss,
    coalesce(c.published, f.published, f.detected) AS published,
    coalesce(c.urgent, false) OR coalesce(f.kev, false) AS urgent
  FROM findings AS f
  LEFT JOIN cve AS c ON c.cve_id = f.cve_id
)
SELECT
  h.host AS resource_id,
  CASE WHEN count(s.cve_id) = 0 THEN 1 ELSE 0 END AS compliance,
  CASE
    WHEN count(s.cve_id) = 0 THEN 'No overdue urgent vulnerabilities'
    ELSE CAST(count(s.cve_id) AS VARCHAR) || ' overdue urgent vulnerabilities (' || CAST(count(*) FILTER (WHERE s.patchable) AS VARCHAR) || ' patchable): '
      || array_to_string((list(s.cve_id ORDER BY s.epss DESC NULLS LAST, s.cve_id))[1:5], ', ')
      || CASE WHEN count(s.cve_id) > 5 THEN ' and more' ELSE '' END
  END AS detail
FROM (SELECT DISTINCT host FROM hosts) AS h
LEFT JOIN scored AS s
  ON s.host = h.host AND s.urgent AND date_diff('day', CAST(s.detected AS DATE), CURRENT_DATE) > getvariable('vm_urgent_sla_days')
GROUP BY h.host
