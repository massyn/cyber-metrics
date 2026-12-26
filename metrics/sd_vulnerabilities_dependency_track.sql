---
metric_id: sd_vulnerabilities
title: Application - Repositories without exploitable vulnerabilities
domain: Application
type: risk
description: |
  The percentage of code repositories or projects with no open critical or high
  vulnerability. A published flaw in the code or one of its components is a way
  into the application.
slo: [0.98, 0.99]
weight: 0.8
controls: [VM-006]
tags: [dependency_track, dependency_track, github, vulnerability, source-control]
how: |
  A vulnerable third-party component is part of the application, so a published flaw in it is a way into the application. Measures the percentage of active Dependency-Track projects with no critical or high vulnerability finding that has not been suppressed or analysed as not affected, a false positive or resolved.
---
SELECT
  p.name || COALESCE(' ' || p.version, '') AS resource_id,
  CASE WHEN COUNT(f.vuln_id) = 0 THEN 1 ELSE 0 END AS compliance,
  CASE
    WHEN COUNT(f.vuln_id) = 0 THEN 'No open critical or high component vulnerabilities'
    ELSE CAST(COUNT(f.vuln_id) AS TEXT) || ' open critical or high component vulnerabilities'
  END AS detail
FROM src_dependency_track_projects AS p
LEFT JOIN src_dependency_track_project_findings AS f
  ON f.project_uuid = p.project_uuid
  AND UPPER(f.severity) IN ('CRITICAL', 'HIGH')
  AND f.is_suppressed = 0
  AND COALESCE(UPPER(f.analysis_state), 'NOT_SET') NOT IN ('NOT_AFFECTED', 'FALSE_POSITIVE', 'RESOLVED')
WHERE
  p.active = 1
GROUP BY
  p.name,
  p.version
