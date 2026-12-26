---
metric_id: cloud_misconfiguration
title: Cloud - Resources without unhealthy high severity assessments (Defender for Cloud)
domain: Cloud
type: control
description: |
  Measures the percentage of cloud resources assessed by Microsoft Defender for Cloud that have no high severity assessment in an unhealthy state. Each assessment checks one secure configuration recommendation, such as a storage account open to the internet, so an unhealthy high severity one is a known weak configuration left in place. Compliant means no unhealthy high severity assessment on the resource.
slo: [0.9, 0.95]
weight: 0.7
controls: [CFG-002]
tags: [defender-for-cloud, cloud, secure-configuration]
---
SELECT
  resource_id AS resource_id,
  CASE
    WHEN COUNT(CASE WHEN LOWER(status_code) = 'unhealthy' AND LOWER(severity) = 'high' THEN 1 END) = 0 THEN 1
    ELSE 0
  END AS compliance,
  CASE
    WHEN COUNT(CASE WHEN LOWER(status_code) = 'unhealthy' AND LOWER(severity) = 'high' THEN 1 END) = 0
    THEN 'No unhealthy high severity assessments'
    ELSE CAST(COUNT(CASE WHEN LOWER(status_code) = 'unhealthy' AND LOWER(severity) = 'high' THEN 1 END) AS TEXT) || ' unhealthy high severity assessments, such as ' || MAX(CASE WHEN LOWER(status_code) = 'unhealthy' AND LOWER(severity) = 'high' THEN display_name END)
  END AS detail
FROM src_defender_for_cloud_assessments
WHERE
  NOT resource_id IS NULL
GROUP BY
  resource_id
