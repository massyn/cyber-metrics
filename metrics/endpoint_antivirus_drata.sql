---
metric_id: endpoint_antivirus
title: Endpoint - Devices with anti-malware installed (Drata)
domain: Endpoint
type: control
description: |
  Measures the percentage of devices monitored by Drata, and checked in the last 30 days, that have anti-malware software installed. A device without it has nothing to detect or stop malware that reaches it. Compliant means Drata reports an antivirus as installed. Devices are identified by serial number, so one without a serial number is not assessed, and a serial with several records is assessed on its most recent one.
slo: [0.95, 1.0]
weight: 0.6
controls: [EP-001]
tags: [drata, malware, endpoint]
---
WITH ranked AS (
  SELECT
    UPPER(TRIM(serial_number)) AS key,
    name AS name,
    is_antivirus_installed,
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
  CASE WHEN is_antivirus_installed = 1 THEN 1 ELSE 0 END AS compliance,
  COALESCE(name, key) || CASE WHEN is_antivirus_installed = 1 THEN ' - anti-malware installed' ELSE ' - no anti-malware' END AS detail
FROM ranked
WHERE
  rn = 1
