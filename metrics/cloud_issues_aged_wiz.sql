---
metric_id: cloud_issues_aged
title: Cloud - Resources without critical or high issues open for over 30 days
domain: Cloud
type: performance
description: |
  The percentage of cloud resources with no critical or high severity issue left
  open for more than 30 days. These issues are misconfigurations and exposures,
  so one that lingers is a known weakness left in place.
how: |
  Groups Wiz issues by resource. A resource is compliant if it has no open or in
  progress critical or high issue created more than 30 days ago. Only resources
  with an issue are listed.
slo: [0.9, 0.95]
weight: 0.7
controls: [CFG-002]
tags: [wiz, cloud, remediation-time]
---
SELECT
  COALESCE(entity_name, entity_provider_unique_id, entity_id) AS resource_id,
  CASE
    WHEN COUNT(CASE WHEN UPPER(status) IN ('OPEN', 'IN_PROGRESS') AND UPPER(severity) IN ('CRITICAL', 'HIGH') AND date_diff('day', CAST(created_at AS DATE), CURRENT_DATE) > 30 THEN 1 END) = 0
    THEN 1
    ELSE 0
  END AS compliance,
  CAST(COUNT(CASE WHEN UPPER(status) IN ('OPEN', 'IN_PROGRESS') AND UPPER(severity) IN ('CRITICAL', 'HIGH') AND date_diff('day', CAST(created_at AS DATE), CURRENT_DATE) > 30 THEN 1 END) AS TEXT)
    || ' critical or high issues open for more than 30 days' AS detail
FROM src_wiz_cloud_security_issues
WHERE
  NOT entity_id IS NULL
GROUP BY
  COALESCE(entity_name, entity_provider_unique_id, entity_id)
