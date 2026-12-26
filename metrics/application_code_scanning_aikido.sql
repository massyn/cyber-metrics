---
metric_id: application_code_scanning
title: Application - Code repositories kept scanned and free of old alerts
domain: Application
type: control
description: |
  The percentage of code repositories where code scanning is keeping up: the
  repository has been scanned recently, or has no old critical or high alert
  waiting. Code that is not scanned, or whose findings are left open, carries
  vulnerabilities into production.
how: |
  Measures active code repositories in Aikido. Compliant means the last scan was
  within 7 days.
slo: [0.9, 0.95]
weight: 0.6
controls: [VM-006]
tags: [aikido, code-scanning, source-control]
---
SELECT
  id AS resource_id,
  CASE WHEN date_diff('day', CAST(last_scanned_at AS DATE), CURRENT_DATE) <= 7 THEN 1 ELSE 0 END AS compliance,
  COALESCE(name, id) || ' - last scanned: ' || COALESCE(CAST(last_scanned_at AS TEXT), 'never') AS detail
FROM src_aikido_code_repos
WHERE
  id IS NOT NULL
  AND active = 1
