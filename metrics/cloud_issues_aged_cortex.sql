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
  Groups Cortex Cloud issues by resource, leaving out excluded ones. A resource
  is compliant if it has no unresolved critical or high issue, without a
  recorded exception, raised more than 30 days ago. Only resources with an issue
  are listed.
slo: [0.9, 0.95]
weight: 0.7
controls: [CFG-002]
tags: [cortex-cloud, cloud, remediation-time]
---
SELECT
  COALESCE(json_extract_string(asset_names, '$[0]'), external_id, CAST(id AS TEXT)) AS resource_id,
  CASE
    WHEN COUNT(CASE WHEN status_progress <> 'Resolved' AND UPPER(severity) IN ('CRITICAL', 'HIGH') AND (is_excepted IS NULL OR is_excepted = 0) AND date_diff('day', CAST(insert_time AS DATE), CURRENT_DATE) > 30 THEN 1 END) = 0
    THEN 1
    ELSE 0
  END AS compliance,
  CAST(COUNT(CASE WHEN status_progress <> 'Resolved' AND UPPER(severity) IN ('CRITICAL', 'HIGH') AND (is_excepted IS NULL OR is_excepted = 0) AND date_diff('day', CAST(insert_time AS DATE), CURRENT_DATE) > 30 THEN 1 END) AS TEXT)
    || ' critical or high issues open for more than 30 days' AS detail
FROM src_cortex_cloud_issues
WHERE
  is_excluded = 0
GROUP BY
  COALESCE(json_extract_string(asset_names, '$[0]'), external_id, CAST(id AS TEXT))
