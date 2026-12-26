---
metric_id: endpoint_firewall
title: Endpoint - Devices with the firewall enabled
domain: Endpoint
type: control
description: |
  The percentage of computers with a firewall switched on, which blocks unwanted
  inbound connections to the device.
how: |
  Measures endpoints seen by Duo in the last 30 days. Compliant means Duo
  reports the firewall as on. Devices are identified by device name, and a name
  with several records is assessed on its most recent one.
slo: [0.95, 1.0]
weight: 0.6
controls: [NS-002]
tags: [duo, firewall, endpoint]
---
WITH ranked AS (
  SELECT
    LOWER(TRIM(computer_name)) AS key,
    computer_name AS name,
    firewall_status,
    last_updated,

    ROW_NUMBER() OVER (
      PARTITION BY LOWER(TRIM(computer_name))
      ORDER BY CASE WHEN last_updated IS NULL THEN 1 ELSE 0 END, last_updated DESC
    ) AS rn
  FROM src_duo_endpoints
  WHERE
    TRIM(COALESCE(computer_name, '')) <> '' AND date_diff('day', CAST(last_updated AS DATE), CURRENT_DATE) <= 30
)
SELECT
  key AS resource_id,
  CASE WHEN LOWER(firewall_status) = 'on' THEN 1 ELSE 0 END AS compliance,
  'Firewall: ' || COALESCE(firewall_status, 'not reported') AS detail
FROM ranked
WHERE
  rn = 1
