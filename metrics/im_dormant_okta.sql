---
metric_id: im_dormant
title: Identity - Accounts that have been used recently (Okta)
domain: Identity
type: control
description: |
  Dormant Identities tracks the number of unused or inactive accounts within
  the organization, providing critical insight into potential security risks
  as dormant accounts are prime targets for unauthorized access and
  exploitation, making their identification and timely deactivation essential
  for reducing the attack surface and maintaining robust access controls.
how: |
  Find all active users from Okta and check their last login date.
  Users are considered compliant if they have logged in within the last 90
  days, ensuring accounts are actively used and not dormant.
slo: [0.98, 0.99]
weight: 0.8
controls: [IAM-006]
tags: [okta, dormant-accounts, accounts]
---
select
  profile_login as resource_id,
  CAST(last_login AS VARCHAR) as detail,
  case
    when CURRENT_DATE - CAST(last_login AS DATE) < 90 then 1
    else 0
  end as compliance
from
  src_okta_users
where
  status = 'ACTIVE'
