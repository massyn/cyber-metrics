---
metric_id: endpoint_hardening_os
title: Endpoint - Computers with the operating system exploit protections enabled (CrowdStrike)
domain: Endpoint
type: control
description: |
  Measures the percentage of computers assessed by CrowdStrike that have the operating system's own exploit protections switched on, which are Gatekeeper and System Integrity Protection on a Mac, and Credential Guard, Hypervisor Code Integrity, Kernel Mode Code Integrity and Secure Boot on Windows. These make common attacks harder to run. Compliant means the Zero Trust Assessment reports every one that applies as enabled. Devices are identified by serial number, and a serial with several assessments is assessed on its most recent one.
slo: [0.9, 0.95]
weight: 0.5
controls: [CFG-002]
tags: [crowdstrike, hardening, anti-exploitation, endpoint]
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
    signal_name IN ('Gatekeeper', 'System Integrity Protection (SIP)', 'Credential Guard', 'Hypervisor Code Integrity', 'Kernel Mode Code Integrity (KMCI)', 'Secure Boot')
  GROUP BY
    aid
)
SELECT
  a.serial_number AS resource_id,
  s.passed AS compliance,
  CASE
    WHEN s.passed = 1 THEN 'OS exploit protections enabled (' || a.event_platform || ')'
    ELSE 'Not met (' || a.event_platform || '): ' || COALESCE(s.failed, 'unknown')
  END AS detail
FROM assessed AS a
INNER JOIN signals AS s
  ON s.aid = a.aid
WHERE
  a.rn = 1
