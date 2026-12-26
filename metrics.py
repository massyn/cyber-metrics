"""Run every metric against posture's parquet files and write the results as data files.

python metrics.py --data data/source --metrics metrics --output data
python metrics.py --metric vm_posture_urgent --debug       # work on one metric; writes no files

detail.parquet   one row per resource per metric, replaced on every run
summary.parquet  one row per metric per day; today's rows are replaced, older days are kept
"""

from __future__ import annotations

import argparse
import datetime
import fnmatch
import logging
import os
import sys
from pathlib import Path

import pandas as pd
from dotenv import load_dotenv

from combine import by_metric
from definitions import MetricDefinition, load_definitions
from rag import bar
from runner import MetricRun, run_metric

logger = logging.getLogger("metrics")

REPO_ROOT = Path(__file__).resolve().parent

METRIC_COLUMNS = [
    "datestamp",
    "filename",
    "metric_id",
    "title",
    "domain",
    "type",
    "tags",
    "controls",
    "description",
    "how",
    "weight",
    "slo_min",
    "slo",
]
DETAIL_COLUMNS = [*METRIC_COLUMNS, "resource_id", "compliance", "detail"]
SUMMARY_KEYS = [
    "datestamp",
    "filename",
    "metric_id",
    "title",
    "domain",
    "type",
    "slo",
    "slo_min",
    "weight",
]
# lists can't be grouped on, so they are added to the summary afterwards
LIST_COLUMNS = ["tags", "controls"]
SUMMARY_COLUMNS = [*SUMMARY_KEYS, *LIST_COLUMNS, "totalok", "total"]


def build_detail(runs: list[MetricRun], datestamp: datetime.date) -> pd.DataFrame:
    """Every resource row of every metric, labelled with the metric it belongs to."""
    frames = []
    for run in runs:
        if run.detail.empty:
            continue
        metadata = {
            name: getattr(run.definition, name)
            for name in METRIC_COLUMNS
            if name not in ("datestamp", *LIST_COLUMNS)
        }
        # a list per row: assigning the tuple itself would be read as a column
        lists = {
            name: [list(getattr(run.definition, name))] * len(run.detail)
            for name in LIST_COLUMNS
        }
        frames.append(run.detail.assign(datestamp=datestamp, **lists, **metadata))
    if not frames:
        return pd.DataFrame(columns=DETAIL_COLUMNS)
    return pd.concat(frames, ignore_index=True)[DETAIL_COLUMNS]


def summarise(detail: pd.DataFrame) -> pd.DataFrame:
    """Passed and total resources per file."""
    summary = detail.groupby(SUMMARY_KEYS, dropna=False)["compliance"].agg(
        totalok="sum", total="count"
    )
    # every row of a file has the same lists
    files = detail.drop_duplicates("filename").set_index("filename")
    summary = summary.reset_index()
    for name in LIST_COLUMNS:
        summary[name] = summary["filename"].map(files[name])
    return summary[SUMMARY_COLUMNS]


def merge_history(summary: pd.DataFrame, path: Path) -> pd.DataFrame:
    """Add this run to the earlier days in summary.parquet, replacing any rows with the same date."""
    if not path.is_file():
        return summary
    history = pd.read_parquet(path)
    # history written before the column was renamed
    if "slug" in history and "filename" not in history:
        history["filename"] = history.pop("slug") + ".sql"
    history = history.reindex(columns=SUMMARY_COLUMNS)
    history["datestamp"] = pd.to_datetime(history["datestamp"]).dt.date
    history = history[~history["datestamp"].isin(summary["datestamp"])]
    if history.empty:
        return summary
    return pd.concat([history, summary], ignore_index=True)


def write_parquet(frame: pd.DataFrame, path: Path) -> None:
    """Write via a temporary file, so an interrupted run can't destroy the history."""
    temporary = path.with_name(path.name + ".tmp")
    frame.to_parquet(temporary, index=False)
    temporary.replace(path)
    logger.info("Wrote %d rows to %s", len(frame), path)


def select(
    definitions: list[MetricDefinition], patterns: list[str]
) -> list[MetricDefinition]:
    """Those whose file name (with or without .sql) or metric_id matches any pattern."""
    return [
        d
        for d in definitions
        if any(
            fnmatch.fnmatchcase(name, pattern)
            for pattern in patterns
            for name in (d.filename, d.name, d.metric_id)
        )
    ]


def grouped_report(problems: list[tuple[str, str]]) -> str:
    """Each distinct reason once, with the files that hit it, most common first.

    problems is (reason, filename) pairs.
    """
    grouped: dict[str, list[str]] = {}
    for reason, filename in problems:
        grouped.setdefault(reason.strip().splitlines()[0], []).append(filename)
    lines = []
    for reason, files in sorted(grouped.items(), key=lambda g: (-len(g[1]), g[0])):
        lines += [f"{len(files):4d}  {reason}", f"      {', '.join(files)}"]
    return "\n".join(lines)


