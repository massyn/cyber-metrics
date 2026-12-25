"""Score the latest results against their SLOs, filtered and grouped by domain."""

from __future__ import annotations

import re
from collections.abc import Iterable
from dataclasses import dataclass

import pandas as pd
from werkzeug.datastructures import MultiDict

from combine import by_metric
from rag import STATUSES, position, rate


class Rated:
    """Anything with a value and SLOs: a metric, or a weighted score of several."""

    value: float
    slo_min: float
    slo: float

    @property
    def status(self) -> str:
        return rate(self.value, self.slo_min, self.slo)

    @property
    def position(self) -> float:
        return position(self.value, self.slo_min, self.slo)


@dataclass(frozen=True)
class Score(Rated):
    value: float
    slo_min: float
    slo: float


@dataclass(frozen=True)
class Metric(Rated):
    metric_id: str
    filenames: tuple[str, ...]
    title: str
    domain: str
    type: str
    tags: tuple[str, ...]
    slo_min: float
    slo: float
    weight: float
    passed: float
    total: int

    @property
    def value(self) -> float:
        return self.passed / self.total if self.total else 0.0


def to_metrics(summary: pd.DataFrame) -> list[Metric]:
    """The metrics of one day's summary rows, their files added together."""
    return [
        Metric(
            metric_id=row.metric_id,
            filenames=row.filenames,
            title=row.title,
            domain=row.domain,
            type=row.type,
            tags=row.tags,
            slo_min=row.slo_min,
            slo=row.slo,
            weight=row.weight,
            passed=row.totalok,
            total=int(row.total),
        )
        for row in by_metric(summary).itertuples()
    ]


@dataclass(frozen=True)
class FileResult(Rated):
    """One .sql file's share of a metric."""

    filename: str
    how: str
    passed: float
    total: int
    slo_min: float
    slo: float

    @property
    def value(self) -> float:
        return self.passed / self.total if self.total else 0.0


def to_file_results(rows: pd.DataFrame, detail: pd.DataFrame) -> list[FileResult]:
    how = dict(zip(detail["filename"], detail["how"]))
    return [
        FileResult(
            filename=row.filename,
            how=how.get(row.filename) or "",
            passed=row.totalok,
            total=int(row.total),
            slo_min=row.slo_min,
            slo=row.slo,
        )
        for row in rows.sort_values("filename").itertuples()
    ]


def slug(name: str) -> str:
    """A domain's name as it appears in its URL: "User Security" is user-security."""
    return re.sub(r"[^a-z0-9]+", "-", name.lower()).strip("-")


@dataclass(frozen=True)
class Filters:
    domain: str = ""
    type: str = ""
    status: str = ""
    search: str = ""
    tags: tuple[str, ...] = ()  # a metric needs at least one of these

    @classmethod
    def from_args(cls, args: MultiDict) -> Filters:
        status = args.get("status", "")
        return cls(
            type=args.get("type", ""),
            status=status if status in STATUSES else "",
            search=args.get("search", "").strip(),
            tags=tuple(args.getlist("tag")),
        )

    def as_args(self, **overrides: object) -> dict[str, object]:
        """The active filters as URL arguments, with any overrides."""
        args = {
            "domain": self.domain,
            "type": self.type,
            "status": self.status,
            "search": self.search,
            "tag": list(self.tags),
            **overrides,
        }
        return {key: value for key, value in args.items() if value}

    def matches(self, metric: Metric) -> bool:
        """Every filter except status, so the status counts stay visible."""
        if self.domain and metric.domain != self.domain:
            return False
        if self.type and metric.type != self.type:
            return False
        if self.tags and not set(self.tags) & set(metric.tags):
            return False
        needle = self.search.lower()
        return (
            not needle
            or needle in metric.title.lower()
            or any(needle in name.lower() for name in metric.filenames)
        )


def weighted(metrics: Iterable[Metric]) -> Score | None:
    """Weighted score of the metrics, to be rated against their weighted SLOs."""
    counted = [m for m in metrics if m.weight > 0 and m.total]
    total = sum(m.weight for m in counted)
    if not total:
        return None
    return Score(
        value=sum(m.value * m.weight for m in counted) / total,
        slo_min=sum(m.slo_min * m.weight for m in counted) / total,
        slo=sum(m.slo * m.weight for m in counted) / total,
    )


@dataclass(frozen=True)
class Domain:
    name: str
    score: Score | None
    metrics: list[Metric]


@dataclass(frozen=True)
class Scorecard:
    domains: list[Domain]
    overall: Score | None
    status_counts: dict[str, int]
    all_types: list[str]
    all_tags: list[str]


def by_domain(metrics: list[Metric], names: Iterable[str]) -> list[Domain]:
    domains = []
    for name in names:
        members = sorted(
            (m for m in metrics if m.domain == name), key=lambda m: m.title
        )
        domains.append(Domain(name, weighted(members), members))
    return domains


def build(metrics: list[Metric], filters: Filters) -> Scorecard:
    matching = [m for m in metrics if filters.matches(m)]
    shown = [m for m in matching if not filters.status or m.status == filters.status]
    names = sorted({m.domain for m in metrics})
    return Scorecard(
        domains=[d for d in by_domain(shown, names) if d.metrics],
        overall=weighted(shown),
        status_counts={s: sum(m.status == s for m in matching) for s in STATUSES},
        all_types=sorted({m.type for m in metrics}),
        all_tags=sorted({tag for m in metrics for tag in m.tags}),
    )
