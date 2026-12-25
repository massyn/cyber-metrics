"""Geometry for the SVG gauge and trend line. Drawn on the server, so the pages need no chart library."""

from __future__ import annotations

import math
from collections.abc import Collection
from dataclasses import dataclass

import pandas as pd

from web.scorecard import Score, to_metrics, weighted

# the gauge is a half circle
GAUGE_X, GAUGE_Y, GAUGE_RADIUS = 60, 56, 44
# the trend's drawing area, inside its viewBox of 900 by 180
LEFT, RIGHT, TOP, BOTTOM = 12, 888, 10, 150


def gauge_point(position: float) -> tuple[float, float]:
    """The point on the gauge for a position from 0 (left) to 1 (right)."""
    angle = math.pi * (1 - position)
    return (
        round(GAUGE_X + GAUGE_RADIUS * math.cos(angle), 2),
        round(GAUGE_Y - GAUGE_RADIUS * math.sin(angle), 2),
    )


def gauge_arc(start: float, end: float) -> str:
    (x1, y1), (x2, y2) = gauge_point(start), gauge_point(end)
    return f"M{x1},{y1} A{GAUGE_RADIUS},{GAUGE_RADIUS} 0 0 1 {x2},{y2}"


@dataclass(frozen=True)
class Point:
    x: float
    y: float
    day: str
    score: Score


def trend(history: pd.DataFrame, metric_ids: Collection[str]) -> list[Point]:
    """The weighted score of these metrics on each day, placed by date and red/amber/green position."""
    rows = history[history["metric_id"].isin(metric_ids)].dropna(
        subset=["slo", "slo_min", "weight", "total"]
    )
    scores = [
        (day, score)
        for day, group in rows.groupby("datestamp")
        if (score := weighted(to_metrics(group)))
    ]
    if not scores:
        return []
    first, last = scores[0][0], scores[-1][0]
    span = (last - first).days
    points = []
    for day, score in scores:
        # a lone day sits in the middle; otherwise a gap in the runs shows as a gap
        across = (day - first).days / span if span else 0.5
        points.append(
            Point(
                x=round(LEFT + across * (RIGHT - LEFT), 2),
                y=round(BOTTOM - score.position * (BOTTOM - TOP), 2),
                day=str(day),
                score=score,
            )
        )
    return points
