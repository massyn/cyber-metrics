---
metric_id: endpoint_firewall
title: Endpoint - Devices with the firewall enabled
domain: Endpoint
type: control
description: |
  The percentage of computers with a firewall switched on, which blocks unwanted
  inbound connections to the device.
how: |
  Measures Macs assessed by CrowdStrike. Compliant means the Zero Trust
  Assessment reports the application firewall as enabled. Devices are identified
  by serial number, so one without a serial number is not assessed, and a serial
  with several records is assessed on its most recent one.
slo: [0.95, 1.0]
weight: 0.6
controls: [NS-002]
tags: [crowdstrike, firewall, endpoint]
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
    signal_name = 'Application Firewall'
  GROUP BY
    aid
)
SELECT
  a.serial_number AS resource_id,
  s.passed AS compliance,
  CASE
    WHEN s.passed = 1 THEN 'Application firewall enabled (' || a.event_platform || ')'
    ELSE 'Not met (' || a.event_platform || '): ' || COALESCE(s.failed, 'unknown')
  END AS detail
FROM assessed AS a
INNER JOIN signals AS s
  ON s.aid = a.aid
WHERE
  a.rn = 1
