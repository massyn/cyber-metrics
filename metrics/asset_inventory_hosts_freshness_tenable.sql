---
metric_id: asset_inventory_hosts_freshness
title: Assets - Hosts seen in the last 30 days
domain: Operations
type: control
description: |
  The percentage of known hosts that have been seen or scanned in the last 30
  days. A host that has not been looked at recently is a blind spot, and makes
  the inventory less trustworthy.
how: |
  Measures assets known to Tenable.io that have a hostname. Compliant means the
  asset was last seen within 30 days. A hostname with several records is
  assessed on its most recent one.
slo: [0.95, 0.99]
weight: 0.2
controls: [VM-003, AM-001]
tags: [tenable, scanning, asset-inventory]
---
WITH ranked AS (
  SELECT
    LOWER(TRIM(hostname)) AS hostname,
    last_seen,
    ROW_NUMBER() OVER (PARTITION BY LOWER(TRIM(hostname)) ORDER BY last_seen DESC) AS rn
  FROM src_tenableio_assets
  WHERE
    TRIM(COALESCE(hostname, '')) <> ''
)
SELECT
  hostname AS resource_id,
  CASE
    WHEN date_diff('day', CAST(last_seen AS DATE), CURRENT_DATE) < 31
    THEN 1
    ELSE 0
  END AS compliance,
  CASE
    WHEN date_diff('day', CAST(last_seen AS DATE), CURRENT_DATE) < 31
    THEN 'Tenable host seen in the last 31 days: ' || last_seen
    ELSE 'Tenable host not seen in the last 31 days: ' || last_seen
  END AS detail
FROM ranked
WHERE
  rn = 1
