---
metric_id: dr_backup_coverage
title: Backup - Systems with backups configured
domain: Backup
type: control
description: |
  The percentage of systems with backups configured in accordance with their Service Level Objectives (SLO), ensuring critical data can be restored in the event of a failure, which is essential for maintaining business continuity and mitigating the impact of data loss.
how: |
  Find all systems that require backups and match them against the backup
  platform's job configuration. Systems are considered compliant if a backup is
  configured at the frequency their SLO requires.
slo: [0.9, 0.95]
weight: 0.5
controls: [RR-001]
tags: [backup]
---
