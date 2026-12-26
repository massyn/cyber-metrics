---
metric_id: identity_group_owners
title: Identity - Teams with at least two owners (Microsoft Teams)
domain: Identity
type: control
description: |
  A team with one owner, or none, is left without anyone to manage its members when that person leaves. Measures teams in Microsoft Teams that are not archived. Compliant means the team has two or more owners.
slo: [0.9, 0.95]
weight: 0.3
controls: [AM-002]
tags: [teams, saas, accountability]
---
SELECT
  s.team_id AS resource_id,
  MAX(CASE WHEN s.owners_count >= 2 THEN 1 ELSE 0 END) AS compliance,
  MAX(COALESCE(t.display_name, s.team_id)) || ' - ' || CAST(MAX(COALESCE(s.owners_count, 0)) AS TEXT) || ' owner(s)' AS detail
FROM src_teams_team_settings AS s
LEFT JOIN src_teams_teams AS t
  ON t.team_id = s.team_id
WHERE
  s.team_id IS NOT NULL
  AND (s.is_archived IS NULL OR s.is_archived = 0)
GROUP BY
  s.team_id
