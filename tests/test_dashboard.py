from __future__ import annotations

import datetime
from pathlib import Path

import pandas as pd
import pytest
from flask.testing import FlaskClient

from web import create_app
from web.charts import trend
from web.config import Config
from web.scorecard import Filters, build, to_metrics


def row(name: str, domain: str, tags: list[str], passed: int, **extra) -> dict:
    return {
        "datestamp": datetime.date(2026, 1, 2),
        "filename": f"{name}.sql",
        "metric_id": name,
        "title": f"Title of {name}",
        "domain": domain,
        "type": "risk",
        "tags": tags,
        "slo": 0.9,
        "slo_min": 0.5,
        "weight": 1.0,
        "totalok": passed,
        "total": 10,
        **extra,
    }


ROWS = [
    row("mfa", "Identity", ["okta", "mfa"], 10),
    row("spf", "Email", ["cloudflare"], 7),
    row("waf", "Network", ["cloudflare"], 1, weight=3.0),
    # an earlier day, which the scorecard must not show
    row("old", "Email", [], 1, datestamp=datetime.date(2026, 1, 1)),
]


@pytest.fixture
def results(tmp_path: Path) -> Path:
    pd.DataFrame(ROWS).to_parquet(tmp_path / "summary.parquet")
    detail = [
        {
            **ROWS[0],
            "description": "Why MFA matters",
            "how": "",
            "resource_id": who,
            "compliance": passed,
            "detail": "checked",
        }
        for who, passed in (("alice", 1.0), ("bob", 0.0))
    ]
    pd.DataFrame(detail).to_parquet(tmp_path / "detail.parquet")
    return tmp_path


def client_for(folder: Path) -> FlaskClient:
    config = Config(folder, 50, "test", "127.0.0.1", 5000, False)
    return create_app(config).test_client()


def scorecard(filters: Filters):
    return build(to_metrics(pd.DataFrame(ROWS[:3])), filters)


def test_metrics_are_grouped_by_domain_with_weighted_scores() -> None:
    card = scorecard(Filters())
    assert [d.name for d in card.domains] == ["Email", "Identity", "Network"]
    assert card.overall.value == pytest.approx((1.0 + 0.7 + 0.1 * 3) / 5)
    assert card.status_counts == {"good": 1, "warning": 1, "bad": 1}


@pytest.mark.parametrize(
    "filters, shown",
    [
        (Filters(domain="Email"), {"spf"}),
        (Filters(tags=("mfa",)), {"mfa"}),
        (Filters(tags=("mfa", "cloudflare")), {"mfa", "spf", "waf"}),
        (Filters(domain="Network", tags=("okta",)), set()),
        (Filters(status="bad"), {"waf"}),
    ],
)
def test_filters(filters: Filters, shown: set[str]) -> None:
    card = scorecard(filters)
    assert {m.metric_id for d in card.domains for m in d.metrics} == shown


def test_pages_show_the_latest_run(results: Path) -> None:
    client = client_for(results)
    overview = client.get("/").get_data(as_text=True)
    assert "Identity" in overview and "Title of mfa" not in overview
    page = client.get("/metrics?tag=cloudflare&tag=okta").get_data(as_text=True)
    assert "Title of mfa" in page and "Title of spf" in page
    assert "Title of old" not in page

    detail = client.get("/metric/mfa?compliance=fail").get_data(as_text=True)
    assert "Why MFA matters" in detail and "bob" in detail and "alice" not in detail
    assert client.get("/metric/nope").status_code == 302


def test_missing_and_outdated_results_say_so(tmp_path: Path) -> None:
    assert client_for(tmp_path).get("/").status_code == 503
    old = pd.DataFrame(ROWS).drop(columns=["tags"])
    old.to_parquet(tmp_path / "summary.parquet")
    response = client_for(tmp_path).get("/")
    assert response.status_code == 503 and b"out of date" in response.data


def test_trend_has_one_point_a_day_for_the_chosen_metrics() -> None:
    later = row("mfa", "Identity", ["okta"], 5, datestamp=datetime.date(2026, 1, 5))
    points = trend(pd.DataFrame([*ROWS, later]), {"mfa", "old"})
    assert [p.day for p in points] == ["2026-01-01", "2026-01-02", "2026-01-05"]
    assert [round(p.score.value, 2) for p in points] == [0.1, 1.0, 0.5]
    # placed by date: the second day is a quarter of the way along
    assert points[1].x == pytest.approx(points[0].x + (points[2].x - points[0].x) / 4)


def test_no_style_attributes_as_the_content_policy_blocks_them(results: Path) -> None:
    client = client_for(results)
    for url in ("/", "/domain/email", "/metric/mfa"):
        assert " style=" not in client.get(url).get_data(as_text=True)


def test_files_of_a_metric_are_added_up(tmp_path: Path) -> None:
    files = [
        row("enc", "Data", ["kandji"], 9, title="Encrypted"),
        row(
            "enc",
            "Data",
            ["okta"],
            2,
            filename="enc_okta.sql",
            title="Encrypted",
            total=30,
        ),
    ]
    [metric] = to_metrics(pd.DataFrame(files))
    assert (metric.title, metric.passed, metric.total) == ("Encrypted", 11, 40)
    assert metric.tags == ("kandji", "okta")

    pd.DataFrame(files).to_parquet(tmp_path / "summary.parquet")
    pd.DataFrame(
        [
            {
                **f,
                "description": "",
                "how": "",
                "resource_id": who,
                "compliance": 1.0,
                "detail": "",
            }
            for f, who in zip(files, ("mac", "laptop"))
        ]
    ).to_parquet(tmp_path / "detail.parquet")
    page = client_for(tmp_path).get("/metric/enc").get_data(as_text=True)
    assert "11 of 40" in page and "9 of 10" in page and "2 of 30" in page
    assert "mac" in page and "laptop" in page
    assert "enc.sql" in page and "enc_okta.sql" in page


def test_domain_pages_have_their_own_path(results: Path) -> None:
    client = client_for(results)
    assert 'href="/domain/identity"' in client.get("/").get_data(as_text=True)
    page = client.get("/domain/identity?tag=mfa").get_data(as_text=True)
    assert "Title of mfa" in page and "Title of spf" not in page
    assert 'action="/domain/identity"' in page and "domain=" not in page
    assert client.get("/domain/nope").status_code == 302


def test_domain_page_counts_statuses_and_filters_by_one(results: Path) -> None:
    client = client_for(results)
    assert 'href="/domain/email?status=warning"' in client.get(
        "/domain/email"
    ).get_data(as_text=True)
    # the card for the chosen status links back to the whole domain
    page = client.get("/domain/email?status=warning").get_data(as_text=True)
    assert "Title of spf" in page and 'href="/domain/email"' in page
    assert "Title of spf" not in client.get("/domain/email?status=bad").get_data(
        as_text=True
    )
