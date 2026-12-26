---
metric_id: encryption_disk_recovery_key
title: Data - Macs with the FileVault recovery key escrowed (Kandji)
domain: Data
type: control
description: |
  An encrypted disk whose recovery key is not held centrally can be lost for good when a password is forgotten or a person leaves. Measures Macs managed by Kandji that checked in within 30 days with FileVault enabled. Compliant means Kandji holds the recovery key. A serial number with several records is assessed on its most recent one.
slo: [0.95, 1.0]
weight: 0.4
controls: [IAM-007]
tags: [kandji, encryption, endpoint]
---
WITH ranked AS (
  SELECT
    UPPER(TRIM(serial_number)) AS serial_number,
    device_id,
    device_name,
    platform,
    ROW_NUMBER() OVER (
      PARTITION BY UPPER(TRIM(serial_number))
      ORDER BY last_check_in DESC, device_id
    ) AS rn
  FROM src_kandji_devices
  WHERE
    is_missing = 0
    AND is_removed = 0
    AND TRIM(COALESCE(serial_number, '')) <> ''
    AND platform = 'Mac'
    AND date_diff('day', CAST(last_check_in AS DATE), CURRENT_DATE) <= 30
)
SELECT
  d.serial_number AS resource_id,
  CASE WHEN x.filevault_recovery_key_escrowed = 1 THEN 1 ELSE 0 END AS compliance,
  COALESCE(d.device_name, d.serial_number) || CASE WHEN x.filevault_recovery_key_escrowed = 1 THEN ' - recovery key escrowed' ELSE ' - recovery key not escrowed' END AS detail
FROM ranked AS d
INNER JOIN src_kandji_device_details AS x
  ON x.device_id = d.device_id
WHERE
  d.rn = 1
  AND x.filevault_enabled = 1
