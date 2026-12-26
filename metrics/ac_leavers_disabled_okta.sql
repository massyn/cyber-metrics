---
metric_id: ac_leavers_disabled
title: Identity - Leavers with disabled accounts
domain: Identity
type: control
description: |
  The percentage of people whose employment has ended who no longer have an
  active account. A leaver who keeps a working account can still reach company
  systems and data.
how: |
  Find everyone whose employment end date in Salesforce (Krow project resources)
  has passed, excluding people who were rehired and have a current record.
  Leavers are considered compliant if their Okta account has been suspended,
  deprovisioned or removed.
slo: [0.98, 1.0]
weight: 0.8
controls: [IAM-006]
tags: [okta, joiners-movers-leavers, accounts]
---
WITH employment AS (
  SELECT lower(user_email__c) AS email, CAST(employment_end_date__c AS DATE) AS end_date
  FROM src_salesforce_krow__project_resources__c
  WHERE user_email__c IS NOT NULL
),
leavers AS (
  -- people whose every employment record has ended (rehires with a current record are excluded)
  SELECT email, max(end_date) AS end_date
  FROM employment
  GROUP BY email
  HAVING count(*) = count(end_date) AND max(end_date) < CURRENT_DATE
)
SELECT
  leavers.email AS resource_id,
  CASE WHEN users.id IS NULL OR users.status IN ('SUSPENDED', 'DEPROVISIONED') THEN 1 ELSE 0 END AS compliance,
  'Left ' || CAST(leavers.end_date AS VARCHAR) || '; Okta account ' ||
    CASE WHEN users.id IS NULL THEN 'removed' ELSE lower(users.status) END AS detail
FROM leavers
LEFT JOIN src_okta_users AS users
  ON lower(users.profile_login) = leavers.email
