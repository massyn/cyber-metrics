from __future__ import annotations

import datetime
from pathlib import Path

import pandas as pd

from metrics import DETAIL_COLUMNS, SUMMARY_COLUMNS, main


def run(metrics_path: Path, data_path: Path, output: Path) -> int:
    return main(
        [
            "--metrics",
            str(metrics_path),
            "--data",
            str(data_path),
            "--output",
            str(output),
        ]
    )


def test_writes_detail_and_summary(
    metrics_path: Path, data_path: Path, tmp_path: Path
) -> None:
    output = tmp_path / "out"
    assert run(metrics_path, data_path, output) == 0

    detail = pd.read_parquet(output / "detail.parquet")
    assert detail.columns.tolist() == DETAIL_COLUMNS
    assert len(detail) == 6

    summary = pd.read_parquet(output / "summary.parquet")
    assert summary.columns.tolist() == SUMMARY_COLUMNS
    scores = summary.set_index("filename")[["totalok", "total"]]
    assert scores.loc["dp_encryption_acme.sql"].tolist() == [3, 4]
    assert scores.loc["im_mfa_acme.sql"].tolist() == [1, 2]

    # type, tags and controls can be filtered on in both files
    for frame in (detail, summary):
        assert set(frame["type"]) == {"control"}
        assert all("test" in tags for tags in frame["tags"])
        assert all(list(ids) == ["XX-001"] for ids in frame["controls"])


def test_history_replaces_today_keeps_older_days_and_drops_old_columns(
    metrics_path: Path, data_path: Path, tmp_path: Path
) -> None:
    output = tmp_path / "out"
    output.mkdir()
    pd.DataFrame(
        {
            "datestamp": ["2020-01-01"],
            "metric_id": ["im_mfa"],
            "totalok": [1],
            "total": [1],
            "business_unit": ["undefined"],
        }
    ).to_parquet(output / "summary.parquet")

    assert run(metrics_path, data_path, output) == 0
    assert run(metrics_path, data_path, output) == 0

    summary = pd.read_parquet(output / "summary.parquet")
    assert summary.columns.tolist() == SUMMARY_COLUMNS
    assert len(summary) == 3
    assert (summary["datestamp"] == datetime.date(2020, 1, 1)).sum() == 1


def test_nothing_is_written_when_no_metric_has_data(
    metrics_path: Path, tmp_path: Path
) -> None:
    empty = tmp_path / "empty"
    empty.mkdir()
    output = tmp_path / "out"
    assert run(metrics_path, empty, output) == 1
    assert not output.exists()


def test_filtered_run_writes_nothing(
    metrics_path: Path, data_path: Path, tmp_path: Path, capsys
) -> None:
    output = tmp_path / "out"
    args = ["--metrics", str(metrics_path), "--data", str(data_path)]
    args += ["--output", str(output), "--metric", "dp_*"]
    assert main(args) == 0
    assert not output.exists()
    printed = capsys.readouterr().out
    assert "dp_encryption " in printed and "im_mfa_acme" not in printed


def test_missing_source_is_skipped_and_debug_shows_the_query(
    metrics_path: Path, data_path: Path, capsys, caplog
) -> None:
    args = ["--metrics", str(metrics_path), "--data", str(data_path), "--debug"]
    assert main([*args, "--metric", "im_mfa"]) == 0  # im_mfa_other has no table
    printed = capsys.readouterr().out
    assert "Source table not found" in printed and "Failed:" not in printed
    assert "0 failed, 1 skipped" in printed
    assert "read_parquet(" in caplog.text


def test_broken_query_is_reported_as_failed(
    metrics_path: Path, data_path: Path, capsys
) -> None:
    good = (metrics_path / "im_mfa_acme.sql").read_text(encoding="utf-8")
    front = good.split("\n---\n")[0]
    broken = f"{front}\n---\nSELECT no_such_column\n"
    (metrics_path / "broken_acme.sql").write_text(broken, encoding="utf-8")

    args = ["--metrics", str(metrics_path), "--data", str(data_path)]
    assert main([*args, "--metric", "broken_acme"]) == 1
    printed = capsys.readouterr().out
    assert "Failed:" in printed and "1 failed, 0 skipped" in printed


def test_unknown_metric_is_an_error(metrics_path: Path, data_path: Path) -> None:
    args = ["--metrics", str(metrics_path), "--data", str(data_path)]
    assert main([*args, "--metric", "nope"]) == 1


def test_history_written_with_slug_is_carried_over_as_filename(
    metrics_path: Path, data_path: Path, tmp_path: Path
) -> None:
    output = tmp_path / "out"
    output.mkdir()
    old = {"datestamp": ["2020-01-01"], "slug": ["im_mfa_acme"], "total": [1]}
    pd.DataFrame(old).to_parquet(output / "summary.parquet")

    assert run(metrics_path, data_path, output) == 0
    summary = pd.read_parquet(output / "summary.parquet")
    older = summary[summary["datestamp"] == datetime.date(2020, 1, 1)]
    assert older["filename"].tolist() == ["im_mfa_acme.sql"]
