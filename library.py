"""The metric library as the documentation presents it: one entry per metric_id, grouped by domain."""

from __future__ import annotations

import re
from pathlib import Path
from typing import Any

from definitions import load_definitions

VENDOR_SUFFIX = re.compile(r" \([^()]*\)$")


def load_library(root: Path) -> dict[str, list[dict[str, Any]]]:
    """{domain: [entry]}, where an entry holds its per-vendor variants."""
    grouped: dict[str, list] = {}
    for definition in load_definitions(root / "metrics"):
        grouped.setdefault(definition.metric_id, []).append(definition)

    library: dict[str, list[dict[str, Any]]] = {}
    for metric_id, variants in grouped.items():
        first = variants[0]
        library.setdefault(first.domain, []).append(
            {
                "metric_id": metric_id,
                "title": VENDOR_SUFFIX.sub("", first.title),
                "domain": first.domain,
                "type": first.type,
                "description": first.description,
                "slo_min": first.slo_min,
                "slo": first.slo,
                "weight": first.weight,
                "variants": variants,
                "measured": any(v.query for v in variants),
            }
        )
    return dict(sorted(library.items()))
