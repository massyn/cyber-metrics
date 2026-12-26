---
metric_id: application_sbom_licence
title: Application - Code libraries free of strong copyleft licences (Wiz)
domain: Application
type: control
description: |
  A strong copyleft licence in a dependency can oblige the organisation to publish its own source code. Measures code libraries in the Wiz software bill of materials that have a known licence. Compliant means no GPL, AGPL or SSPL licence is listed. A library offered under a choice of licences is flagged if any of them is one of these, so review before acting.
slo: [0.95, 1.0]
weight: 0.3
controls: [AM-005]
tags: [wiz, sbom, licence]
---
SELECT
  COALESCE(purl, name || '@' || COALESCE(version, '')) AS resource_id,
  MIN(CASE WHEN CAST(licenses AS TEXT) ILIKE '%"GPL-%' OR CAST(licenses AS TEXT) ILIKE '%"AGPL-%' OR CAST(licenses AS TEXT) ILIKE '%"SSPL-%' THEN 0 ELSE 1 END) AS compliance,
  MAX(name) || CASE
    WHEN MIN(CASE WHEN CAST(licenses AS TEXT) ILIKE '%"GPL-%' OR CAST(licenses AS TEXT) ILIKE '%"AGPL-%' OR CAST(licenses AS TEXT) ILIKE '%"SSPL-%' THEN 0 ELSE 1 END) = 1 THEN ' - no strong copyleft licence'
    ELSE ' - strong copyleft licence listed'
  END AS detail
FROM src_wiz_sbom_artifacts
WHERE
  artifact_type_group = 'CODE_LIBRARY'
  AND deleted_at IS NULL
  AND COALESCE(CAST(licenses AS TEXT), '') NOT IN ('', '[]', 'null')
GROUP BY
  COALESCE(purl, name || '@' || COALESCE(version, ''))
