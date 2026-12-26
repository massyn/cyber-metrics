---
metric_id: endpoint_integrity_jailbreak
title: Endpoint - Mobile devices that are not jailbroken or rooted (Okta)
domain: Endpoint
type: control
description: |
  Measures the percentage of iOS and Android devices registered in Okta, and seen in the last 30 days, that Okta reports as not jailbroken or rooted. A compromised device can bypass the operating system's own protections, so it cannot be trusted with corporate data. Devices that do not report an integrity state are not assessed. Okta holds no serial number for most phones, so devices are identified by device name, and a name with several records is assessed on its most recent one.
slo: [0.99, 1.0]
weight: 0.5
controls: [CFG-002]
tags: [okta, integrity, mobile]
---
WITH ranked AS (
  SELECT
    LOWER(TRIM(profile_displayname)) AS key,
    profile_displayname AS name,
    profile_integrityjailbreak,
    lastupdated,

    ROW_NUMBER() OVER (
      PARTITION BY LOWER(TRIM(profile_displayname))
      ORDER BY CASE WHEN lastupdated IS NULL THEN 1 ELSE 0 END, lastupdated DESC
    ) AS rn
  FROM src_okta_devices
  WHERE
    profile_platform IN ('IOS', 'ANDROID') AND status = 'ACTIVE' AND NOT profile_integrityjailbreak IS NULL AND TRIM(COALESCE(profile_displayname, '')) <> '' AND date_diff('day', CAST(lastupdated AS DATE), CURRENT_DATE) <= 30
)
SELECT
  key AS resource_id,
  CASE WHEN profile_integrityjailbreak = 0 THEN 1 ELSE 0 END AS compliance,
  CASE WHEN profile_integrityjailbreak = 0 THEN 'Integrity intact' ELSE 'Jailbroken or rooted' END AS detail
FROM ranked
WHERE
  rn = 1
