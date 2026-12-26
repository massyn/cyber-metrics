---
metric_id: vm_posture_aged_normal
title: Vulnerability - Normal vulnerabilities not yet aged
domain: Vulnerability
type: risk
description: |
  Open normal vulnerabilities, one row per system and CVE, that are not aged. A vulnerability is aged when its CVE has been public for more than 30 days (VM_NORMAL_AGED_DAYS). The rows that fail are the aged count.
  Urgent means the CVE is on the KEV list, or can be attacked over the network (AV:N) with no login (PR:N) and no user action (UI:N) and gives full control (C:H/I:H/A:H). Everything else is normal.
how: |
  Takes machines seen by Microsoft Defender for Endpoint in the last 30 days,
  and the vulnerabilities Defender lists against each machine. cve-db supplies
  the details that decide whether a CVE is urgent. Lists each normal
  vulnerability on each system, and it is compliant while the CVE has been
  public for no longer than the allowed days.
slo: [0.75, 0.9]
weight: 0.4
controls: [VM-005]
tags: [mde, vulnerability, urgency]
params:
  vm_normal_aged_days: 30
---
WITH hosts AS (
  SELECT coalesce(nullif(trim(device_name), ''), machine_id) || ' (' || machine_id || ')' AS host, machine_id AS host_key
  FROM src_mde_machines
  WHERE date_diff('day', CAST(last_seen AS DATE), CURRENT_DATE) <= 30
),
findings AS (
  SELECT h.host, v.cve_id,
    min(v.first_seen_timestamp) AS detected,
    min(k.published_on) AS published,
    CAST(NULL AS BOOLEAN) AS kev,
    max(v.vulnerability_severity_level) AS severity,
    bool_or(v.security_update_available) AS patchable
  FROM src_mde_machine_vulnerabilities AS v
  JOIN hosts AS h ON h.host_key = v.machine_id
  LEFT JOIN src_mde_vulnerabilities AS k ON k.vulnerability_id = v.cve_id
  WHERE v.cve_id IS NOT NULL
  GROUP BY h.host, v.cve_id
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
  host || ' | ' || cve_id AS resource_id,
  CASE WHEN date_diff('day', CAST(published AS DATE), CURRENT_DATE) <= getvariable('vm_normal_aged_days') THEN 1 ELSE 0 END AS compliance,
  'Published ' || CAST(CAST(published AS DATE) AS VARCHAR)
    || ', severity ' || coalesce(severity, 'unknown')
    || CASE WHEN patchable THEN ', patch available' ELSE ', no patch listed' END
    || coalesce(', EPSS ' || CAST(round(epss, 3) AS VARCHAR), '') AS detail
FROM scored
WHERE NOT urgent
