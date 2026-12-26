---
metric_id: dp_volume_encrypted
title: Data - Computers with encrypted volumes
domain: Data
type: risk
description: |
  The percentage of computers whose disk is encrypted, so that a lost or stolen
  device does not expose its data.
how: |
  Macs managed by Kandji that checked in within the last 30 days are considered compliant if FileVault is enabled.
slo: [0.9, 0.95]
weight: 0.5
controls: [DP-002]
tags: [kandji, encryption, endpoint]
---
SELECT
  details.device_name || ' (' || details.serial_number || ')' AS resource_id,
  CASE WHEN details.filevault_enabled IS TRUE THEN 1 ELSE 0 END AS compliance,
  CASE WHEN details.filevault_enabled IS TRUE THEN 'FileVault enabled' ELSE 'FileVault not enabled' END AS detail
FROM src_kandji_device_details AS details
JOIN src_kandji_devices AS devices ON devices.device_id = details.device_id
WHERE details.platform = 'Mac'
  AND NOT devices.is_missing AND NOT devices.is_removed
  AND CURRENT_DATE - CAST(devices.last_check_in AS DATE) <= 30
