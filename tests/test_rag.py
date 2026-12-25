from __future__ import annotations

import pytest

from rag import bar, filled_cells


@pytest.mark.parametrize(
    "value, slo_min, slo, cells",
    [
        (0.0, 0.9, 0.95, 0),
        (0.45, 0.9, 0.95, 5),
        (0.899, 0.9, 0.95, 9),  # just short of amber
        (0.90, 0.9, 0.95, 10),
        (0.925, 0.9, 0.95, 15),
        (0.95, 0.9, 0.95, 20),
        (1.0, 0.9, 0.95, 30),
        (1.0, 0.98, 1.0, 30),  # a 100% target
        (0.0, 0.0, 0.95, 10),  # no minimum, so the worst is the start of amber
    ],
)
def test_filled_cells(value: float, slo_min: float, slo: float, cells: int) -> None:
    assert filled_cells(value, slo_min, slo) == cells


def test_bar_has_three_blocks_and_optional_colour() -> None:
    assert bar(0.45, 0.9, 0.95, unicode=False) == "|#####.....|..........|..........|"
    assert bar(1.0, 0.9, 0.95, colour=True).startswith("\033[32m")
