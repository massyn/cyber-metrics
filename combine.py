"""A metric is its metric_id, measured by one or more .sql files: add their results together."""

from __future__ import annotations

import pandas as pd


def by_metric(summary: pd.DataFrame) -> pd.DataFrame:
    """One row per metric_id per day from summary rows, which are one per file per day.

    Compliant and total resources are added up, so a resource that two files return counts twice.
    """
    rows = []
    for (day, metric_id), group in summary.sort_values("filename").groupby(
        ["datestamp", "metric_id"]
    ):
        first = group.iloc[0]
        title = first["title"] if isinstance(first["title"], str) else metric_id
        tags: set[str] = set()
        for value in group["tags"]:
            # rows from before tags were recorded have none
            if value is not None and not isinstance(value, float):
                tags.update(value)
        rows.append(
            {
                "datestamp": day,
                "metric_id": metric_id,
                "title": title,
                **{
                    key: first[key]
                    for key in ("domain", "type", "slo", "slo_min", "weight")
                },
                "tags": tuple(sorted(tags)),
                "filenames": tuple(group["filename"]),
                "totalok": group["totalok"].sum(),
                "total": group["total"].sum(),
            }
        )
    return pd.DataFrame(rows)
