---
metric_id: logging_signin_current
title: Monitoring - Sign-in events received in the last 48 hours (Entra)
domain: Monitoring
type: control
description: |
  Sign-in logs record who accessed what and from where, and are the evidence needed to investigate an account takeover. Measures whether Entra ID sign-in events are still being collected. Compliant means the most recent event is no more than 2 days old. A log that has gone quiet means events are no longer reaching the platform, so activity during the gap cannot be reviewed. Nothing is assessed until the source has collected events. This is a single check on the log source, so the metric scores 0 or 100.
slo: [1.0, 1.0]
weight: 0.4
controls: [LM-004]
tags: [entra, audit-logs]
---
SELECT
  'Entra ID sign-in log' AS resource_id,
  CASE
    WHEN date_diff('day', CAST(s.latest AS DATE), CURRENT_DATE) <= 2 THEN 1
    ELSE 0
  END AS compliance,
  'Latest event: ' || CAST(s.latest AS TEXT) || ', ' || CAST(s.total AS TEXT) || ' events held' AS detail
FROM (
  SELECT
    MAX(created_date_time) AS latest,
    COUNT(*) AS total
  FROM src_azure_entra_signins
) AS s
WHERE
  s.total > 0
  AND NOT s.latest IS NULL
