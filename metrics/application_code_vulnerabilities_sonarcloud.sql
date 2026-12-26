---
metric_id: application_code_vulnerabilities
title: Application - Projects without open blocker or critical vulnerabilities (SonarCloud)
domain: Application
type: control
description: |
  Static analysis finds flaws such as injection and unsafe handling of data before they reach production, and an issue that stays open is a flaw that was found and left. Measures the percentage of SonarCloud projects with no open vulnerability issue of blocker or critical severity.
slo: [0.9, 0.95]
weight: 0.7
controls: [VM-006]
tags: [sonarcloud, sast, vulnerability]
---
SELECT
  COALESCE(p.name, p.key) AS resource_id,
  CASE WHEN COUNT(i.key) = 0 THEN 1 ELSE 0 END AS compliance,
  CASE
    WHEN COUNT(i.key) = 0 THEN 'No open blocker or critical vulnerabilities'
    ELSE CAST(COUNT(i.key) AS TEXT) || ' open blocker or critical vulnerabilities'
  END AS detail
FROM src_sonarcloud_projects AS p
LEFT JOIN src_sonarcloud_issues AS i
  ON i.project = p.key
  AND UPPER(i.type) = 'VULNERABILITY'
  AND UPPER(i.severity) IN ('BLOCKER', 'CRITICAL')
  AND UPPER(i.status) IN ('OPEN', 'CONFIRMED', 'REOPENED')
GROUP BY
  COALESCE(p.name, p.key)
