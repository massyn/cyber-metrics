"""Read the parquet files metrics.py writes. Nothing here runs a metric."""

from __future__ import annotations

from pathlib import Path

import pandas as pd

SUMMARY_COLUMNS = {
    "datestamp",
    "filename",
    "metric_id",
    "title",
    "domain",
    "type",
    "tags",
    "slo",
    "slo_min",
    "weight",
    "totalok",
    "total",
}


class ResultsError(RuntimeError):
    """The result files are missing, or were written by an older metrics.py."""


def load_summary(folder: Path) -> tuple[pd.DataFrame, pd.DataFrame]:
    """The whole history (one row per metric file per day) and the most recent run's rows."""
    path = folder / "summary.parquet"
    if not path.is_file():
        raise ResultsError(f"No results in {folder}. Run python metrics.py first.")
    summary = pd.read_parquet(path)
    if SUMMARY_COLUMNS - set(summary.columns):
        raise ResultsError(f"{path} is out of date. Run python metrics.py again.")
    latest = summary[summary["datestamp"] == summary["datestamp"].max()]
    if latest["type"].isna().any():
        raise ResultsError(f"{path} is out of date. Run python metrics.py again.")
    return summary, latest


def metric_detail(folder: Path, filenames: tuple[str, ...]) -> pd.DataFrame:
    """Every resource row of one metric's files. Only their rows are read."""
    path = folder / "detail.parquet"
    if not path.is_file():
        raise ResultsError(f"No results in {folder}. Run python metrics.py first.")
    return pd.read_parquet(path, filters=[("filename", "in", list(filenames))])
