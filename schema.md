# Data schema

For anyone reading the result files or writing a query: how a metric file turns into result files, and how the metrics read posture's data.

## From metric to results

```mermaid
flowchart LR
    subgraph metric["Metric file (metrics/*.sql)"]
        direction TB
        m_filename["file name"]
        subgraph front["Front matter"]
            direction TB
            m_metric_id["metric_id"]
            m_title["title"]
            m_domain["domain"]
            m_description["description"]
            m_how["how"]
            m_weight["weight"]
            m_controls["controls"]
            m_slo["slo: [minimum, target]"]
            m_type["type"]
            m_tags["tags"]
            m_params["params"]
        end
        subgraph query["Query returns one row per resource"]
            direction TB
            m_resource_id["resource_id"]
            m_compliance["compliance (0 to 1)"]
            m_detail["detail"]
        end
    end

    run(["Run date (UTC)"])

    subgraph detail["detail.parquet: one row per resource per file"]
        direction TB
        d_datestamp["datestamp"]
        d_filename["filename"]
        d_metric_id["metric_id"]
        d_title["title"]
        d_domain["domain"]
        d_type["type"]
        d_tags["tags"]
        d_controls["controls"]
        d_description["description"]
        d_how["how"]
        d_weight["weight"]
        d_slo_min["slo_min"]
        d_slo["slo"]
        d_resource_id["resource_id"]
        d_compliance["compliance"]
        d_detail["detail"]
    end

    subgraph summary["summary.parquet: one row per file per day"]
        direction TB
        s_datestamp["datestamp"]
        s_filename["filename"]
        s_metric_id["metric_id"]
        s_title["title"]
        s_domain["domain"]
        s_type["type"]
        s_tags["tags"]
        s_controls["controls"]
        s_weight["weight"]
        s_slo_min["slo_min"]
        s_slo["slo"]
        s_totalok["totalok"]
        s_total["total"]
    end

    run --> d_datestamp
    m_filename --> d_filename
    m_metric_id --> d_metric_id
    m_title --> d_title
    m_domain --> d_domain
    m_type --> d_type
    m_tags --> d_tags
    m_controls --> d_controls
    m_description --> d_description
    m_how --> d_how
    m_weight --> d_weight
    m_slo -- minimum --> d_slo_min
    m_slo -- target --> d_slo
    m_resource_id --> d_resource_id
    m_compliance --> d_compliance
    m_detail --> d_detail

    d_datestamp --> s_datestamp
    d_filename --> s_filename
    d_metric_id --> s_metric_id
    d_title --> s_title
    d_domain --> s_domain
    d_type --> s_type
    d_tags --> s_tags
    d_controls --> s_controls
    d_weight --> s_weight
    d_slo_min --> s_slo_min
    d_slo --> s_slo
    d_compliance -- sum --> s_totalok
    d_resource_id -- count of rows --> s_total

    classDef unused fill:#ffcdd2,stroke:#c62828,color:#000
    class m_params unused
```

Every row a query returns gets the file's name and front matter added. Columns other than `resource_id`, `compliance` and `detail` are dropped, and so are rows whose `compliance` is not a number.

The summary groups those rows by file. `totalok` is the sum of `compliance`, so partial credit counts, and `total` is the number of rows. The score of a file is `totalok / total`.

Files that share a `metric_id` are one metric. The dashboard and the printed scores add up `totalok` and `total` across them, so a resource that two files return counts twice.

| File | On each run |
|------|-------------|
| `detail.parquet` | Replaced |
| `summary.parquet` | Today's rows (UTC) are replaced and earlier days are kept |

A metric that is skipped, fails or returns no rows is in neither file, and a run with `--metric` writes nothing. `params` (in red) sets the query's day limits. It isn't written to the results, and neither is the query.

`tags` and `controls` are lists in both files. In DuckDB, filter them with `WHERE list_contains(tags, 'okta')` or `WHERE list_contains(controls, 'IAM-002')`. `controls` holds the ids of the [controls](https://controls.massyn.net) the metric measures. It is empty for a metric with no control, and missing from summary rows written before it was recorded.

The file format is described in [metrics/README.md](metrics/README.md).

## Source data

[posture](https://github.com/massyn/posture)'s `posturecollect` writes one Parquet file per table. [posture's docs](https://github.com/massyn/posture/blob/main/docs/index.md) list every source, table and column, and the credentials each one needs.

What matters to the metrics:

- A query names a table `src_<source>_<resource>`, which reads `<POSTURE_OUTPUT>/<source>_<resource>.parquet`.
- Columns are typed, so a timestamp needs only `CAST(field AS DATE)`. Cast it to `VARCHAR` before using it in `detail`.
- `cve_db`, `macadmins` and `endoflife` need no credentials, so they are only collected when named in `POSTURE_ALSO` (`.env.example` includes them).
- Many metrics only assess resources seen in the last 30 days.

## Joining sources

| What | Join on |
|---|---|
| Devices across sources (CrowdStrike, Kandji, Workspace ONE, the Salesforce asset register) | `upper(serial_number)` |
| Staff records to Okta users | email address, in lower case |
| KnowBe4 to Okta users | email address |

A person can have several staff records (when rehired, for example), so treat someone as a leaver only when every record for their email has ended.

## Vulnerability urgency

A vulnerability is **urgent** if its CVE is on CISA's [Known Exploited Vulnerabilities (KEV) list](https://www.cisa.gov/known-exploited-vulnerabilities-catalog), or can be attacked over the network with no login and no user action and gives full control. Everything else is **normal**. The rule and the day limits are in [metrics/README.md](metrics/README.md#vulnerability-urgency).
