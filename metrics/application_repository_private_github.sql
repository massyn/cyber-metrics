---
metric_id: application_repository_private
title: Application - Repositories kept private (GitHub)
domain: Application
type: control
description: |
  Source code published by mistake can expose secrets and design to anyone. Measures active GitHub repositories (not archived, disabled or forks). Compliant means the repository is not public. A repository that is public on purpose also counts against the score.
slo: [0.9, 0.95]
weight: 0.5
controls: [DP-003]
tags: [github, source-control, access-control]
---
SELECT
  full_name AS resource_id,
  CASE WHEN private = 1 THEN 1 ELSE 0 END AS compliance,
  full_name || ' - ' || COALESCE(visibility, 'visibility not reported') AS detail
FROM src_github_repositories
WHERE
  archived = 0
  AND fork = 0
  AND disabled = 0
