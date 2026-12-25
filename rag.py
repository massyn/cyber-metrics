"""Red, amber and green: rate a score against its SLOs and draw it as a text bar.

The bar is three equal blocks, one per colour. The score's colour picks the block and its place
between that colour's limits sets how far into the block the bar reaches (as ccm-flask does).
"""

from __future__ import annotations

GOOD, WARNING, BAD = "good", "warning", "bad"
STATUSES = (GOOD, WARNING, BAD)

BLOCK = 10  # characters per colour
ANSI = {BAD: "\033[31m", WARNING: "\033[33m", GOOD: "\033[32m"}
RESET = "\033[0m"


def rate(value: float, slo_min: float, slo: float) -> str:
    """Good at or above the SLO target, warning at or above the SLO minimum, else bad."""
    if value >= slo:
        return GOOD
    return WARNING if value >= slo_min else BAD


def position(value: float, slo_min: float, slo: float) -> float:
    """Where the score sits along the three blocks, from 0 to 1."""
    status = rate(value, slo_min, slo)
    low, high = {BAD: (0.0, slo_min), WARNING: (slo_min, slo), GOOD: (slo, 1.0)}[status]
    # a target of 100% leaves green no width, so meeting it fills the block
    fraction = (value - low) / (high - low) if high > low else 1.0
    return (STATUSES[::-1].index(status) + fraction) / len(STATUSES)


def filled_cells(value: float, slo_min: float, slo: float) -> int:
    """How many of the text bar's cells the score fills."""
    # rounded down, so a score never looks like it has reached the next colour
    return int(position(value, slo_min, slo) * len(STATUSES) * BLOCK + 1e-9)


def bar(
    value: float,
    slo_min: float,
    slo: float,
    *,
    colour: bool = False,
    unicode: bool = True,
) -> str:
    full, empty, edge = ("█", "·", "│") if unicode else ("#", ".", "|")
    filled = filled_cells(value, slo_min, slo)
    cells = full * filled + empty * (len(STATUSES) * BLOCK - filled)
    text = edge.join(cells[i : i + BLOCK] for i in range(0, len(cells), BLOCK))
    text = f"{edge}{text}{edge}"
    return f"{ANSI[rate(value, slo_min, slo)]}{text}{RESET}" if colour else text
