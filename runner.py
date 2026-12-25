"""Run a metric's query against posture's parquet files with DuckDB."""

from __future__ import annotations

import logging
import os
import re
from dataclasses import dataclass, field
from pathlib import Path

import duckdb
import pandas as pd

from definitions import MetricDefinition

logger = logging.getLogger(__name__)

REQUIRED_COLUMNS = ("resource_id", "compliance", "detail")
# only after FROM or JOIN, so strings and column names that start with src_ are left alone
SOURCE_TABLE = re.compile(r"\b(FROM|JOIN)(\s+)src_(\w+)\b", re.IGNORECASE)


class QueryError(RuntimeError):
    """A metric query could not be run, or returned the wrong shape."""


class SourceMissing(QueryError):
    """A parquet file the query reads isn't there, so the query was not run."""


@dataclass
class MetricRun:
    definition: MetricDefinition
    detail: pd.DataFrame
    errors: list[str] = field(default_factory=list)  # the query failed
    skipped: str = ""  # why the query was not run


def resolve_sources(query: str, data_path: Path) -> str:
    """Replace each src_<table> in a FROM or JOIN with a read of <data_path>/<table>.parquet."""
    missing: set[str] = set()

    def read(match: re.Match[str]) -> str:
        keyword, space, table = match.groups()
        path = data_path / f"{table}.parquet"
        if not path.is_file():
            missing.add(table)
        quoted = path.as_posix().replace("'", "''")
        return f"{keyword}{space}read_parquet('{quoted}')"

    sql = SOURCE_TABLE.sub(read, query)
    if missing:
        raise SourceMissing(f"Source table not found: {', '.join(sorted(missing))}")
    return sql


def resolve_params(params: tuple[tuple[str, int], ...]) -> dict[str, int]:
    """Each parameter's value: the environment variable of the same name in upper case, or its default."""
    values = {}
    for name, default in params:
        text = os.environ.get(name.upper(), "").strip()
        try:
            values[name] = int(text) if text else default
        except ValueError as exc:
            raise QueryError(
                f"{name.upper()} must be a whole number, not {text!r}"
            ) from exc
    return values


def run_query(
    query: str, data_path: Path, params: tuple[tuple[str, int], ...] = ()
) -> pd.DataFrame:
    sql = resolve_sources(query, data_path)
    values = resolve_params(params)
    logger.debug("Parameters: %s\n%s", values, sql)
    try:
        with duckdb.connect() as con:
            for name, value in values.items():
                con.execute(f"SET VARIABLE {name} = {value:d}")
            df = con.sql(sql).df()
    except duckdb.Error as exc:
        raise QueryError(str(exc)) from exc

    absent = [column for column in REQUIRED_COLUMNS if column not in df.columns]
    if absent:
        raise QueryError(
            f"Query did not return required column(s): {', '.join(absent)}"
        )
    return df


def run_metric(definition: MetricDefinition, data_path: Path) -> MetricRun:
    """Run a metric's query. A failure is recorded, not raised, so other metrics still run."""
    errors = []
    skipped = ""
    detail = pd.DataFrame(columns=list(REQUIRED_COLUMNS))
    if definition.query:
        try:
            df = run_query(definition.query, data_path, definition.params)
            detail = df[list(REQUIRED_COLUMNS)]
        except SourceMissing as exc:
            logger.info("Metric %s skipped: %s", definition.filename, exc)
            skipped = str(exc)
        except QueryError as exc:
            logger.error("Metric %s failed: %s", definition.filename, exc)
            logger.debug("Traceback for %s", definition.filename, exc_info=True)
            errors.append(str(exc))

    detail = detail.assign(
        compliance=pd.to_numeric(detail["compliance"], errors="coerce").astype(float)
    )
    invalid = int(detail["compliance"].isna().sum())
    if invalid:
        errors.append(
            f"{invalid} row(s) had a non-numeric compliance value and were dropped"
        )
        detail = detail.dropna(subset=["compliance"])
    for column in ("resource_id", "detail"):
        detail[column] = detail[column].astype("string").fillna("")

    return MetricRun(definition, detail.reset_index(drop=True), errors, skipped)
