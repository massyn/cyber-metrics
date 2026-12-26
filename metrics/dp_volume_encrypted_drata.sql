---
metric_id: dp_volume_encrypted
title: Data - Computers with encrypted volumes
domain: Data
type: risk
description: |
  The percentage of computers whose disk is encrypted, so that a lost or stolen
  device does not expose its data.
slo: [0.9, 0.95]
weight: 0.5
controls: [DP-002]
tags: [drata, crowdstrike, encryption, endpoint]
how: |
  Measures the percentage of devices monitored by Drata, and checked in the last 30 days, whose disk is encrypted, so that a lost or stolen device does not expose its data. Compliant means Drata reports the device as encrypted. Devices are identified by serial number, so one without a serial number is not assessed, and a serial with several records is assessed on its most recent one.
---
WITH ranked AS (
  SELECT
    UPPER(TRIM(serial_number)) AS key,
    name AS name,
    is_encrypted,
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
  CASE WHEN is_encrypted = 1 THEN 1 ELSE 0 END AS compliance,
  COALESCE(name, key) || CASE WHEN is_encrypted = 1 THEN ' - encrypted' ELSE ' - not encrypted' END AS detail
FROM ranked
WHERE
  rn = 1
