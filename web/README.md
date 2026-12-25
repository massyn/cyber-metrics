# Metrics dashboard

A Flask app that shows the results of the last `python metrics.py` run. It reads `summary.parquet` and `detail.parquet`. It never runs a metric and doesn't need posture's source files.

## Quick start

```bash
python metrics.py        # from the repo root, to write the results
python dashboard.py      # http://127.0.0.1:5000
```

## Pages

Where several `.sql` files share a `metric_id`, the dashboard shows them as one metric and adds up their compliant and total resources.

| Page | Address | Shows |
|------|---------|-------|
| Overview | `/` | The weighted score, its trend by day, how many metrics have each status, and a score for each domain, weakest first. Click a domain to open it, or a status to list its metrics |
| Domain | `/domain/<name>`, such as `/domain/user-security` | The same for one domain, with its metrics and their scores. Click a status to show only those metrics, and again to show all |
| Metric list | `/metrics` | The metrics with one status or tag, across every domain. Opened from a status on the overview or a tag on a metric |
| Metric | `/metric/<metric_id>` | The score, trend, description, each file's score where there are several, and every resource. Filter by compliance or text, and sort by any column |

All but the metric page can be filtered by type and tags. With several tags chosen, a metric needs only one of them.

The gauges, score tracks and trend use the same [three red, amber and green blocks](../metrics/README.md#scores) as `metrics.py`. They are SVG drawn on the server.

The trend comes from the daily history in `summary.parquet`, so it needs runs on at least two days to draw a line.

Only metrics that returned rows are in the results, so skipped and failed metrics aren't shown.

## Configuration

Read from the environment or the repository's `.env`.

| Variable | Default | Purpose |
|----------|---------|---------|
| `METRICS_OUTPUT` | `data` | Folder holding the result files; relative to the repository root |
| `DASHBOARD_PAGE_SIZE` | `50` | Rows per page on a metric |
| `DASHBOARD_HOST` | `127.0.0.1` | Address to listen on |
| `DASHBOARD_PORT` | `5000` | Port to listen on |
| `FLASK_DEBUG` | `false` | Flask debug mode |
| `DASHBOARD_SECRET_KEY` | random per process | Signs flash messages |

There is no sign-in, so keep it on your own machine or behind something that authenticates.

## Layout

| Path | Purpose |
|------|---------|
| `../dashboard.py` | What you run: loads `.env` and starts the app |
| `config.py` | Settings from the environment |
| `results.py` | Reads the parquet files |
| `scorecard.py`, `detail.py` | Scoring, filtering and paging |
| `charts.py` | Works out the positions for the gauge and trend |
| `routes.py`, `templates/`, `static/` | The pages |

Tests are in `tests/test_dashboard.py`.
