---
metric_id: application_image_immutable
title: Application - Container image repositories with immutable tags (Docker Hub)
domain: Application
type: control
description: |
  A tag that can be moved lets a different image be shipped under a version that was already tested. Measures Docker Hub repositories. Compliant means immutable tags are turned on. It does not check which tags the rules cover.
slo: [0.8, 0.95]
weight: 0.4
controls: [CFG-002]
tags: [docker, container, supply-chain]
---
SELECT
  namespace || '/' || name AS resource_id,
  CASE WHEN immutable_tags_enabled = 1 THEN 1 ELSE 0 END AS compliance,
  namespace || '/' || name || CASE WHEN immutable_tags_enabled = 1 THEN ' - immutable tags on' ELSE ' - tags can be overwritten' END AS detail
FROM src_docker_repositories
WHERE
  name IS NOT NULL
