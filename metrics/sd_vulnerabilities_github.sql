---
metric_id: sd_vulnerabilities
title: Application - Repositories without exploitable vulnerabilities
domain: Application
type: risk
description: |
  The percentage of code repositories or projects with no open critical or high
  vulnerability. A published flaw in the code or one of its components is a way
  into the application.
how: |
  Measures GitHub repositories that are not archived. Compliant means the
  repository has no open critical or high Dependabot alert, whether or not the
  flaw is known to be exploited.
slo: [0.98, 0.99]
weight: 0.8
controls: [VM-006]
tags: [github, vulnerability, source-control]
---
SELECT
  repos.full_name AS resource_id,
  CASE WHEN count(alerts.number) = 0 THEN 1 ELSE 0 END AS compliance,
  CAST(count(alerts.number) AS VARCHAR) || ' open critical/high Dependabot alerts' AS detail
FROM src_github_repositories AS repos
LEFT JOIN src_github_dependabot_alerts AS alerts
  ON alerts.org = repos.org
  AND alerts.repo = repos.name
  AND alerts.state = 'open'
  AND alerts.severity IN ('critical', 'high')
WHERE NOT repos.archived
GROUP BY repos.full_name
