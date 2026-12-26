---
metric_id: endpoint_screenlock
title: Endpoint - Devices with a screen lock
domain: Endpoint
type: control
description: |
  The percentage of devices that are locked when unattended, so that someone
  else cannot use them.
how: |
  Measures devices checked by Drata in the last 30 days. Compliant means Drata
  reports the screen lock as enabled. Devices are identified by serial number,
  so one without a serial number is not assessed, and a serial with several
  records is assessed on its most recent one.
slo: [0.95, 1.0]
weight: 0.5
controls: [CFG-002]
tags: [drata, screen-lock, endpoint]
---
WITH ranked AS (
  SELECT
    UPPER(TRIM(serial_number)) AS key,
    name AS name,
    is_screen_lock_enabled,
    last_checked_at,

    ROW_NUMBER() OVER (
      PARTITION BY UPPER(TRIM(serial_number))
      ORDER BY CASE WHEN last_checked_at IS NULL THEN 1 ELSE 0 END, last_checked_at DESC
    ) AS rn
  FROM src_drata_devices
  WHERE
    TRIM(COALESCE(serial_number, '')) <> '' AND date_diff('day', CAST(last_checked_at AS DATE), CURRENT_DATE) <= 30
)
SELECT
  key AS resource_id,
  CASE WHEN is_screen_lock_enabled = 1 THEN 1 ELSE 0 END AS compliance,
  COALESCE(name, key) || CASE WHEN is_screen_lock_enabled = 1 THEN ' - screen lock enabled' ELSE ' - no screen lock' END AS detail
FROM ranked
WHERE
  rn = 1
