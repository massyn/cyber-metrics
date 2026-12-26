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
  Measures GitHub repositories that are not archived, forked or disabled.
  Compliant means no critical or high code scanning alert has been open for more
  than 30 days. The collected data does not record whether code scanning is
  turned on, so a repository with it turned off has no alerts and also passes.
slo: [0.9, 0.95]
weight: 0.7
controls: [VM-006]
tags: [github, code-scanning, sast]
---
SELECT
  r.full_name AS resource_id,
  CASE WHEN COUNT(a.number) = 0 THEN 1 ELSE 0 END AS compliance,
  CASE
    WHEN COUNT(a.number) = 0 THEN 'No critical or high code scanning alerts open for more than 30 days'
    ELSE CAST(COUNT(a.number) AS TEXT) || ' critical or high code scanning alerts open for more than 30 days'
  END AS detail
FROM src_github_repositories AS r
LEFT JOIN src_github_code_scanning_alerts AS a
  ON a.org = r.org
  AND a.repo = r.name
  AND LOWER(a.state) = 'open'
  AND LOWER(a.rule_security_severity_level) IN ('critical', 'high')
  AND date_diff('day', CAST(a.created_at AS DATE), CURRENT_DATE) > 30
WHERE
  r.archived = 0
  AND r.fork = 0
  AND r.disabled = 0
GROUP BY
  r.full_name
