---
metric_id: ns_domains_expiring
title: Network - Domains not about to expire (DNSimple)
domain: Network
type: risk
description: |
  The percentage of DNS domains that are set to expire within the next month, which could lead to service disruptions if not renewed in time.
how: |
  Find all domains registered with DNSimple. Domains are considered compliant if
  they are set to auto-renew, or don't expire within the next 30 days.
slo: [0.99, 1.0]
weight: 0.2
controls: [NS-014]
tags: [dnsimple, domains, dns]
---
SELECT
  name AS resource_id,
  CASE WHEN auto_renew OR CAST(expires_on AS DATE) > CURRENT_DATE + 30 THEN 1 ELSE 0 END AS compliance,
  'Expires ' || CAST(CAST(expires_on AS DATE) AS VARCHAR) || CASE WHEN auto_renew THEN ', auto-renew on' ELSE ', auto-renew off' END AS detail
FROM src_dnsimple_domains
WHERE state = 'registered'
