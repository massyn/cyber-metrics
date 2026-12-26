---
metric_id: asset_inventory_hosts_freshness
title: Assets - Hosts seen in the last 30 days
domain: Assets
type: control
description: |
  The percentage of known hosts that have been seen or scanned in the last 30
  days. A host that has not been looked at recently is a blind spot, and makes
  the inventory less trustworthy.
how: |
  Measures assets known to runZero. Compliant means the asset was last seen
  within 30 days. Assets are identified by name, falling back to the runZero ID,
  and a name with several records is assessed on its most recent one.
slo: [0.9, 0.95]
weight: 0.3
controls: [AM-001]
tags: [runzero, discovery, asset-inventory]
---
WITH named AS (
  SELECT
    LOWER(TRIM(COALESCE(NULLIF(TRIM(name), ''), id))) AS asset,
    last_seen,
    id
  FROM src_runzero_assets
),
latest AS (
  SELECT
    asset,
    last_seen,
    ROW_NUMBER() OVER (
      PARTITION BY asset
      ORDER BY CASE WHEN last_seen IS NULL THEN 1 ELSE 0 END, last_seen DESC, id
    ) AS rn
  FROM named
  WHERE
    TRIM(COALESCE(asset, '')) <> ''
)
SELECT
  asset AS resource_id,
  CASE
    WHEN NOT last_seen IS NULL
    AND date_diff('day', CAST(last_seen AS DATE), CURRENT_DATE) <= 30
    THEN 1
    ELSE 0
  END AS compliance,
  'Last seen: ' || COALESCE(last_seen, 'never') AS detail
FROM latest
WHERE
  rn = 1
