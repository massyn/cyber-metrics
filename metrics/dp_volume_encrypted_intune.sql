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
tags: [intune, crowdstrike, encryption, endpoint]
how: |
  Measures the percentage of Windows and Mac computers managed by Intune, and synced in the last 30 days, whose disk is encrypted, so that a lost or stolen device does not expose its data. Compliant means Intune reports the device as encrypted. This source holds no serial number, so devices are identified by device name, and a name with several records is assessed on its most recent one.
---
WITH ranked AS (
  SELECT
    LOWER(TRIM(device_name)) AS key,
    device_name AS name,
    is_encrypted,
    last_sync_datetime,

    ROW_NUMBER() OVER (
      PARTITION BY LOWER(TRIM(device_name))
      ORDER BY CASE WHEN last_sync_datetime IS NULL THEN 1 ELSE 0 END, last_sync_datetime DESC
    ) AS rn
  FROM src_intune_managed_devices
  WHERE
    LOWER(operating_system) IN ('windows', 'macos') AND TRIM(COALESCE(device_name, '')) <> '' AND date_diff('day', CAST(last_sync_datetime AS DATE), CURRENT_DATE) <= 30
)
SELECT
  key AS resource_id,
  CASE WHEN is_encrypted = 1 THEN 1 ELSE 0 END AS compliance,
  CASE WHEN is_encrypted = 1 THEN 'Encrypted' ELSE 'Not encrypted' END AS detail
FROM ranked
WHERE
  rn = 1
