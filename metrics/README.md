# Metric library

This page is for running the metrics and writing your own. Each `.sql` file in this folder is one metric for one data source: YAML front matter describing it, then a DuckDB query that scores every resource. [`metrics.py`](../metrics.py) runs the queries against posture's parquet files and writes the results to Parquet.

## Running the metrics

```bash
python metrics.py
```

These options can also be set in the environment or `.env`.

| Option | Variable | Default |
|--------|----------|---------|
| `--data` | `POSTURE_OUTPUT` | `data/source` |
| `--metrics` | `METRICS_PATH` | `metrics` |
| `--output` | `METRICS_OUTPUT` | `data` |

A run ends with two lists:

- Skipped: a parquet file is missing, usually for a tool you don't collect.
- Failed: the query errored, or returned something that can't be scored. These are the ones to fix.

To work on particular metrics:

```bash
python metrics.py --metric vm_posture_urgent --debug
```

`--metric` takes a file name (with or without `.sql`), a `metric_id` or a glob such as `"vm_*"`, and can be repeated. It prints the scores and writes no files, so your results and history are left alone. `--debug` logs each query, the full traceback of a failure and the first 10 rows returned.

A skipped or failed metric doesn't stop the others. The exit status is non-zero if no metric returned data or, with `--metric`, if any of them failed. It is also non-zero if a folder is missing or `--metric` matches nothing.

## Scores

Each score is printed with a bar of three equal blocks: red (below the minimum in `slo`), amber (between the minimum and the target) and green (at or above the target). How far into a block the bar reaches shows where the score sits between that colour's limits.

```text
|#####.....|..........|..........|   half way to the minimum
|##########|#####.....|..........|   half way from the minimum to the target
|##########|##########|##########|   100%
```

## File names

`<metric_id>_<vendor>.sql`, for example `ns_domains_with_spf_cloudflare.sql`. The file name is written to the results as `filename`. Files that measure the same thing from different sources share a `metric_id`, and each is scored on its own. A metric that can't be measured yet is `<metric_id>.sql`: front matter with no query.

## Format

```sql
---
metric_id: im_authentication_mfa
title: Identity - Users with multi-factor authentication
domain: Identity
type: control
description: |
  Active users who have at least one MFA factor.
how: |
  Find all active Okta users, and check whether each has an active factor.
slo: [0.9, 0.95]
weight: 0.8
controls: [IAM-002]
tags: [okta, mfa, accounts]
---
SELECT
  u.profile_login AS resource_id,
  CASE WHEN count(f.id) > 0 THEN 1 ELSE 0 END AS compliance,
  CAST(count(f.id) AS VARCHAR) || ' active MFA factors' AS detail
FROM src_okta_users AS u
LEFT JOIN src_okta_user_factors AS f ON f.user_id = u.id AND f.status = 'ACTIVE'
WHERE u.status = 'ACTIVE'
GROUP BY u.profile_login
```

| Field | Required | Description |
|-------|----------|-------------|
| `metric_id` | yes | Shared by the files that measure the same thing |
| `title` | yes | `Domain - What compliant looks like`, the same in every file that shares a `metric_id`. A metric with one file may end in `(Vendor)`. Worded so that 100% is good, with no "%" or "percentage" |
| `domain` | yes | `Application`, `Assets`, `Backup`, `Cloud`, `Configuration`, `Data`, `Email`, `Endpoint`, `Governance`, `Hygiene`, `Identity`, `Incident Response`, `Monitoring`, `Network`, `Operations`, `Third Party`, `User Security` or `Vulnerability` (add others as needed) |
| `type` | yes | `control`, `risk` or `performance` |
| `description` | yes | The risk being addressed and what compliant means. The same in every file that shares a `metric_id` |
| `how` | no | How the query works it out |
| `slo` | yes | `[minimum, target]`, each from 0 to 1 |
| `weight` | yes | 0 to 1. How much the metric should count in a combined score |
| `controls` | no | The ids of the [controls](https://controls.massyn.net) the metric measures, such as `[IAM-002]`. Give every metric one where a control fits, and leave it out rather than force a match. Framework mappings come from the control |
| `tags` | no | Short lower case words for filtering |
| `params` | no | `name: default` whole numbers the query reads with `getvariable('name')`. See [Day limits](#day-limits) |

## Query

One DuckDB `SELECT` (or `WITH`) returning:

| Column | Description |
|--------|-------------|
| `resource_id` | The thing assessed: a login, hostname, domain and so on |
| `compliance` | `1` passes, `0` fails, a fraction is partial credit |
| `detail` | The reason, as text. Cast dates and numbers with `CAST(... AS VARCHAR)` |

Other columns are ignored.

### Source tables

Write `src_<source>_<resource>` for a posture table, such as `src_okta_users`. Before running the query, each `src_` name that follows `FROM` or `JOIN` is replaced with a read of `<POSTURE_OUTPUT>/<source>_<resource>.parquet`.

- Give a table an alias to qualify its columns: `FROM src_okta_users AS u`, then `u.id`. `src_okta_users.id` will not work.
- Use `JOIN`, not a comma list: in `FROM src_a, src_b` the second name is not replaced.

[schema.md](../schema.md) shows how results are built. Every table and column posture collects is listed in [posture's docs](https://github.com/massyn/posture/blob/main/docs/index.md).

## Vulnerability urgency

The `vm_posture_*` and `vm_performance_*` metrics call a vulnerability **urgent** if its CVE is on CISA's [Known Exploited Vulnerabilities (KEV) list](https://www.cisa.gov/known-exploited-vulnerabilities-catalog), or can be attacked over the network (`AV:N`) with no login (`PR:N`) and no user action (`UI:N`) and gives full control (`C:H/I:H/A:H`). Everything else is **normal**. The CVE details come from posture's `cve_db` source, so include `cve_db` in `POSTURE_ALSO`. Every file has its own copy of the rule, and a test checks that the copies match.

## Day limits

| Set in `.env` | Default | Used for |
|---|---|---|
| `VM_URGENT_SLA_DAYS` | 14 | Days an urgent vulnerability may stay on a system |
| `VM_NORMAL_SLA_DAYS` | 90 | Days a normal vulnerability may stay on a system |
| `VM_URGENT_AGED_DAYS` | 14 | An urgent CVE is aged this long after publication |
| `VM_NORMAL_AGED_DAYS` | 30 | A normal CVE is aged this long after publication |

To do the same in another metric, declare `params` in its front matter. An environment variable with the name in upper case overrides the default.

## Adding a metric

1. Add `<metric_id>_<vendor>.sql` here.
2. Run `python metrics.py` from the repo root, and check the log for query errors and the printed table for its score.
3. Run `python -m pytest`.

The full catalogue is in [00-docs/metrics.md](../00-docs/metrics.md).
