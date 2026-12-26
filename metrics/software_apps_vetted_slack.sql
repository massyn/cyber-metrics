---
metric_id: software_apps_vetted
title: Configuration - Approved Slack apps that are internal or Marketplace reviewed (Slack)
domain: Configuration
type: control
description: |
  An app added to Slack can read messages and files. Measures the apps approved for the Slack organisation. Compliant means the app was built internally or is listed in the Slack Marketplace, so someone other than its author has reviewed it.
slo: [0.9, 0.95]
weight: 0.4
controls: [AM-005]
tags: [slack, saas, third-party]
---
SELECT
  id AS resource_id,
  MAX(CASE WHEN is_internal = 1 OR is_app_directory_approved = 1 THEN 1 ELSE 0 END) AS compliance,
  MAX(COALESCE(name, id)) || CASE WHEN MAX(CASE WHEN is_internal = 1 OR is_app_directory_approved = 1 THEN 1 ELSE 0 END) = 1 THEN ' - internal or Marketplace reviewed' ELSE ' - neither internal nor Marketplace reviewed' END AS detail
FROM src_slack_apps
WHERE
  id IS NOT NULL
GROUP BY
  id
