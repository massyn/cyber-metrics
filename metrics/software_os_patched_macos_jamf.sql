---
metric_id: software_os_patched_macos
title: Software - Macs on the latest macOS release
domain: Vulnerability
type: performance
description: |
  The percentage of Macs seen in the last 30 days that run the latest macOS
  release for their major version, allowing 30 days from a release for it to be
  rolled out. Apple fixes vulnerabilities, many already exploited, in every
  point release.
how: |
  Takes the OS version of each Mac seen by Jamf in the last 30 days and compares
  it with the release dates in the MacAdmins SOFA feed. Compliant means no newer
  release of the same major version has been out for more than 30 days. A
  version that is not in the feed is not compliant. Devices are identified by
  serial number, so one without a serial number is not assessed, and a serial
  with several records is assessed on its most recent one.
slo: [0.9, 0.95]
weight: 0.6
controls: [VM-005]
tags: [jamf, macadmins, patching, macos]
---
WITH devices AS (
  SELECT
    UPPER(TRIM(i.serial_number)) AS serial_number,
    COALESCE(d.hostname, i.serial_number) AS device_name,
    i.os_version,
    ROW_NUMBER() OVER (PARTITION BY UPPER(TRIM(i.serial_number)) ORDER BY i.last_inventory_update_timestamp DESC) AS rn
  FROM src_jamf_computers_inventory AS i
  LEFT JOIN src_jamf_computers_inventory_detail AS d
    ON UPPER(TRIM(d.serial_number)) = UPPER(TRIM(i.serial_number))
  WHERE
    TRIM(COALESCE(i.serial_number, '')) <> ''
    AND TRIM(COALESCE(i.os_version, '')) <> ''
    AND date_diff('day', CAST(i.last_inventory_update_timestamp AS DATE), CURRENT_DATE) <= 30
),
macs AS (
  SELECT
    serial_number,
    device_name,
    CASE WHEN os_version ILIKE '%.%.0' THEN SUBSTR(os_version, 1, LENGTH(os_version) - 2) ELSE os_version END AS os_version,
    SUBSTR(os_version, 1, INSTR(os_version, '.') - 1) AS major
  FROM devices
  WHERE
    rn = 1
    AND INSTR(os_version, '.') > 1
)
SELECT
  m.serial_number AS resource_id,
  CASE
    WHEN r.release_date IS NULL THEN 0
    WHEN EXISTS (
      SELECT 1
      FROM src_macadmins_macos_releases AS n
      WHERE
        n.product_version ILIKE m.major || '.%'
        AND n.release_date > r.release_date
        AND date_diff('day', CAST(n.release_date AS DATE), CURRENT_DATE) > 30
    ) THEN 0
    ELSE 1
  END AS compliance,
  m.device_name || ' - macOS ' || m.os_version || CASE
    WHEN r.release_date IS NULL THEN ' (not a released version)'
    ELSE ' released ' || SUBSTR(CAST(r.release_date AS TEXT), 1, 10)
  END AS detail
FROM macs AS m
LEFT JOIN src_macadmins_macos_releases AS r
  ON r.product_version = m.os_version
