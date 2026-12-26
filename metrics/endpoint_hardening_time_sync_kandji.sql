---
metric_id: endpoint_hardening_time_sync
title: Endpoint - Macs setting date and time automatically (Kandji)
domain: Endpoint
type: control
description: |
  Logs can only be lined up across systems when device clocks agree. Measures Macs managed by Kandji that checked in within 30 days and report on the automatic date and time check. Compliant means Kandji reports the check as passed or remediated. A serial number with several records is assessed on its most recent one.
slo: [0.95, 1.0]
weight: 0.3
controls: [LM-002]
tags: [kandji, hardening, logging]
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
    name = 'Ensure date and time is set automatically'
  GROUP BY
    device_id
)
SELECT
  d.serial_number AS resource_id,
  CASE WHEN c.passed = c.total THEN 1 ELSE 0 END AS compliance,
  COALESCE(d.device_name, d.serial_number) || CASE WHEN c.passed = c.total THEN ' - time set automatically' ELSE ' - time not set automatically' END AS detail
FROM ranked AS d
INNER JOIN checks AS c
  ON c.device_id = d.device_id
WHERE
  d.rn = 1
