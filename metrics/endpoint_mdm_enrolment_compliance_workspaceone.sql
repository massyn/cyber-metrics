---
metric_id: endpoint_mdm_enrolment_compliance
title: Identity - WorkspaceOne devices compliant and uncompromised
domain: Identity
type: control
description: |
  Measures the percentage of WorkspaceOne-enrolled devices reporting a compliant policy status and no jailbreak/root compromise. Non-compliant or compromised devices bypass the security baseline enforced through MDM and represent an unmanaged access path to corporate resources. Devices are identified by serial number, so a device without one is not assessed, and a serial enrolled more than once is assessed on its most recently seen record.
slo: [0.9, 0.95]
weight: 0.6
controls: [CFG-002]
tags: [workspaceone, mdm, endpoint]
---
WITH ranked AS (
  SELECT
    UPPER(TRIM(c.serial_number)) AS serial_number,
    c.compliance_status,
    c.compromised_status,
    c.enrollment_status,
    COALESCE(c.device_friendly_name, c.device_reported_name, c.device_id) AS device_name,
    ROW_NUMBER() OVER (PARTITION BY UPPER(TRIM(c.serial_number)) ORDER BY c.last_seen DESC) AS rn
  FROM src_workspaceone_computers AS c
  WHERE
    TRIM(COALESCE(c.serial_number, '')) <> ''
)
SELECT
  serial_number AS resource_id,
  CASE
    WHEN compliance_status = 'Compliant' AND LOWER(COALESCE(compromised_status, '')) NOT IN ('true', '1') THEN 1
    ELSE 0
  END AS compliance,
  device_name || ' - ' ||
    COALESCE(compliance_status, 'Unknown status') ||
    CASE WHEN LOWER(compromised_status) IN ('true', '1') THEN ' (compromised)' ELSE '' END AS detail
FROM ranked
WHERE
  rn = 1
  AND enrollment_status = 'Enrolled'
