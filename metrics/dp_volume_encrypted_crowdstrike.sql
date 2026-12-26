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
tags: [crowdstrike, encryption, endpoint]
how: |
  Measures the percentage of Macs assessed by CrowdStrike whose disk is encrypted with FileVault, so that a lost or stolen laptop does not expose its data. Compliant means the Zero Trust Assessment reports FileVault as enabled. Devices are identified by serial number, and a serial with several assessments is assessed on its most recent one.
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
  FROM src_crowdstrike_zero_trust_assessment_os_signals
  WHERE
    signal_name = 'FileVault'
  GROUP BY
    aid
)
SELECT
  a.serial_number AS resource_id,
  s.passed AS compliance,
  CASE
    WHEN s.passed = 1 THEN 'FileVault enabled (' || a.event_platform || ')'
    ELSE 'Not met (' || a.event_platform || '): ' || COALESCE(s.failed, 'unknown')
  END AS detail
FROM assessed AS a
INNER JOIN signals AS s
  ON s.aid = a.aid
WHERE
  a.rn = 1
