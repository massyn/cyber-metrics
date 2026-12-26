---
metric_id: mp_coverage
title: Endpoint - Computers with a reporting anti-malware agent
domain: Endpoint
type: control
description: |
  The percentage of computers with an anti-malware agent that is healthy and
  reporting. A computer with a missing or silent agent has no working malware
  protection or detection.
slo: [0.9, 0.95]
weight: 0.5
controls: [EP-001]
tags: [mde, crowdstrike, malware, endpoint]
how: |
  Measures the percentage of devices known to Microsoft Defender for Endpoint, and seen in the last 30 days, that are onboarded and have a healthy, active sensor. A device with an inactive or impaired sensor has no working malware protection or detection. Compliant means the device is onboarded and its health status is Active. This source holds no serial number, so devices are identified by device name, and a name with several records is assessed on its most recent one.
---
WITH ranked AS (
  SELECT
    LOWER(TRIM(device_name)) AS key,
    device_name AS name,
    health_status,
    onboarding_status,
    last_seen,

    ROW_NUMBER() OVER (
      PARTITION BY LOWER(TRIM(device_name))
      ORDER BY CASE WHEN last_seen IS NULL THEN 1 ELSE 0 END, last_seen DESC
    ) AS rn
  FROM src_mde_machines
  WHERE
    TRIM(COALESCE(device_name, '')) <> '' AND date_diff('day', CAST(last_seen AS DATE), CURRENT_DATE) <= 30
)
SELECT
  key AS resource_id,
  CASE WHEN health_status = 'Active' AND onboarding_status = 'Onboarded' THEN 1 ELSE 0 END AS compliance,
  'Sensor health: ' || COALESCE(health_status, 'unknown') || ', onboarding: ' || COALESCE(onboarding_status, 'unknown') AS detail
FROM ranked
WHERE
  rn = 1
