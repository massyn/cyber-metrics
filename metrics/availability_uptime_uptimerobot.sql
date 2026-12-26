---
metric_id: availability_uptime
title: Operations - Monitored services with a 7 day uptime of 99.9 or better (UptimeRobot)
domain: Operations
type: performance
description: |
  Measures the percentage of services watched by UptimeRobot that were up for at least 99.9% of the last 7 days. A service that keeps dropping is not holding the availability it was built for, which is evidence about capacity and resilience. Compliant means the 7 day uptime reported by UptimeRobot is 99.9% or better.
slo: [0.9, 0.95]
weight: 0.4
controls: [RR-006]
tags: [uptimerobot, availability, monitoring]
---
SELECT
  COALESCE(friendly_name, url, id) AS resource_id,
  CASE
    WHEN uptime_ratio_7d >= 99.9
    THEN 1
    ELSE 0
  END AS compliance,
  'Uptime over 7 days: ' || CAST(uptime_ratio_7d AS TEXT) || '%' AS detail
FROM src_uptimerobot_monitors
WHERE
  NOT uptime_ratio_7d IS NULL
