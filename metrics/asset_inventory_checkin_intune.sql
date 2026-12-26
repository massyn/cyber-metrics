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
  Measures the percentage of devices managed by Intune whose last sync is within
  the last 30 days. Devices are identified by device name, and a name with
  several records is assessed on its most recent one.
slo: [0.95, 0.99]
weight: 0.5
controls: [AM-004]
tags: [intune, device-hygiene, endpoint]
---
WITH latest AS (
  SELECT
    LOWER(TRIM(device_name)) AS device_name,
    last_sync_datetime,
    ROW_NUMBER() OVER (
      PARTITION BY LOWER(TRIM(device_name))
      ORDER BY CASE WHEN last_sync_datetime IS NULL THEN 1 ELSE 0 END, last_sync_datetime DESC, device_id
    ) AS rn
  FROM src_intune_managed_devices
  WHERE
    TRIM(COALESCE(device_name, '')) <> ''
)
SELECT
  device_name AS resource_id,
  CASE
    WHEN NOT last_sync_datetime IS NULL
    AND date_diff('day', CAST(last_sync_datetime AS DATE), CURRENT_DATE) <= 30
    THEN 1
    ELSE 0
  END AS compliance,
  'Last sync: ' || COALESCE(last_sync_datetime, 'never') AS detail
FROM latest
WHERE
  rn = 1
