---
metric_id: logging_audit_enabled
title: Monitoring - Macs with security auditing enabled (Kandji)
domain: Monitoring
type: control
description: |
  Without an audit log there is no record to investigate after an incident. Measures Macs managed by Kandji that checked in within 30 days and report on the security auditing checks. Compliant means both enabling security auditing and setting its retention are passed or remediated, for whichever of the two the Mac reports. A serial number with several records is assessed on its most recent one.
slo: [0.95, 1.0]
weight: 0.5
controls: [LM-001]
tags: [kandji, logging, endpoint]
---
WITH ranked AS (
  SELECT
    UPPER(TRIM(serial_number)) AS serial_number,
    device_id,
    device_name,
    platform,
    ROW_NUMBER() OVER (
      PARTITION BY UPPER(TRIM(serial_number))
      ORDER BY last_check_in DESC, device_id
    ) AS rn
  FROM src_kandji_devices
  WHERE
    is_missing = 0
    AND is_removed = 0
    AND TRIM(COALESCE(serial_number, '')) <> ''
    AND platform = 'Mac'
    AND date_diff('day', CAST(last_check_in AS DATE), CURRENT_DATE) <= 30
),
checks AS (
  SELECT
    device_id,
    COUNT(*) AS total,
    COUNT(CASE WHEN status IN ('PASS', 'REMEDIATED') THEN 1 END) AS passed
  FROM src_kandji_device_parameters
  WHERE
    name IN ('Enable security auditing', 'Set retention for security auditing')
  GROUP BY
    device_id
)
SELECT
  d.serial_number AS resource_id,
  CASE WHEN c.passed = c.total THEN 1 ELSE 0 END AS compliance,
  COALESCE(d.device_name, d.serial_number) || CASE WHEN c.passed = c.total THEN ' - security auditing enabled' ELSE ' - security auditing not confirmed' END AS detail
FROM ranked AS d
INNER JOIN checks AS c
  ON c.device_id = d.device_id
WHERE
  d.rn = 1
