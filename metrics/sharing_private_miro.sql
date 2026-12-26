---
metric_id: sharing_private
title: Data - Boards not shared by public link (Miro)
domain: Data
type: control
description: |
  A board anyone with the link can open is company information published without a sign-in. Measures Miro boards that report a link sharing setting. Compliant means link access is private. Sharing within the organisation is not counted against a board.
slo: [0.95, 1.0]
weight: 0.6
controls: [DP-003]
tags: [miro, saas, exposure]
---
SELECT
  id AS resource_id,
  CASE WHEN LOWER(sharing_access) = 'private' THEN 1 ELSE 0 END AS compliance,
  COALESCE(name, id) || ' - link access: ' || sharing_access AS detail
FROM src_miro_boards
WHERE
  id IS NOT NULL
  AND TRIM(COALESCE(sharing_access, '')) <> ''
