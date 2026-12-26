"""Load metric definitions from the metrics/*.sql files: YAML front matter, then one DuckDB query.

The file name identifies where a result came from. Variants of one metric for different vendors
share a metric_id.
"""

from __future__ import annotations

import logging
import re
from dataclasses import dataclass
from pathlib import Path
from typing import Any

import yaml

logger = logging.getLogger(__name__)

REQUIRED_FIELDS = (
    "metric_id",
    "title",
    "domain",
    "type",
    "description",
    "slo",
    "weight",
)
FRONT_MATTER = re.compile(r"\A---\n(.*?)^---\n(.*)\Z", re.DOTALL | re.MULTILINE)


class DefinitionError(ValueError):
    """A metric definition file is missing a field or is malformed."""


@dataclass(frozen=True)
class MetricDefinition:
    filename: str
    metric_id: str
    title: str
    domain: str
    type: str
    description: str
    how: str
    slo_min: float
    slo: float
    weight: float
    tags: tuple[str, ...]
    query: str  # empty when the metric is documented but can't be measured yet
    # (name, default) pairs the query reads with getvariable('name')
    params: tuple[tuple[str, int], ...] = ()
    # ids of the controls.massyn.net controls this metric measures
    controls: tuple[str, ...] = ()

    @property
    def name(self) -> str:
        """The file name without .sql, for matching with --metric."""
        return self.filename.removesuffix(".sql")


def _params(raw: Any, filename: str) -> tuple[tuple[str, int], ...]:
    if raw is None:
        return ()
    if not isinstance(raw, dict) or not all(
        str(name).isidentifier() and isinstance(value, int)
        for name, value in raw.items()
    ):
        raise DefinitionError(f"{filename}: params must be name: whole number")
    return tuple((str(name), value) for name, value in raw.items())


def parse_definition(text: str, filename: str) -> MetricDefinition:
    """Build a MetricDefinition from the text of a .sql file."""
    match = FRONT_MATTER.match(text)
    if not match:
        raise DefinitionError(f"{filename}: no front matter between --- lines")
    raw: dict[str, Any] = yaml.safe_load(match.group(1)) or {}
    missing = [name for name in REQUIRED_FIELDS if name not in raw]
    if missing:
        raise DefinitionError(f"{filename}: missing {', '.join(missing)}")
    slo = raw["slo"]
    if not isinstance(slo, list) or len(slo) != 2:
        raise DefinitionError(f"{filename}: slo must be [minimum, target]")

    return MetricDefinition(
        filename=filename,
        metric_id=str(raw["metric_id"]),
        title=str(raw["title"]),
        domain=str(raw["domain"]),
        type=str(raw["type"]),
        description=str(raw["description"]).strip(),
        how=str(raw.get("how") or "").strip(),
        slo_min=float(slo[0]),
        slo=float(slo[1]),
        weight=float(raw["weight"]),
        tags=tuple(str(tag) for tag in raw.get("tags") or []),
        query=match.group(2).strip(),
        params=_params(raw.get("params"), filename),
        controls=tuple(str(control) for control in raw.get("controls") or []),
    )


def load_definitions(directory: Path) -> list[MetricDefinition]:
    """Load every .sql file in a directory, skipping (and logging) those that are invalid."""
    definitions = []
    for path in sorted(directory.glob("*.sql")):
        try:
            text = path.read_text(encoding="utf-8")
            definitions.append(parse_definition(text, path.name))
        except (OSError, yaml.YAMLError, DefinitionError, TypeError, ValueError):
            logger.exception("Skipping invalid metric definition %s", path.name)
    logger.info("Loaded %d metric definitions from %s", len(definitions), directory)
    return definitions
