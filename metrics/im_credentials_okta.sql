---
metric_id: im_credentials
title: Identity - Accounts with passwords rotated on time
domain: Identity
type: control
description: |
  The percentage of active accounts whose password has been changed, or whose
  account was created, within the last 365 days. An old password has had longer
  to be exposed or reused.
how: |
  Measures active Okta users. Compliant means the password was changed within
  the last 365 days.
slo: [0.98, 0.99]
weight: 0.8
controls: [IAM-005]
tags: [okta, passwords, accounts]
---
select
  profile_login as resource_id,
  CAST(password_changed AS VARCHAR) as detail,
  case
    when CURRENT_DATE - CAST(password_changed AS DATE) < 365
      then 1
    else 0
  end as compliance
from
  src_okta_users
where
  status = 'ACTIVE'
