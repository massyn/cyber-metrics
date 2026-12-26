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
tags: [duo, crowdstrike, encryption, endpoint]
how: |
  Measures the percentage of endpoints seen by Duo in the last 30 days whose disk is encrypted, so that a lost or stolen device does not expose its data. Compliant means Duo reports the disk encryption status as on or encrypted. This source holds no serial number, so devices are identified by device name, and a name with several records is assessed on its most recent one.
---
WITH ranked AS (
  SELECT
    LOWER(TRIM(computer_name)) AS key,
    computer_name AS name,
    disk_encryption_status,
    last_updated,

    ROW_NUMBER() OVER (
      PARTITION BY LOWER(TRIM(computer_name))
      ORDER BY CASE WHEN last_updated IS NULL THEN 1 ELSE 0 END, last_updated DESC
    ) AS rn
  FROM src_duo_endpoints
  WHERE
    TRIM(COALESCE(computer_name, '')) <> '' AND date_diff('day', CAST(last_updated AS DATE), CURRENT_DATE) <= 30
)
SELECT
  key AS resource_id,
  CASE WHEN LOWER(disk_encryption_status) IN ('on', 'encrypted') THEN 1 ELSE 0 END AS compliance,
  'Disk encryption: ' || COALESCE(disk_encryption_status, 'not reported') AS detail
FROM ranked
WHERE
  rn = 1
