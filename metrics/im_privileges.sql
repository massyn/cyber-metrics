---
metric_id: im_privileges
title: Identity - Privileged accounts under control
domain: Identity
type: risk
description: |
  The percentage of user accounts configured without administrative rights, which is critical for reducing the attack surface, limiting the potential impact of compromised credentials, and aligning with least-privilege security principles to protect organizational systems and data.
how: |
  Find all active user accounts from the identity provider and check their
  assigned roles and group memberships. Users are considered compliant if they
  hold no administrative roles.
slo: [0.9, 0.95]
weight: 0.5
controls: [IAM-004]
tags: [privileged-access]
---
