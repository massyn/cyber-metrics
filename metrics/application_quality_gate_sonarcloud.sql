---
metric_id: application_quality_gate
title: Application - Projects passing the SonarCloud quality gate (SonarCloud)
domain: Application
type: control
description: |
  A quality gate is the agreed bar for new code, covering vulnerabilities, bugs and coverage, and a project that fails it is shipping code that does not meet that bar. Measures the percentage of SonarCloud projects whose quality gate status is passing. Compliant means the status is OK.
slo: [0.9, 0.95]
weight: 0.6
controls: [DEV-001]
tags: [sonarcloud, code-quality, sast]
---
SELECT
  COALESCE(p.name, q.project_key) AS resource_id,
  CASE WHEN UPPER(q.status) = 'OK' THEN 1 ELSE 0 END AS compliance,
  'Quality gate status: ' || COALESCE(q.status, 'unknown') AS detail
FROM src_sonarcloud_quality_gate_status AS q
LEFT JOIN src_sonarcloud_projects AS p
  ON p.key = q.project_key
