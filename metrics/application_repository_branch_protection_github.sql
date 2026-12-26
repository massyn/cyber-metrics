---
metric_id: application_repository_branch_protection
title: Application - Repositories with a protected default branch (GitHub)
domain: Application
type: control
description: |
  An unprotected default branch lets anyone with write access change production code without review. Measures the percentage of active GitHub repositories (not archived, disabled or forks) whose default branch is protected. Compliant means GitHub reports the default branch as protected.
slo: [0.9, 0.95]
weight: 0.6
controls: [CFG-004, DEV-001]
tags: [github, source-control, branch-protection]
---
SELECT
  r.full_name AS resource_id,
  CASE WHEN COUNT(CASE WHEN b.protected = 1 THEN 1 END) > 0 THEN 1 ELSE 0 END AS compliance,
  CASE
    WHEN COUNT(CASE WHEN b.protected = 1 THEN 1 END) > 0 THEN 'Default branch ' || r.default_branch || ' is protected'
    ELSE 'Default branch ' || COALESCE(r.default_branch, 'unknown') || ' is not protected'
  END AS detail
FROM src_github_repositories AS r
LEFT JOIN src_github_branches AS b
  ON b.org = r.org
  AND b.repo = r.name
  AND b.name = r.default_branch
WHERE
  r.archived = 0
  AND r.fork = 0
  AND r.disabled = 0
GROUP BY
  r.full_name,
  r.default_branch
