---
metric_id: mp_coverage
title: Endpoint - Computers with a reporting anti-malware agent
domain: Endpoint
type: control
description: |
  The percentage of computers with an anti-malware agent that is healthy and
  reporting. A computer with a missing or silent agent has no working malware
  protection or detection.
how: |
  Find all computers managed by Kandji (checked in within the last 30 days) or
  Workspace ONE (enrolled and seen within the last 30 days), and match them by
  serial number to CrowdStrike hosts. Computers are considered compliant if the
  CrowdStrike sensor has reported in within the last 7 days and is not in
  reduced functionality mode.
slo: [0.9, 0.95]
weight: 0.5
controls: [EP-001]
tags: [crowdstrike, malware, endpoint]
---
WITH inventory AS (
  SELECT upper(serial_number) AS serial, device_name AS name, 'Kandji' AS source
  FROM src_kandji_devices
  WHERE NOT is_missing AND NOT is_removed
    AND CURRENT_DATE - CAST(last_check_in AS DATE) <= 30
  UNION ALL
  SELECT upper(serial_number), device_friendly_name, 'Workspace ONE'
  FROM src_workspaceone_computers
  WHERE enrollment_status = 'ENROLLED'
    AND CURRENT_DATE - CAST(last_seen AS DATE) <= 30
),
devices AS (
  SELECT serial, any_value(name) AS name, string_agg(DISTINCT source, ', ') AS sources
  FROM inventory
  WHERE serial IS NOT NULL AND serial <> ''
  GROUP BY serial
),
sensors AS (
  SELECT upper(serial_number) AS serial,
         max(last_seen) AS last_seen,
         arg_max(reduced_functionality_mode, last_seen) AS reduced_functionality_mode
  FROM src_crowdstrike_hosts
  GROUP BY 1
)
SELECT
  devices.name || ' (' || devices.serial || ')' AS resource_id,
  CASE
    WHEN sensors.serial IS NULL THEN 0
    WHEN CURRENT_DATE - CAST(sensors.last_seen AS DATE) > 7 THEN 0
    WHEN sensors.reduced_functionality_mode IS TRUE THEN 0
    ELSE 1
  END AS compliance,
  CASE
    WHEN sensors.serial IS NULL THEN 'No CrowdStrike sensor (serial ' || devices.serial || ', managed by ' || devices.sources || ')'
    WHEN CURRENT_DATE - CAST(sensors.last_seen AS DATE) > 7 THEN 'CrowdStrike sensor last seen ' || CAST(CAST(sensors.last_seen AS DATE) AS VARCHAR)
    WHEN sensors.reduced_functionality_mode IS TRUE THEN 'CrowdStrike sensor in reduced functionality mode'
    ELSE 'CrowdStrike sensor reporting'
  END AS detail
FROM devices
LEFT JOIN sensors ON sensors.serial = devices.serial
