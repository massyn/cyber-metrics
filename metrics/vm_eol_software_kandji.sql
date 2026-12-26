---
metric_id: vm_eol_software
title: Vulnerability - Systems running vendor-supported software
domain: Vulnerability
type: risk
description: |
  The percentage of Macs running a macOS version that is still supported. An
  unsupported version no longer receives fixes for new vulnerabilities. Windows
  and installed applications are not covered yet.
how: |
  Find all Macs managed by Kandji that checked in within the last 30 days and
  match their macOS version to its release cycle on https://endoflife.date/.
  Macs are considered compliant if their macOS release is still supported.
  Windows and installed applications are not covered yet.
slo: [0.9, 0.95]
weight: 0.8
controls: [AM-006]
tags: [kandji, end-of-life, endpoint]
---
WITH macs AS (
  SELECT details.device_name || ' (' || details.serial_number || ')' AS device_name, details.os_version
  FROM src_kandji_device_details AS details
  JOIN src_kandji_devices AS devices ON devices.device_id = details.device_id
  WHERE details.platform = 'Mac'
    AND NOT devices.is_missing AND NOT devices.is_removed
    AND CURRENT_DATE - CAST(devices.last_check_in AS DATE) <= 30
),
cycles AS (
  SELECT cycle, label, is_eol, eol_from
  FROM src_endoflife_cycles
  WHERE product = 'macos'
)
SELECT
  macs.device_name AS resource_id,
  CASE WHEN cycles.cycle IS NOT NULL AND NOT coalesce(cycles.is_eol, false) THEN 1 ELSE 0 END AS compliance,
  CASE
    WHEN cycles.cycle IS NULL THEN 'macOS ' || macs.os_version || ' not found on endoflife.date'
    WHEN cycles.is_eol THEN cycles.label || ' (' || macs.os_version || ') end of life since ' || CAST(CAST(cycles.eol_from AS DATE) AS VARCHAR)
    ELSE cycles.label || ' (' || macs.os_version || ') supported'
  END AS detail
FROM macs
LEFT JOIN cycles
  ON macs.os_version = cycles.cycle OR macs.os_version LIKE cycles.cycle || '.%'
