---
metric_id: endpoint_passcode
title: Endpoint - Endpoints with a device password set (Duo)
domain: Endpoint
type: control
description: |
  Measures the percentage of endpoints seen by Duo in the last 30 days that are protected by a password or passcode, so that a lost or unattended device cannot be opened by anyone. Compliant means Duo reports the password status as set. This source holds no serial number, so devices are identified by device name, and a name with several records is assessed on its most recent one.
slo: [0.95, 1.0]
weight: 0.5
controls: [CFG-002]
tags: [duo, passcode, endpoint]
---
WITH ranked AS (
  SELECT
    LOWER(TRIM(computer_name)) AS key,
    computer_name AS name,
    password_status,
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
  CASE WHEN LOWER(password_status) = 'set' THEN 1 ELSE 0 END AS compliance,
  'Device password: ' || COALESCE(password_status, 'not reported') AS detail
FROM ranked
WHERE
  rn = 1
