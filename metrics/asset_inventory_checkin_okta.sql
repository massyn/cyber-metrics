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
  Measures the percentage of devices registered in Okta whose last updated date
  is within the last 30 days. Devices are identified by serial number, so one
  without a serial number is not assessed, and a serial with several records is
  assessed on its most recent one.
slo: [0.95, 0.99]
weight: 0.5
controls: [AM-004]
tags: [okta, device-hygiene, endpoint]
---
WITH latest AS (
  SELECT
    UPPER(TRIM(profile_serialnumber)) AS serial_number,
    profile_displayname AS device_name,
    lastupdated AS last_seen,
    ROW_NUMBER() OVER (
      PARTITION BY UPPER(TRIM(profile_serialnumber))
      ORDER BY CASE WHEN lastupdated IS NULL THEN 1 ELSE 0 END, lastupdated DESC, id
    ) AS rn
  FROM src_okta_devices
  WHERE
    TRIM(COALESCE(profile_serialnumber, '')) <> ''
)
SELECT
  serial_number AS resource_id,
  CASE
    WHEN NOT last_seen IS NULL
    AND date_diff('day', CAST(last_seen AS DATE), CURRENT_DATE) <= 30
    THEN 1
    ELSE 0
  END AS compliance,
  COALESCE(device_name, serial_number) || ' - last updated: ' || COALESCE(last_seen, 'never') AS detail
FROM latest
WHERE
  rn = 1
