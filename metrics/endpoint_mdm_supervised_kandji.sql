---
metric_id: endpoint_mdm_supervised
title: Endpoint - Macs supervised for remote lock and wipe (Kandji)
domain: Endpoint
type: control
description: |
  A lost or stolen laptop has to be lockable and erasable from a distance, and supervision gives device management that control. Measures Macs managed by Kandji that checked in within 30 days. Compliant means Kandji reports the Mac as supervised. A serial number with several records is assessed on its most recent one.
slo: [0.9, 0.95]
weight: 0.5
controls: [AM-004]
tags: [kandji, mdm, endpoint]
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
  CASE WHEN x.is_supervised = 1 THEN 1 ELSE 0 END AS compliance,
  COALESCE(d.device_name, d.serial_number) || CASE WHEN x.is_supervised = 1 THEN ' - supervised' ELSE ' - not supervised' END AS detail
FROM ranked AS d
INNER JOIN src_kandji_device_details AS x
  ON x.device_id = d.device_id
WHERE
  d.rn = 1
