---
metric_id: application_image_private
title: Application - Container image repositories kept private (Docker Hub)
domain: Application
type: control
description: |
  A public image can hand out code, configuration and secrets to anyone who pulls it. Measures Docker Hub repositories. Compliant means the repository is private. A repository that is public on purpose also counts against the score.
slo: [0.9, 0.95]
weight: 0.5
controls: [DP-003]
tags: [docker, container, access-control]
---
SELECT
  namespace || '/' || name AS resource_id,
  CASE WHEN is_private = 1 THEN 1 ELSE 0 END AS compliance,
  namespace || '/' || name || CASE WHEN is_private = 1 THEN ' - private' ELSE ' - public' END AS detail
FROM src_docker_repositories
WHERE
  name IS NOT NULL
