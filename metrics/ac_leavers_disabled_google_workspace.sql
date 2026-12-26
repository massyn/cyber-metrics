---
metric_id: ac_leavers_disabled
title: Identity - Leavers with disabled accounts
domain: Identity
type: control
description: |
  The percentage of people whose employment has ended who no longer have an
  active account. A leaver who keeps a working account can still reach company
  systems and data.
slo: [0.98, 1.0]
weight: 0.8
controls: [IAM-006]
tags: [google_workspace, joiners-movers-leavers, accounts]
how: |
  Measures the percentage of people whose employment has ended, according to Salesforce (Krow project resources), who no longer have an active Google Workspace account. A leaver who keeps a working account retains access they should no longer have. People who were rehired and still have a current record are not leavers. Compliant means the Google Workspace account is disabled or removed. Nothing is assessed until Google Workspace has collected accounts.
---
WITH employment AS (
  SELECT
    LOWER(user_email__c) AS email,
    DATE(employment_end_date__c) AS end_date
  FROM src_salesforce_krow__project_resources__c
  WHERE
    NOT user_email__c IS NULL
),
leavers AS (
  SELECT
    email,
    MAX(end_date) AS end_date
  FROM employment
  GROUP BY
    email
  HAVING
    COUNT(*) = COUNT(end_date)
    AND MAX(end_date) < CURRENT_DATE
)
SELECT
  l.email AS resource_id,
  CASE
    WHEN EXISTS (
      SELECT 1
      FROM src_google_workspace_users AS u
      WHERE
        LOWER(u.primary_email) = l.email
        AND u.suspended = 0 AND u.archived = 0
    )
    THEN 0
    ELSE 1
  END AS compliance,
  'Left ' || l.end_date || ', Google Workspace account ' || CASE
    WHEN EXISTS (
      SELECT 1
      FROM src_google_workspace_users AS u
      WHERE
        LOWER(u.primary_email) = l.email
        AND u.suspended = 0 AND u.archived = 0
    )
    THEN 'still active'
    ELSE 'disabled or removed'
  END AS detail
FROM leavers AS l
WHERE
  EXISTS (SELECT 1 FROM src_google_workspace_users)
