---
metric_id: identity_account_admin_active
title: Identity - Active Duo administrators (Duo)
domain: Identity
type: control
description: |
  An administrator account nobody uses can change who gets in without anyone noticing. Measures Duo administrators with an active status. Compliant means the administrator signed in, or was created, in the last 90 days.
slo: [0.95, 1.0]
weight: 0.6
controls: [IAM-006]
tags: [duo, accounts, privileged-access]
---
SELECT
  admin_id AS resource_id,
  CASE WHEN date_diff('day', CAST(COALESCE(last_login, created) AS DATE), CURRENT_DATE) <= 90 THEN 1 ELSE 0 END AS compliance,
  COALESCE(email, name, admin_id) || ' - last login: ' || COALESCE(CAST(last_login AS TEXT), 'never') AS detail
FROM src_duo_admins
WHERE
  admin_id IS NOT NULL
  AND LOWER(status) = 'active'
