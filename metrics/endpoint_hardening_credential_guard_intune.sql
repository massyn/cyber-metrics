---
metric_id: endpoint_hardening_credential_guard
title: Endpoint - Windows devices running Credential Guard (Intune)
domain: Endpoint
type: control
description: |
  Credential Guard keeps sign-in secrets where malware on the device cannot read them. Measures Windows devices that synced with Intune in the last 30 days and report a Credential Guard state, leaving out those not licensed for it. Compliant means it is running. Devices are identified by name, and a name with several records is assessed on its most recent sync.
slo: [0.9, 0.95]
weight: 0.5
controls: [CFG-002]
tags: [intune, hardening, endpoint]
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
    AND TRIM(COALESCE(device_guard_credential_guard_state, '')) <> ''
    AND LOWER(device_guard_credential_guard_state) <> 'notlicensed'
)
SELECT
  device_name AS resource_id,
  CASE WHEN LOWER(device_guard_credential_guard_state) = 'running' THEN 1 ELSE 0 END AS compliance,
  'Credential Guard: ' || device_guard_credential_guard_state AS detail
FROM latest
WHERE
  rn = 1
