---
metric_id: endpoint_prevention_ransomware
title: Endpoint - Computers with CrowdStrike ransomware behaviour prevention switched on
domain: Endpoint
type: control
description: |
  Measures the percentage of computers assessed by CrowdStrike whose sensor policy has ransomware behaviour prevention enabled, which stops file encryption, backup deletion and similar ransomware activity as it happens. Compliant means the Zero Trust Assessment reports every ransomware setting that applies to the device as enabled. Devices are identified by serial number, and a serial with several assessments is assessed on its most recent one.
slo: [0.95, 1.0]
weight: 0.5
controls: [EP-001]
tags: [crowdstrike, edr, ransomware, behaviour-based]
---
WITH assessed AS (
  SELECT
    aid,
    UPPER(TRIM(system_serial_number)) AS serial_number,
    event_platform,
    ROW_NUMBER() OVER (
      PARTITION BY UPPER(TRIM(system_serial_number))
      ORDER BY CASE WHEN modified_time IS NULL THEN 1 ELSE 0 END, modified_time DESC, aid
    ) AS rn
  FROM src_crowdstrike_zero_trust_assessment
  WHERE
    TRIM(COALESCE(system_serial_number, '')) <> ''
),
signals AS (
  SELECT
    aid,
    MIN(CASE WHEN meets_criteria = 'yes' THEN 1 ELSE 0 END) AS passed,
    GROUP_CONCAT(CASE WHEN meets_criteria <> 'yes' THEN signal_name END) AS failed
  FROM src_crowdstrike_zero_trust_assessment_sensor_signals
  WHERE
    signal_name ILIKE 'Ransomware%'
  GROUP BY
    aid
)
SELECT
  a.serial_number AS resource_id,
  s.passed AS compliance,
  CASE
    WHEN s.passed = 1 THEN 'Ransomware prevention enabled (' || a.event_platform || ')'
    ELSE 'Not met (' || a.event_platform || '): ' || COALESCE(s.failed, 'unknown')
  END AS detail
FROM assessed AS a
INNER JOIN signals AS s
  ON s.aid = a.aid
WHERE
  a.rn = 1
