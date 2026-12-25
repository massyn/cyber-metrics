from __future__ import annotations

from pathlib import Path

import pytest

from definitions import DefinitionError, load_definitions, parse_definition
from runner import QueryError, resolve_sources, run_metric, run_query

REPO = Path(__file__).resolve().parent.parent

FRONT = """---
metric_id: x
title: X
domain: Data
type: control
description: d
slo: [0.8, 0.95]
weight: 1
---
"""


def test_front_matter_and_query_are_split() -> None:
    definition = parse_definition(FRONT + "SELECT '---' AS detail\n", "x_acme")
    assert (definition.name, definition.metric_id) == ("x_acme", "x")
    assert (definition.slo_min, definition.slo) == (0.8, 0.95)
    assert definition.query == "SELECT '---' AS detail"


@pytest.mark.parametrize(
    ("text", "message"),
    [
        ("SELECT 1", "front matter"),
        (FRONT.replace("domain: Data\n", ""), "domain"),
        (FRONT.replace("[0.8, 0.95]", "0.9"), "slo"),
    ],
)
def test_bad_definitions_are_rejected(text: str, message: str) -> None:
    with pytest.raises(DefinitionError, match=message):
        parse_definition(text, "x")


def test_only_tables_after_from_or_join_are_replaced(data_path: Path) -> None:
    sql = resolve_sources(
        "SELECT 'src_acme_users' AS src_name from src_acme_hosts AS h "
        "JOIN\n  src_acme_users u ON true",
        data_path,
    )
    assert "'src_acme_users' AS src_name" in sql
    assert f"from read_parquet('{data_path.as_posix()}/acme_hosts.parquet')" in sql
    assert f"JOIN\n  read_parquet('{data_path.as_posix()}/acme_users.parquet')" in sql


def test_missing_table_is_reported(data_path: Path) -> None:
    with pytest.raises(QueryError, match="Source table not found: acme_nope"):
        run_query("SELECT * FROM src_acme_nope", data_path)


def test_run_query_requires_the_standard_columns(data_path: Path) -> None:
    with pytest.raises(QueryError, match="compliance, detail"):
        run_query("SELECT hostname AS resource_id FROM src_acme_hosts", data_path)


def test_run_metric_drops_extra_columns_and_records_skips(
    metrics_path: Path, data_path: Path
) -> None:
    runs = {d.name: run_metric(d, data_path) for d in load_definitions(metrics_path)}
    columns = runs["dp_encryption_acme"].detail.columns.tolist()
    assert columns == ["resource_id", "compliance", "detail"]
    missing = runs["im_mfa_other"]
    assert "other_users" in missing.skipped and missing.errors == []
    assert runs["ns_waf"].detail.empty and runs["ns_waf"].errors == []


def test_shipped_library_loads_and_names_match_metric_ids() -> None:
    definitions = load_definitions(REPO / "metrics")
    assert len(definitions) == len(list((REPO / "metrics").glob("*.sql")))
    assert all(d.name.startswith(d.metric_id) for d in definitions)


@pytest.mark.parametrize("field", ["title", "description"])
def test_files_sharing_a_metric_id_agree(field: str) -> None:
    """What is shown for a metric comes from any one of its files, so they must agree."""
    values: dict[str, set[str]] = {}
    for definition in load_definitions(
        Path(__file__).resolve().parent.parent / "metrics"
    ):
        values.setdefault(definition.metric_id, set()).add(getattr(definition, field))
    assert {k: v for k, v in values.items() if len(v) > 1} == {}
