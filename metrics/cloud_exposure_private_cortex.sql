---
metric_id: cloud_exposure_private
title: Cloud - Resources not publicly accessible (Cortex Cloud)
domain: Cloud
type: risk
description: |
  A resource reachable by anyone on the internet is the first thing an attacker finds. Measures cloud resources for which Cortex Cloud reports public accessibility, leaving out inactive ones. Compliant means the resource is not publicly accessible. A resource that is public on purpose also counts against the score.
slo: [0.95, 1.0]
weight: 0.6
controls: [DP-003]
tags: [cortex-cloud, cloud, exposure]
---
SELECT
  id AS resource_id,
  MAX(CASE WHEN is_publicly_accessible = 1 THEN 0 ELSE 1 END) AS compliance,
  MAX(COALESCE(name, id)) || ' (' || MAX(COALESCE(type_name, 'unknown type')) || ')' AS detail
FROM src_cortex_cloud_assets
WHERE
  is_publicly_accessible IS NOT NULL
  AND (is_inactive IS NULL OR is_inactive = 0)
GROUP BY
  id
