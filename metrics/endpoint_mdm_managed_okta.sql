---
metric_id: endpoint_mdm_managed
title: Operations - Devices managed (Okta)
domain: Operations
type: performance
description: |
  Measures the percentage of active devices (seen within the last 30 days) that are under management and security controls via Okta Device Management. Okta records management status per user of a device, so a device counts as managed when any of its users' links is managed. Devices are identified by serial number, so a device without one is not assessed, and a serial with several Okta records is assessed on the most recently updated one. Unmanaged devices represent significant blind spots since they lack enforced security policies, verified configurations, and cannot be remotely monitored or remediated if compromised.
slo: [0.9, 0.95]
weight: 0.5
controls: [AM-004]
tags: [okta, mdm, endpoint]
---
WITH links AS (
  SELECT
    du.device_id,
    MAX(CASE WHEN du.managementstatus = 'MANAGED' THEN 1 ELSE 0 END) AS managed,
    MAX(du.managementstatus) AS status
  FROM src_okta_device_users AS du
  INNER JOIN src_okta_users AS u
    ON du.user_id = u.id
  WHERE
    NOT u.profile_login IS NULL
  GROUP BY
    du.device_id
),
ranked AS (
  SELECT
    UPPER(TRIM(d.profile_serialnumber)) AS serial_number,
    d.lastupdated,
    l.managed,
    l.status,
    COALESCE(d.profile_platform, 'Unknown Platform') || CASE
      WHEN NOT d.profile_manufacturer IS NULL AND NOT d.profile_model IS NULL
      THEN ' (' || d.profile_manufacturer || ' ' || d.profile_model || ')'
      WHEN NOT d.profile_manufacturer IS NULL
      THEN ' (' || d.profile_manufacturer || ')'
      WHEN NOT d.profile_model IS NULL
      THEN ' (' || d.profile_model || ')'
      ELSE ''
    END AS label,
    ROW_NUMBER() OVER (PARTITION BY UPPER(TRIM(d.profile_serialnumber)) ORDER BY d.lastupdated DESC) AS rn
  FROM src_okta_devices AS d
  INNER JOIN links AS l
    ON l.device_id = d.id
  WHERE
    TRIM(COALESCE(d.profile_serialnumber, '')) <> ''
    AND NOT d.lastupdated IS NULL
)
SELECT
  serial_number AS resource_id,
  CASE WHEN managed = 1 THEN 1 ELSE 0 END AS compliance,
  CASE
    WHEN managed = 1
    THEN label
    WHEN NOT status IS NULL
    THEN status || ' - ' || label
    ELSE 'Device management status unknown - ' || label
  END AS detail
FROM ranked
WHERE
  rn = 1
  AND date_diff('day', CAST(lastupdated AS DATE), CURRENT_DATE) <= 30
