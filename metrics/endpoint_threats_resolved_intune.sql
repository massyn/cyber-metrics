---
metric_id: endpoint_threats_resolved
title: Endpoint - Threats resolved on devices
domain: Endpoint
type: control
description: |
  The percentage of devices or detections with no malware threat left to deal
  with. Malware still active on a device is an incident that has not been
  handled.
how: |
  Measures Windows devices that synced with Intune in the last 30 days and
  report a malware count. Compliant means no active malware. Devices are
  identified by device name, and a name with several records is assessed on its
  most recent one.
slo: [0.98, 1.0]
weight: 0.8
controls: [IR-001]
tags: [intune, malware, endpoint]
---
WITH latest AS (
  SELECT
    LOWER(TRIM(device_name)) AS device_name,
    device_guard_credential_guard_state,
    windows_active_malware_count,
    ROW_NUMBER() OVER (
      PARTITION BY LOWER(TRIM(device_name))
      ORDER BY last_sync_datetime DESC, device_id
    ) AS rn
  FROM src_intune_managed_device_detail
  WHERE
    operating_system = 'Windows'
    AND TRIM(COALESCE(device_name, '')) <> ''
    AND date_diff('day', CAST(last_sync_datetime AS DATE), CURRENT_DATE) <= 30
    AND windows_active_malware_count IS NOT NULL
)
SELECT
  device_name AS resource_id,
  CASE WHEN windows_active_malware_count = 0 THEN 1 ELSE 0 END AS compliance,
  CAST(windows_active_malware_count AS TEXT) || ' active malware' AS detail
FROM latest
WHERE
  rn = 1
