---
metric_id: mp_coverage
title: Endpoint - Computers with a reporting anti-malware agent
domain: Endpoint
type: control
description: |
  The percentage of computers with an anti-malware agent that is healthy and
  reporting. A computer with a missing or silent agent has no working malware
  protection or detection.
slo: [0.9, 0.95]
weight: 0.5
controls: [EP-001]
tags: [sentinelone, crowdstrike, malware, endpoint]
how: |
  Measures the percentage of computers with a SentinelOne agent, that is not decommissioned, whose agent is active and has been in contact in the last 7 days. A computer with a silent or inactive agent has no working malware protection or detection. Compliant means the agent is active and was last active within 7 days. Devices are identified by serial number, so one without a serial number is not assessed, and a serial with several records is assessed on its most recent one.
---
WITH ranked AS (
  SELECT
    UPPER(TRIM(serial_number)) AS key,
    computer_name AS name,
    is_active,
    last_active_date,

    ROW_NUMBER() OVER (
      PARTITION BY UPPER(TRIM(serial_number))
      ORDER BY CASE WHEN last_active_date IS NULL THEN 1 ELSE 0 END, last_active_date DESC
    ) AS rn
  FROM src_sentinelone_agents
  WHERE
    TRIM(COALESCE(serial_number, '')) <> '' AND is_decommissioned = 0
)
SELECT
  key AS resource_id,
  CASE WHEN is_active = 1 AND NOT last_active_date IS NULL AND date_diff('day', CAST(last_active_date AS DATE), CURRENT_DATE) <= 7 THEN 1 ELSE 0 END AS compliance,
  COALESCE(name, key) || ' - ' || CASE WHEN is_active = 1 THEN 'agent active' ELSE 'agent inactive' END || ', last active: ' || COALESCE(CAST(last_active_date AS TEXT), 'never') AS detail
FROM ranked
WHERE
  rn = 1
