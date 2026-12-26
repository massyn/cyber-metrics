---
metric_id: vm_eol_software
title: Vulnerability - Systems running vendor-supported software
domain: Vulnerability
type: risk
description: |
  The percentage of Macs running a macOS version that is still supported. An
  unsupported version no longer receives fixes for new vulnerabilities. Windows
  and installed applications are not covered yet.
slo: [0.9, 0.95]
weight: 0.8
controls: [AM-006]
tags: [jamf, end-of-life, endpoint]
how: |
  Measures the percentage of Macs seen in the last 30 days that run a macOS major version Apple is still releasing security updates for. Apple publishes no end of life dates, so a version counts as supported when it has had a release in the last 12 months, taken from the MacAdmins SOFA feed. A Mac on an unsupported version no longer receives fixes for new vulnerabilities. Jamf records the OS version of each enrolled Mac. Devices are identified by serial number, and a serial with several records is assessed on its most recent one.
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
    WHEN EXISTS (
      SELECT 1
      FROM src_macadmins_macos_releases AS n
      WHERE
        n.product_version ILIKE m.major || '.%'
        AND date_diff('day', CAST(n.release_date AS DATE), CURRENT_DATE) <= 365
    ) THEN 1
    ELSE 0
  END AS compliance,
  m.device_name || ' - macOS ' || m.os_version AS detail
FROM macs AS m
