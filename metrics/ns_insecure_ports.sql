---
metric_id: ns_insecure_ports
title: Network - External endpoints without insecure ports exposed
domain: Network
type: risk
description: |
  The percentage of endpoints that expose no insecure port, such as Telnet or
  FTP. These services send data or sign-ins with little or no protection.
how: |
  Find all external-facing endpoints from your external attack surface or
  network scanning tools and check their open ports. Endpoints are considered
  compliant if they expose no insecure ports (e.g. Telnet, FTP, SMB, RDP or
  unencrypted database ports).
slo: [0.9, 0.95]
weight: 0.5
controls: [NS-005]
tags: [attack-surface]
---
