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
  Measures the percentage of Macs managed by Jamf whose last inventory update is
  within the last 30 days. Devices are identified by serial number, so one
  without a serial number is not assessed, and a serial with several records is
  assessed on its most recent one.
slo: [0.95, 0.99]
weight: 0.5
controls: [AM-004]
tags: [jamf, device-hygiene, endpoint]
---
WITH latest AS (
  SELECT
    UPPER(TRIM(serial_number)) AS serial_number,
    last_inventory_update_timestamp AS last_update,
    ROW_NUMBER() OVER (
      PARTITION BY UPPER(TRIM(serial_number))
      ORDER BY CASE WHEN last_inventory_update_timestamp IS NULL THEN 1 ELSE 0 END, last_inventory_update_timestamp DESC, computer_id
    ) AS rn
  FROM src_jamf_computers_inventory
  WHERE
    TRIM(COALESCE(serial_number, '')) <> ''
)
SELECT
  serial_number AS resource_id,
  CASE
    WHEN NOT last_update IS NULL
    AND date_diff('day', CAST(last_update AS DATE), CURRENT_DATE) <= 30
    THEN 1
    ELSE 0
  END AS compliance,
  'Last inventory update: ' || COALESCE(last_update, 'never') AS detail
FROM latest
WHERE
  rn = 1