def parse_args(argv: list[str] | None = None) -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Run the metrics against posture's parquet files."
    )
    parser.add_argument(
        "--data",
        type=Path,
        default=os.environ.get("POSTURE_OUTPUT", REPO_ROOT / "data" / "source"),
        help="folder of posture's parquet files (env POSTURE_OUTPUT, default data/source)",
    )
    parser.add_argument(
        "--metrics",
        type=Path,
        default=os.environ.get("METRICS_PATH", REPO_ROOT / "metrics"),
        help="folder of metric .sql files (env METRICS_PATH, default metrics)",
    )
    parser.add_argument(
        "--output",
        type=Path,
        default=os.environ.get("METRICS_OUTPUT", REPO_ROOT / "data"),
        help="folder to write the results to (env METRICS_OUTPUT, default data)",
    )
    parser.add_argument(
        "--metric",
        action="append",
        help="only run this file name or metric_id (globs allowed, may be repeated); writes no files",
    )
    parser.add_argument(
        "--debug",
        action="store_true",
        help="log each query as run, full tracebacks and the first rows returned",
    )
    return parser.parse_args(argv)


def print_scores(scores: pd.DataFrame, summary: pd.DataFrame) -> None:
    """The score table, each row followed by its red/amber/green bar."""
    # colour only for a terminal, and plain characters if it can't print the others
    colour = sys.stdout.isatty() and not os.environ.get("NO_COLOR")
    try:
        "█·│".encode(sys.stdout.encoding)
        unicode = True
    except UnicodeEncodeError:
        unicode = False
    header, *rows = scores.to_string(index=False).split("\n")
    print(header)
    for row, metric in zip(rows, summary.itertuples()):
        value = metric.totalok / metric.total
        drawn = bar(value, metric.slo_min, metric.slo, colour=colour, unicode=unicode)
        print(f"{row}  {drawn}")


def main(argv: list[str] | None = None) -> int:
    load_dotenv()
    args = parse_args(argv)
    logging.basicConfig(
        level=logging.INFO, format="%(asctime)s %(levelname)s %(name)s: %(message)s"
    )
    for name in ("metrics", "runner", "definitions"):
        logging.getLogger(name).setLevel(
            logging.DEBUG if args.debug else logging.NOTSET
        )
    # a Windows console can't print every character a scanner returns
    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(errors="replace")

    for folder in (args.data, args.metrics):
        if not folder.is_dir():
            logger.error("Folder not found: %s", folder)
            return 1

    definitions = load_definitions(args.metrics)
    if args.metric:
        definitions = select(definitions, args.metric)
        if not definitions:
            logger.error("No metric matches %s", ", ".join(args.metric))
            return 1

    runs = []
    for definition in definitions:
        run = run_metric(definition, args.data)
        runs.append(run)
        if args.debug:
            logger.debug(
                "%s returned %d rows\n%s",
                definition.filename,
                len(run.detail),
                run.detail.head(10).to_string(index=False),
            )

    detail = build_detail(runs, datetime.datetime.now(datetime.timezone.utc).date())
    summary = summarise(detail)
    # a filtered run would replace detail.parquet with only the metrics it ran
    if not args.metric and not detail.empty:
        args.output.mkdir(parents=True, exist_ok=True)
        write_parquet(detail, args.output / "detail.parquet")
        summary_path = args.output / "summary.parquet"
        write_parquet(merge_history(summary, summary_path), summary_path)

    metrics = by_metric(summary) if not detail.empty else summary
    if not detail.empty:
        scores = metrics[["metric_id", "totalok", "total"]].assign(
            files=metrics["filenames"].map(len),
            score=(metrics["totalok"] / metrics["total"] * 100).round(2),
        )
        print_scores(scores, metrics)
    skipped = [(run.skipped, run.definition.filename) for run in runs if run.skipped]
    errors = [(e, run.definition.filename) for run in runs for e in run.errors]
    failed = sum(bool(run.errors) for run in runs)
    # failures go last, so they are what's left on the screen
    if skipped:
        print("\nSkipped, not run because a parquet file is missing:")
        print(grouped_report(skipped))
    if errors:
        print("\nFailed:")
        print(grouped_report(errors))
    print(
        f"\nFiles: {len(summary)} of {len(runs)} returned data, "
        f"{failed} failed, {len(skipped)} skipped"
        f"\nMetrics: {len(metrics)}"
    )

    if args.metric:
        return 1 if failed else 0
    if detail.empty:
        logger.error("No metric returned any data; nothing was written")
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
