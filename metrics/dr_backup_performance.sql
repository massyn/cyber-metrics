---
metric_id: dr_backup_performance
title: Backup - Backups that succeeded
domain: Backup
type: performance
description: |
  The percentage of backups that are succeeding on schedule. A backup that has
  stopped working is often only discovered when a restore is needed.
how: |
  Find all systems with backups configured and check the result of their most
  recent backup jobs. Systems are considered compliant if a backup completed
  successfully within the window their SLO requires.
slo: [0.9, 0.95]
weight: 0.5
controls: [RR-001]
tags: [backup]
---
