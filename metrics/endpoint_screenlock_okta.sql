---
metric_id: endpoint_screenlock
title: Endpoint - Devices with a screen lock
domain: Endpoint
type: control
description: |
  The percentage of devices that are locked when unattended, so that someone
  else cannot use them.
how: |
  Measures active Mac, Windows, iOS and Android devices registered in Okta,
  updated in the last 30 days and linked to a user. Compliant means Okta reports
  a biometric or passcode screen lock. Devices are identified by serial number,
  falling back to the display name.
slo: [0.95, 1.0]
weight: 0.5
controls: [CFG-002]
tags: [okta, screen-lock, endpoint]
---
WITH locks AS (
  SELECT
    device_id,
    MAX(CASE WHEN screenlocktype IN ('BIOMETRIC', 'PASSCODE') THEN 1 ELSE 0 END) AS locked,
    MAX(screenlocktype) AS lock_type
  FROM src_okta_device_users
  GROUP BY
    device_id
),
ranked AS (
  SELECT
    COALESCE(NULLIF(UPPER(TRIM(d.profile_serialnumber)), ''), LOWER(TRIM(d.profile_displayname))) AS key,
    d.profile_displayname AS name,
    l.locked,
    l.lock_type,
    ROW_NUMBER() OVER (
      PARTITION BY COALESCE(NULLIF(UPPER(TRIM(d.profile_serialnumber)), ''), LOWER(TRIM(d.profile_displayname)))
      ORDER BY d.lastupdated DESC
    ) AS rn
  FROM src_okta_devices AS d
  INNER JOIN locks AS l
    ON l.device_id = d.id
  WHERE
    d.status = 'ACTIVE'
    AND d.profile_platform IN ('MACOS', 'WINDOWS', 'IOS', 'ANDROID')
    AND date_diff('day', CAST(d.lastupdated AS DATE), CURRENT_DATE) <= 30
    AND (TRIM(COALESCE(d.profile_serialnumber, '')) <> '' OR TRIM(COALESCE(d.profile_displayname, '')) <> '')
)
SELECT
  key AS resource_id,
  locked AS compliance,
  COALESCE(name, key) || ' - screen lock: ' || COALESCE(lock_type, 'not reported') AS detail
FROM ranked
WHERE
  rn = 1
