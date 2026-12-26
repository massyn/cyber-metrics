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
tags: [jamf, crowdstrike, encryption, endpoint]
how: |
  Measures the percentage of Macs managed by Jamf, and in contact in the last 30 days, whose disk is encrypted with FileVault, so that a lost or stolen laptop does not expose its data. Compliant means the boot partition FileVault 2 state is ENCRYPTED. Devices are identified by serial number, so one without a serial number is not assessed, and a serial with several records is assessed on its most recent one.
---
WITH ranked AS (
  SELECT
    UPPER(TRIM(serial_number)) AS key,
    hostname AS name,
    boot_partition_filevault2_state,
    last_contact_time,

    ROW_NUMBER() OVER (
      PARTITION BY UPPER(TRIM(serial_number))
      ORDER BY CASE WHEN last_contact_time IS NULL THEN 1 ELSE 0 END, last_contact_time DESC
    ) AS rn
  FROM src_jamf_computers_inventory_detail
  WHERE
    TRIM(COALESCE(serial_number, '')) <> '' AND date_diff('day', CAST(last_contact_time AS DATE), CURRENT_DATE) <= 30
)
SELECT
  key AS resource_id,
  CASE WHEN UPPER(boot_partition_filevault2_state) = 'ENCRYPTED' THEN 1 ELSE 0 END AS compliance,
  COALESCE(name, key) || ' - FileVault state: ' || COALESCE(boot_partition_filevault2_state, 'not reported') AS detail
FROM ranked
WHERE
  rn = 1
