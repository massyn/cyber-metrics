---
metric_id: application_sbom_current
title: Application - Projects with a software bill of materials imported in the last 30 days (Dependency-Track)
domain: Application
type: control
description: |
  A software bill of materials is the inventory of third-party components an application is built from, and it only helps if it is current. Measures the percentage of active Dependency-Track projects that have had a bill of materials imported in the last 30 days. Compliant means the last import is within 30 days.
slo: [0.8, 0.9]
weight: 0.5
controls: [AM-001]
tags: [dependency-track, sbom, third-party-software]
---
SELECT
  name || COALESCE(' ' || version, '') AS resource_id,
  CASE WHEN NOT last_bom_import IS NULL AND date_diff('day', CAST(last_bom_import AS DATE), CURRENT_DATE) <= 30 THEN 1 ELSE 0 END AS compliance,
  'Last bill of materials import: ' || COALESCE(CAST(last_bom_import AS TEXT), 'never') AS detail
FROM src_dependency_track_projects
WHERE
  active = 1
