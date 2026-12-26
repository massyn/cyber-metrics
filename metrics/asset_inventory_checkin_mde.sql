---
metric_id: asset_inventory_checkin
title: Hygiene - Devices checked in within 30 days
domain: Hygiene
type: performance
description: |
  The percentage of devices that have been in contact with the tool that manages
  or monitors them in the last 30 days. A device that has gone quiet has been
  retired or lost, or is no longer managed, so the tool cannot be trusted to
  report or enforce anything on it.
how: |
  Measures the percentage of machines in Microsoft Defender for Endpoint whose
  last seen date is within the last 30 days. Devices are identified by device
  name, and a name with several records is assessed on its most recent one.
slo: [0.95, 0.99]
weight: 0.5
controls: [EP-001]
tags: [mde, device-hygiene, endpoint]
---
WITH latest AS (
  SELECT
    LOWER(TRIM(device_name)) AS device_name,
    last_seen,
    ROW_NUMBER() OVER (
      PARTITION BY LOWER(TRIM(device_name))
      ORDER BY CASE WHEN last_seen IS NULL THEN 1 ELSE 0 END, last_seen DESC, machine_id
    ) AS rn
  FROM src_mde_machines
  WHERE
    TRIM(COALESCE(device_name, '')) <> ''
)
SELECT
  device_name AS resource_id,
  CASE
    WHEN NOT last_seen IS NULL
    AND date_diff('day', CAST(last_seen AS DATE), CURRENT_DATE) <= 30
    THEN 1
    ELSE 0
  END AS compliance,
  'Last seen: ' || COALESCE(last_seen, 'never') AS detail
FROM latest
WHERE
  rn = 1
