---
metric_id: availability_monitors_active
title: Operations - Monitors actively checking their service (UptimeRobot)
domain: Operations
type: performance
description: |
  Measures the percentage of UptimeRobot monitors that are running checks. A paused monitor, or one that has not yet made a check, watches nothing, so an outage goes unseen. Compliant means the monitor is checking (up, seems down or down), not paused and not waiting for its first check.
slo: [0.95, 0.99]
weight: 0.4
controls: [RR-006]
tags: [uptimerobot, availability, monitoring]
---
SELECT
  COALESCE(friendly_name, url, id) AS resource_id,
  CASE
    WHEN status IN (2, 8, 9)
    THEN 1
    ELSE 0
  END AS compliance,
  CASE
    WHEN status = 0 THEN 'Monitor is paused'
    WHEN status = 1 THEN 'Monitor has not made its first check'
    ELSE 'Monitor is checking'
  END AS detail
FROM src_uptimerobot_monitors
WHERE
  NOT status IS NULL
