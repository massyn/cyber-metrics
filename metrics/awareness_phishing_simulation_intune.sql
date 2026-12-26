---
metric_id: awareness_phishing_simulation
title: User Security - Attack simulation participants not compromised
domain: User Security
type: control
description: |
  Measures the percentage of users targeted by Microsoft 365 Attack Simulation Training (surfaced via the Intune collector) who did not fall for the simulated attack. Intune's device catalog carries no per-device compliance-state resource, so attack-simulation resilience - a genuine user-security signal with a clear pass/fail column - is used as this source's representative metric instead.
slo: [0.85, 0.95]
weight: 0.5
controls: [AWR-003]
tags: [intune, security-awareness, phishing]
---
SELECT
  u.user_id AS resource_id,
  CASE
    WHEN u.is_compromised = 1 THEN 0
    ELSE 1
  END AS compliance,
  COALESCE(u.display_name, u.email, u.user_id) || CASE WHEN u.is_compromised = 1 THEN ' (compromised)' ELSE '' END AS detail
FROM
  src_intune_attack_simulation_users u
WHERE
  u.user_id IS NOT NULL
