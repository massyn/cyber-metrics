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
  Measures projects in Snyk. Compliant means the project has no open critical
  or high issue, whether or not the flaw is known to be exploited.
slo: [0.98, 0.99]
weight: 0.8
controls: [VM-006]
tags: [snyk, vulnerability, source-control]
---
SELECT
    projects.name AS resource_id,
    CASE
        WHEN count(issues.id) = 0 THEN 1
        ELSE 0
    END AS compliance,
    CAST(count(issues.id) AS text) || ' open critical/high issues' AS detail
FROM
    src_snyk_projects AS projects
LEFT JOIN
    src_snyk_issues AS issues
ON
    projects.id = issues.project_id
    AND issues.status = 'open'
    AND issues.effective_severity_level IN ('critical', 'high')
GROUP BY
    projects.id,
    projects.name
