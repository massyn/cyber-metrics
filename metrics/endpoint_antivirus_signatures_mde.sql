---
metric_id: endpoint_antivirus_signatures
title: Endpoint - Devices with up to date anti-malware signatures (MDE)
domain: Endpoint
type: control
description: |
  Measures the percentage of devices reporting to Microsoft Defender for Endpoint, and seen in the last 30 days, whose antivirus signatures are up to date. Out of date signatures miss recent malware. Compliant means Defender reports the signature version as up to date. This source holds no serial number, so devices are identified by device name, and a name with several records is assessed on its most recent one.
slo: [0.95, 0.99]
weight: 0.6
controls: [EP-001]
tags: [mde, malware, signatures]
---
WITH ranked AS (
  SELECT
    LOWER(TRIM(device_name)) AS key,
    device_name AS name,
    av_is_signature_up_to_date,
    av_signature_update_time,
    last_seen_time,

    ROW_NUMBER() OVER (
      PARTITION BY LOWER(TRIM(device_name))
      ORDER BY CASE WHEN last_seen_time IS NULL THEN 1 ELSE 0 END, last_seen_time DESC
    ) AS rn
  FROM src_mde_device_av_info
  WHERE
    TRIM(COALESCE(device_name, '')) <> '' AND date_diff('day', CAST(last_seen_time AS DATE), CURRENT_DATE) <= 30
)
SELECT
  key AS resource_id,
  CASE WHEN av_is_signature_up_to_date = 1 THEN 1 ELSE 0 END AS compliance,
  CASE WHEN av_is_signature_up_to_date = 1 THEN 'Signatures up to date' ELSE 'Signatures out of date' END || ', last updated ' || COALESCE(CAST(av_signature_update_time AS TEXT), 'never') AS detail
FROM ranked
WHERE
  rn = 1
