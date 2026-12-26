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
  Measures hosts known to Qualys. Compliant means the last vulnerability scan is
  within 30 days. Hosts are identified by DNS name, falling back to IP address,
  and a host with several records is assessed on its most recent scan.
slo: [0.95, 0.99]
weight: 0.3
controls: [VM-003]
tags: [qualys, scanning, asset-inventory]
---
WITH named AS (
  SELECT
    LOWER(TRIM(COALESCE(NULLIF(TRIM(dns_name), ''), ip))) AS host,
    last_vm_scan,
    host_id
  FROM src_qualys_vm_hosts
),
latest AS (
  SELECT
    host,
    last_vm_scan,
    ROW_NUMBER() OVER (
      PARTITION BY host
      ORDER BY CASE WHEN last_vm_scan IS NULL THEN 1 ELSE 0 END, last_vm_scan DESC, host_id
    ) AS rn
  FROM named
  WHERE
    TRIM(COALESCE(host, '')) <> ''
)
SELECT
  host AS resource_id,
  CASE
    WHEN NOT last_vm_scan IS NULL
    AND date_diff('day', CAST(last_vm_scan AS DATE), CURRENT_DATE) <= 30
    THEN 1
    ELSE 0
  END AS compliance,
  'Last vulnerability scan: ' || COALESCE(last_vm_scan, 'never') AS detail
FROM latest
WHERE
  rn = 1
