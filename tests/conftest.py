from __future__ import annotations

from pathlib import Path

import pandas as pd
import pytest


def write_metric(
    directory: Path, name: str, query: str, metric_id: str | None = None
) -> None:
    (directory / f"{name}.sql").write_text(
        f"""---
metric_id: {metric_id or name}
title: Data - {name}
domain: Data
type: control
description: A test metric.
slo: [0.5, 0.9]
weight: 1.0
tags: [test]
controls: [XX-001]
---
{query}
""",
        encoding="utf-8",
    )


@pytest.fixture
def data_path(tmp_path: Path) -> Path:
    path = tmp_path / "source"
    path.mkdir()
    pd.DataFrame(
        {
            "hostname": ["web-1", "web-2", "db-1", "db-2"],
            "encrypted": [True, True, False, True],
        }
    ).to_parquet(path / "acme_hosts.parquet")
    pd.DataFrame({"login": ["alice", "bob"], "mfa": [True, False]}).to_parquet(
        path / "acme_users.parquet"
    )
    return path


@pytest.fixture
def metrics_path(tmp_path: Path) -> Path:
    path = tmp_path / "metrics"
    path.mkdir()
    write_metric(
        path,
        "dp_encryption_acme",
        """SELECT hostname AS resource_id,
       CASE WHEN encrypted THEN 1 ELSE 0 END AS compliance,
       'encrypted: ' || encrypted AS detail, hostname AS extra
FROM src_acme_hosts""",
        "dp_encryption",
    )
    write_metric(
        path,
        "im_mfa_acme",
        """SELECT u.login AS resource_id, CASE WHEN u.mfa THEN 1 ELSE 0 END AS compliance,
       '' AS detail
FROM src_acme_users AS u""",
        "im_mfa",
    )
    write_metric(path, "im_mfa_other", "SELECT * FROM src_other_users", "im_mfa")
    write_metric(path, "ns_waf", "")
    return path
