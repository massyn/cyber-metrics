---
metric_id: sd_vulnerabilities_performance
title: Application - Repositories without overdue exploitable vulnerabilities (GitHub)
domain: Application
type: performance
description: |
  The percentage of code repositories in the development pipeline
  that have resolved critical security vulnerabilities within the established
  service level objective (SLO), ensuring that potential threats are mitigated
  in a timely manner to reduce exposure to security risks and maintain
  compliance with security standards.
how: |
  Find all open critical and high Dependabot alerts in active (non-archived)
  GitHub repositories. Alerts are considered compliant while they are within
  their remediation SLO: 14 days for critical and 30 days for high. Only open
  alerts are collected, so alerts that have already been fixed are not measured.
slo: [0.9, 0.95]
weight: 0.5
controls: [VM-006]
tags: [github, vulnerability, source-control]
---
SELECT
  repos.full_name AS resource_id,
  CASE
    WHEN alerts.severity = 'critical' AND CURRENT_DATE - CAST(alerts.created_at AS DATE) > 14 THEN 0
    WHEN alerts.severity = 'high' AND CURRENT_DATE - CAST(alerts.created_at AS DATE) > 30 THEN 0
    ELSE 1
  END AS compliance,
  coalesce(alerts.cve_id, alerts.ghsa_id) || ' in ' || alerts.package_name || ' (' || alerts.severity || ') open for '
    || CAST(CURRENT_DATE - CAST(alerts.created_at AS DATE) AS VARCHAR) || ' days' AS detail
FROM src_github_dependabot_alerts AS alerts
JOIN src_github_repositories AS repos
  ON repos.org = alerts.org
  AND repos.name = alerts.repo
WHERE NOT repos.archived
  AND alerts.state = 'open'
  AND alerts.severity IN ('critical', 'high')
