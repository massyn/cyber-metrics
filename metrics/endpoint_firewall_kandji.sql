---
metric_id: endpoint_firewall
title: Endpoint - Devices with the firewall enabled
domain: Endpoint
type: control
description: |
  The percentage of computers with a firewall switched on, which blocks unwanted
  inbound connections to the device.
how: |
  Measures the percentage of devices seen by Kandji in the last 30 days, and not
  missing or removed, with their firewall library items applied. Compliant means
  the device has at least one library item with 'firewall' in its name and all
  of them pass. Devices are identified by serial number, so one without a serial
  number is not assessed, and a serial with several records is assessed on its
  most recent one.
slo: [0.95, 1.0]
weight: 0.6
controls: [NS-002]
tags: [kandji, firewall, endpoint]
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
    AND date_diff('day', CAST(last_check_in AS DATE), CURRENT_DATE) <= 30
),
items AS (
  SELECT
    device_id,
    COUNT(*) AS total,
    COUNT(CASE WHEN status = 'PASS' THEN 1 END) AS passed
  FROM src_kandji_device_library_items
  WHERE
    LOWER(name) ILIKE '%firewall%'
    AND status NOT IN ('EXCLUDED', 'INCOMPATIBLE')
  GROUP BY
    device_id
)
SELECT
  d.serial_number AS resource_id,
  CASE WHEN i.total > 0 AND i.passed = i.total THEN 1 ELSE 0 END AS compliance,
  COALESCE(d.device_name, d.serial_number) || CASE WHEN i.total > 0 AND i.passed = i.total THEN ' - firewall profile applied' ELSE ' - firewall profile missing or not applied' END AS detail
FROM ranked AS d
LEFT JOIN items AS i
  ON i.device_id = d.device_id
WHERE
  d.rn = 1
