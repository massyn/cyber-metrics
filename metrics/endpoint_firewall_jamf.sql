---
metric_id: endpoint_firewall
title: Endpoint - Devices with the firewall enabled
domain: Endpoint
type: control
description: |
  The percentage of computers with a firewall switched on, which blocks unwanted
  inbound connections to the device.
how: |
  Measures Macs in contact with Jamf in the last 30 days. Compliant means Jamf
  reports the firewall as enabled. Devices are identified by serial number, so
  one without a serial number is not assessed, and a serial with several records
  is assessed on its most recent one.
slo: [0.95, 1.0]
weight: 0.6
controls: [NS-002]
tags: [jamf, firewall, endpoint]
---
WITH ranked AS (
  SELECT
    UPPER(TRIM(serial_number)) AS key,
    hostname AS name,
    firewall_enabled,
    last_contact_time,

    ROW_NUMBER() OVER (
      PARTITION BY UPPER(TRIM(serial_number))
      ORDER BY CASE WHEN last_contact_time IS NULL THEN 1 ELSE 0 END, last_contact_time DESC
    ) AS rn
  FROM src_jamf_computers_inventory_detail
  WHERE
    TRIM(COALESCE(serial_number, '')) <> '' AND date_diff('day', CAST(last_contact_time AS DATE), CURRENT_DATE) <= 30
)
SELECT
  key AS resource_id,
  CASE WHEN firewall_enabled = 1 THEN 1 ELSE 0 END AS compliance,
  COALESCE(name, key) || CASE WHEN firewall_enabled = 1 THEN ' - firewall enabled' ELSE ' - firewall off' END AS detail
FROM ranked
WHERE
  rn = 1
