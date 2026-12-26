---
metric_id: endpoint_hardening_guest_disabled
title: Endpoint - Macs with guest access disabled (Kandji)
domain: Endpoint
type: control
description: |
  A guest account lets someone use a computer or its shares without an identity of their own. Measures Macs managed by Kandji that checked in within 30 days and report on a guest access check. Compliant means every guest login and guest shared folder check reported for the Mac is passed or remediated. A serial number with several records is assessed on its most recent one.
slo: [0.95, 1.0]
weight: 0.5
controls: [CFG-002]
tags: [kandji, hardening, accounts]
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
    name IN ('Don''t allow the Guest user to log in', 'Don''t allow guests to connect to shared folders')
  GROUP BY
    device_id
)
SELECT
  d.serial_number AS resource_id,
  CASE WHEN c.passed = c.total THEN 1 ELSE 0 END AS compliance,
  COALESCE(d.device_name, d.serial_number) || CASE WHEN c.passed = c.total THEN ' - guest access disabled' ELSE ' - guest access allowed' END AS detail
FROM ranked AS d
INNER JOIN checks AS c
  ON c.device_id = d.device_id
WHERE
  d.rn = 1
