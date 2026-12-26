---
metric_id: identity_vault_retention
title: Identity - Safes that keep a history of credentials (CyberArk)
domain: Identity
type: control
description: |
  A safe that keeps no history cannot recover a credential after a bad change, or show what it was. Measures CyberArk safes, leaving out the vault's own system safes. Compliant means the safe retains at least 5 versions or 7 days.
slo: [0.95, 1.0]
weight: 0.3
controls: [CFG-002]
tags: [cyberark, privileged-access, retention]
---
SELECT
  safe_name AS resource_id,
  MIN(CASE WHEN number_of_versions_retention >= 5 OR number_of_days_retention >= 7 THEN 1 ELSE 0 END) AS compliance,
  CASE WHEN MIN(CASE WHEN number_of_versions_retention >= 5 OR number_of_days_retention >= 7 THEN 1 ELSE 0 END) = 1 THEN 'History retained' ELSE 'History below 5 versions and 7 days' END AS detail
FROM src_cyberark_safes
WHERE
  safe_name IS NOT NULL
  AND safe_name NOT IN ('System', 'VaultInternal', 'Notification Engine', 'SharedAuth_Internal', 'PVWAConfig', 'PVWAReports', 'PasswordManager')
GROUP BY
  safe_name
