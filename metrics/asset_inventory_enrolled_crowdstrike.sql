---
metric_id: asset_inventory_enrolled
title: Assets - Computers seen by CrowdStrike that are enrolled in device management
domain: Assets
type: control
description: |
  Measures the percentage of Mac and Windows computers seen by CrowdStrike in the last 30 days (excluding cloud instances) that are also enrolled in a device management platform (Kandji, Jamf, WorkspaceOne or Okta Device Management), matched on serial number. A computer that runs the sensor but is not enrolled is an unmanaged asset that nobody has authorised or is configuring. Compliant means the serial number is found in at least one management platform.
slo: [0.9, 0.95]
weight: 0.5
controls: [AM-004]
tags: [crowdstrike, mdm, asset-inventory, endpoint]
---
WITH managed AS (
  SELECT UPPER(TRIM(serial_number)) AS serial_number, 'Kandji' AS source
  FROM src_kandji_devices
  WHERE
    is_missing = 0
    AND is_removed = 0
  UNION ALL
  SELECT UPPER(TRIM(d.profile_serialnumber)), 'Okta'
  FROM src_okta_devices AS d
  INNER JOIN src_okta_device_users AS du
    ON du.device_id = d.id
  WHERE
    du.managementstatus = 'MANAGED'
  UNION ALL
  SELECT UPPER(TRIM(serial_number)), 'Jamf'
  FROM src_jamf_computers_inventory
  UNION ALL
  SELECT UPPER(TRIM(serial_number)), 'WorkspaceOne'
  FROM src_workspaceone_computers
  WHERE
    enrollment_status = 'ENROLLED'
),
platforms AS (
  SELECT
    serial_number,
    GROUP_CONCAT(DISTINCT source) AS sources
  FROM managed
  WHERE
    TRIM(COALESCE(serial_number, '')) <> ''
  GROUP BY
    serial_number
),
seen AS (
  SELECT
    UPPER(TRIM(serial_number)) AS serial_number,
    hostname,
    ROW_NUMBER() OVER (
      PARTITION BY UPPER(TRIM(serial_number))
      ORDER BY CASE WHEN last_seen IS NULL THEN 1 ELSE 0 END, last_seen DESC, device_id
    ) AS rn
  FROM src_crowdstrike_hosts
  WHERE
    TRIM(COALESCE(serial_number, '')) <> ''
    AND platform_name IN ('Mac', 'Windows')
    AND cloud_provider IS NULL
    AND date_diff('day', CAST(last_seen AS DATE), CURRENT_DATE) <= 30
)
SELECT
  s.serial_number AS resource_id,
  CASE WHEN p.serial_number IS NULL THEN 0 ELSE 1 END AS compliance,
  CASE
    WHEN p.serial_number IS NULL THEN 'Not enrolled in any management platform: ' || COALESCE(s.hostname, s.serial_number)
    ELSE 'Managed by ' || p.sources || ': ' || COALESCE(s.hostname, s.serial_number)
  END AS detail
FROM seen AS s
LEFT JOIN platforms AS p
  ON p.serial_number = s.serial_number
WHERE
  s.rn = 1
