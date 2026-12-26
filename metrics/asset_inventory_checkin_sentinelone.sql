---
metric_id: asset_inventory_checkin
title: Hygiene - Devices checked in within 30 days
domain: Hygiene
type: performance
description: |
  The percentage of devices that have been in contact with the tool that manages
  or monitors them in the last 30 days. A device that has gone quiet has been
  retired or lost, or is no longer managed, so the tool cannot be trusted to
  report or enforce anything on it.
how: |
  Measures the percentage of SentinelOne agents that are not decommissioned
  whose last active date is within the last 30 days. Devices are identified by
  serial number, so one without a serial number is not assessed, and a serial
  with several records is assessed on its most recent one.
slo: [0.95, 0.99]
weight: 0.5
controls: [EP-001]
tags: [sentinelone, device-hygiene, endpoint]
---
WITH latest AS (
  SELECT
    UPPER(TRIM(serial_number)) AS serial_number,
    computer_name,
    last_active_date,
    ROW_NUMBER() OVER (
      PARTITION BY UPPER(TRIM(serial_number))
      ORDER BY CASE WHEN last_active_date IS NULL THEN 1 ELSE 0 END, last_active_date DESC, agent_id
    ) AS rn
  FROM src_sentinelone_agents
  WHERE
    TRIM(COALESCE(serial_number, '')) <> ''
    AND is_decommissioned = 0
)
SELECT
  serial_number AS resource_id,
  CASE
    WHEN NOT last_active_date IS NULL
    AND date_diff('day', CAST(last_active_date AS DATE), CURRENT_DATE) <= 30
    THEN 1
    ELSE 0
  END AS compliance,
  COALESCE(computer_name, serial_number) || ' - last active: ' || COALESCE(last_active_date, 'never') AS detail
FROM latest
WHERE
  rn = 1
