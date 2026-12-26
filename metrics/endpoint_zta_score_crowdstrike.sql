---
metric_id: endpoint_zta_score
title: Configuration - Computers with a good CrowdStrike Zero Trust Assessment score
domain: Configuration
type: control
description: |
  Measures the percentage of computers whose CrowdStrike Zero Trust Assessment overall score is at least 80 out of 99. The score combines the operating system and sensor configuration signals into one number, so a low score points to a computer that is not set up to the standard the rest of the fleet is. Compliant means an overall score of 80 or more. Devices are identified by serial number, and a serial with several assessments is assessed on its most recent one.
slo: [0.9, 0.95]
weight: 0.5
controls: [CFG-002]
tags: [crowdstrike, hardening, endpoint]
---
WITH assessed AS (
  SELECT
    UPPER(TRIM(system_serial_number)) AS serial_number,
    event_platform,
    assessment_overall,
    ROW_NUMBER() OVER (
      PARTITION BY UPPER(TRIM(system_serial_number))
      ORDER BY CASE WHEN modified_time IS NULL THEN 1 ELSE 0 END, modified_time DESC, aid
    ) AS rn
  FROM src_crowdstrike_zero_trust_assessment
  WHERE
    TRIM(COALESCE(system_serial_number, '')) <> ''
    AND NOT assessment_overall IS NULL
)
SELECT
  serial_number AS resource_id,
  CASE WHEN assessment_overall >= 80 THEN 1 ELSE 0 END AS compliance,
  'Zero Trust Assessment score ' || CAST(assessment_overall AS TEXT) || ' (' || event_platform || ')' AS detail
FROM assessed
WHERE
  rn = 1
