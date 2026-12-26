---
metric_id: dp_volume_encrypted
title: Data - Computers with encrypted volumes
domain: Data
type: risk
description: |
  The percentage of computers whose disk is encrypted, so that a lost or stolen
  device does not expose its data.
how: |
  Active Windows devices registered in Okta are considered compliant if Okta reports all internal volumes, or the full disk, as encrypted.
slo: [0.9, 0.95]
weight: 0.5
controls: [DP-002]
tags: [okta, encryption, endpoint]
---
SELECT
  profile_displayname AS resource_id,
  CASE WHEN profile_diskencryptiontype IN ('ALL_INTERNAL_VOLUMES', 'FULL') THEN 1 ELSE 0 END AS compliance,
  'Disk encryption: ' || coalesce(profile_diskencryptiontype, 'not reported') AS detail
FROM src_okta_devices
WHERE profile_platform = 'WINDOWS'
  AND status = 'ACTIVE'
