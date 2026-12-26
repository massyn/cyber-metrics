---
metric_id: ac_access_revoking
title: Identity - Okta accounts deactivated in good time (Okta)
domain: Identity
type: control
description: "This metric tracks the percentage of terminated user accounts that are \ndisabled within defined timeframes, ensuring that departing employees \nor contractors do not retain unauthorized access to enterprise systems \nand data.\n"
how: "Monitor Okta user deactivation events and compare against HR termination \ndata to measure access revocation timeliness. Accounts are considered \ncompliant if they are disabled within the required timeframe (typically \nsame day or within 24 hours of termination).\n"
slo: [0.98, 0.99]
weight: 0.9
controls: [IAM-006]
tags: [okta, joiners-movers-leavers, accounts]
---
SELECT
  users.profile_login AS resource_id,
  users.status || ' - ' || 
  (CURRENT_DATE - CAST(users.status_changed AS DATE)) || ' days since status change' AS detail,
  CASE
    WHEN users.status = 'DEPROVISIONED' 
         AND CURRENT_DATE - CAST(users.status_changed AS DATE) <= 1 THEN 1
    WHEN users.status = 'SUSPENDED' 
         AND CURRENT_DATE - CAST(users.status_changed AS DATE) <= 1 THEN 1
    WHEN users.status = 'ACTIVE' THEN 1
    ELSE 0
  END AS compliance
FROM
  src_okta_users AS users
WHERE
  users.status IN ('DEPROVISIONED', 'SUSPENDED', 'ACTIVE')
  AND CURRENT_DATE - CAST(users.status_changed AS DATE) < 30
