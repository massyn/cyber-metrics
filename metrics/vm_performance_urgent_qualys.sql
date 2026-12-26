---
metric_id: vm_performance_urgent
title: Vulnerability - Systems without overdue urgent vulnerabilities
domain: Vulnerability
type: performance
description: |
  Systems seen in the last 30 days that have no urgent vulnerability detected on them more than 14 days ago (VM_URGENT_SLA_DAYS). Urgent ones should still be patched straight away: this is the outer limit.
  Urgent means the CVE is on the KEV list, or can be attacked over the network (AV:N) with no login (PR:N) and no user action (UI:N) and gives full control (C:H/I:H/A:H). Everything else is normal.
how: |
  Takes hosts scanned by Qualys VMDR in the last 30 days, and confirmed
  detections that are new, active or re-opened, and not ignored or disabled.
  cve-db supplies the details that decide whether a CVE is urgent. A system is
  compliant if no urgent vulnerability was first detected on it longer ago than
  the allowed days.
slo: [0.9, 0.95]
weight: 0.9
controls: [VM-005]
tags: [qualys, vulnerability, urgency]
params:
  vm_urgent_sla_days: 14
---
WITH hosts AS (
  SELECT coalesce(nullif(trim(dns_name), ''), nullif(trim(netbios_name), ''), ip, host_id) || ' (' || host_id || ')' AS host, host_id AS host_key
  FROM src_qualys_vm_hosts
  WHERE date_diff('day', CAST(last_vm_scan AS DATE), CURRENT_DATE) <= 30
),
findings AS (
  SELECT h.host, v.cve.ID AS cve_id,
    min(v.first_found) AS detected,
    min(v.published) AS published,
    CAST(NULL AS BOOLEAN) AS kev,
    CAST(max(v.severity) AS VARCHAR) AS severity,
    bool_or(v.patchable) AS patchable
  FROM (
    SELECT d.host_id, unnest(from_json(k.cve_list, '[{"ID": "VARCHAR"}]')) AS cve,
      d.first_found, k.published, d.severity, k.patchable
    FROM src_qualys_vm_detections AS d
    JOIN src_qualys_vm_knowledgebase AS k ON k.qid = d.qid
    WHERE d.status IN ('New', 'Active', 'Re-Opened')
      AND coalesce(d.detection_type, 'Confirmed') = 'Confirmed'
      AND NOT coalesce(d.is_ignored, false)
      AND NOT coalesce(d.is_disabled, false)
  ) AS v
  JOIN hosts AS h ON h.host_key = v.host_id
  GROUP BY h.host, v.cve.ID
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
