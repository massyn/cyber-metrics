---
metric_id: dr_backup_performance
title: Backup - Backups that succeeded
domain: Backup
type: performance
description: |
  The percentage of backups that are succeeding on schedule. A backup that has
  stopped working is often only discovered when a restore is needed.
slo: [0.9, 0.95]
weight: 0.5
controls: [RR-001]
tags: [healthchecks, backup]
how: |
  Measures the percentage of Healthchecks monitors tagged backup whose job has checked in on schedule. A backup that stops running is only discovered when a restore is needed, so each automated job reports in and Healthchecks raises the alarm when it does not. Compliant means the check is up, and a check that is late, down or paused is not compliant. Only monitors carrying the backup tag are assessed.
---
SELECT
  COALESCE(NULLIF(TRIM(name), ''), slug, unique_key) AS resource_id,
  CASE WHEN LOWER(status) = 'up' THEN 1 ELSE 0 END AS compliance,
  'Status ' || COALESCE(status, 'unknown') || ', last ping: ' || COALESCE(CAST(last_ping AS TEXT), 'never') AS detail
FROM src_healthchecks_checks
WHERE
  LOWER(COALESCE(tags, '')) ILIKE '%backup%'
