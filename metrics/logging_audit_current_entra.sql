---
metric_id: logging_audit_current
title: Monitoring - Audit log events received in the last 48 hours
domain: Monitoring
type: control
description: |
  Checks that audit log events are still arriving. Audit logs are the evidence
  needed to investigate a breach, and activity during a gap cannot be reviewed.
  Each source is a single check, on whether its latest event is no more than 2
  days old.
how: |
  Finds the latest event in the Entra ID audit log. Compliant means it is no
  more than 2 days old. Nothing is assessed until events have been collected.
slo: [1.0, 1.0]
weight: 0.4
controls: [LM-004]
tags: [entra, audit-logs]
---
SELECT
  'Entra ID audit log' AS resource_id,
  CASE
    WHEN date_diff('day', CAST(s.latest AS DATE), CURRENT_DATE) <= 2 THEN 1
    ELSE 0
  END AS compliance,
  'Latest event: ' || CAST(s.latest AS TEXT) || ', ' || CAST(s.total AS TEXT) || ' events held' AS detail
FROM (
  SELECT
    MAX(activity_date_time) AS latest,
    COUNT(*) AS total
  FROM src_azure_entra_audit_logs
) AS s
WHERE
  s.total > 0
  AND NOT s.latest IS NULL
