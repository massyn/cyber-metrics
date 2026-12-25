"""One metric's resource rows: filtered, sorted and paged."""

from __future__ import annotations

import math
from collections.abc import Mapping
from dataclasses import dataclass
from typing import Any

import pandas as pd

PASS, FAIL = "pass", "fail"
SORTABLE = ("resource_id", "filename", "compliance", "detail")


@dataclass(frozen=True)
class DetailFilters:
    compliance: str = ""  # "", PASS or FAIL
    search: str = ""
    sort: str = "compliance"
    descending: bool = False
    page: int = 1

    @classmethod
    def from_args(cls, args: Mapping[str, str]) -> DetailFilters:
        compliance = args.get("compliance", "")
        sort = args.get("sort", "compliance")
        page = args.get("page", "1")
        return cls(
            compliance=compliance if compliance in (PASS, FAIL) else "",
            search=args.get("search", "").strip(),
            sort=sort if sort in SORTABLE else "compliance",
            descending=args.get("order") == "desc",
            page=int(page) if page.isdecimal() and int(page) > 0 else 1,
        )

    def as_args(self, **overrides: Any) -> dict[str, Any]:
        args = {
            "compliance": self.compliance,
            "search": self.search,
            "sort": self.sort,
            "order": "desc" if self.descending else "asc",
            "page": self.page,
            **overrides,
        }
        return {key: value for key, value in args.items() if value not in ("", None)}


@dataclass(frozen=True)
class DetailPage:
    records: list[dict[str, Any]]
    matching: int
    page: int
    pages: int


def build_detail(
    detail: pd.DataFrame, filters: DetailFilters, page_size: int
) -> DetailPage:
    if filters.compliance == PASS:
        detail = detail[detail["compliance"] >= 1]
    elif filters.compliance == FAIL:
        detail = detail[detail["compliance"] < 1]
    if filters.search:
        needle = filters.search.lower()
        detail = detail[
            detail["resource_id"].str.lower().str.contains(needle, regex=False)
            | detail["detail"].str.lower().str.contains(needle, regex=False)
            | detail["filename"].str.lower().str.contains(needle, regex=False)
        ]
    detail = detail.sort_values(
        [filters.sort, "resource_id"],
        ascending=[not filters.descending, True],
        kind="stable",
    )
    pages = max(1, math.ceil(len(detail) / page_size))
    page = min(filters.page, pages)
    window = detail.iloc[(page - 1) * page_size : page * page_size]
    return DetailPage(window.to_dict("records"), len(detail), page, pages)
