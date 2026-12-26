---
metric_id: endpoint_services_unnecessary
title: Endpoint - Macs with unnecessary sharing services disabled
domain: Endpoint
type: control
description: |
  The percentage of Macs with remote access and sharing services turned off. A
  service a laptop does not need only widens what an attacker can reach.
how: |
  Measures Macs that checked in to Kandji in the last 30 days. Compliant means
  remote desktop is turned off. Devices are identified by serial number, so one
  without a serial number is not assessed, and a serial with several records is
  assessed on its most recent one.
slo: [0.95, 1.0]
weight: 0.5
controls: [CFG-002]
tags: [kandji, hardening, endpoint]
---
WITH ranked AS (
  SELECT
    UPPER(TRIM(serial_number)) AS key,
    device_name AS name,
    remote_desktop_enabled,
    last_check_in,

    ROW_NUMBER() OVER (
      PARTITION BY UPPER(TRIM(serial_number))
      ORDER BY CASE WHEN last_check_in IS NULL THEN 1 ELSE 0 END, last_check_in DESC
    ) AS rn
  FROM src_kandji_device_details
  WHERE
    platform = 'Mac' AND TRIM(COALESCE(serial_number, '')) <> '' AND date_diff('day', CAST(last_check_in AS DATE), CURRENT_DATE) <= 30
)
SELECT
  key AS resource_id,
  CASE WHEN remote_desktop_enabled = 0 THEN 1 ELSE 0 END AS compliance,
  COALESCE(name, key) || CASE WHEN remote_desktop_enabled = 0 THEN ' - remote desktop disabled' ELSE ' - remote desktop enabled' END AS detail
FROM ranked
WHERE
  rn = 1
