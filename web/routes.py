"""Dashboard pages: the scorecard and one metric's detail."""

from __future__ import annotations

from dataclasses import replace

from flask import (
    Blueprint,
    current_app,
    flash,
    redirect,
    render_template,
    request,
    url_for,
)
from werkzeug.wrappers import Response

from web.charts import trend
from web.detail import DetailFilters, build_detail
from web.results import ResultsError, load_summary, metric_detail
from web.scorecard import Filters, build, slug, to_file_results, to_metrics

bp = Blueprint("dashboard", __name__)


@bp.errorhandler(ResultsError)
def no_results(error: ResultsError) -> tuple[str, int]:
    return render_template("no_results.html", message=str(error)), 503


def results_page(template: str, domain: str = "") -> str:
    """The metrics the URL's filters select, with their score and trend."""
    history, latest = load_summary(current_app.config["RESULTS_PATH"])
    filters = replace(Filters.from_args(request.args), domain=domain)
    card = build(to_metrics(latest), filters)
    shown = {m.metric_id for d in card.domains for m in d.metrics}
    return render_template(
        template,
        card=card,
        filters=filters,
        trend=trend(history, shown),
        datestamp=latest["datestamp"].max(),
    )


@bp.get("/")
def overview() -> str:
    return results_page("overview.html")


@bp.get("/domain/<name>")
def domain(name: str) -> str | Response:
    _, latest = load_summary(current_app.config["RESULTS_PATH"])
    found = next((d for d in latest["domain"].unique() if slug(d) == name), None)
    if found is None:
        flash(f"There are no results for the domain '{name}'.", "warning")
        return redirect(url_for(".overview"))
    return results_page("metrics.html", found)


@bp.get("/metrics")
def metrics() -> str:
    """The metrics with one status or tag, across every domain."""
    return results_page("metrics.html")


@bp.get("/metric/<metric_id>")
def metric(metric_id: str) -> str | Response:
    folder = current_app.config["RESULTS_PATH"]
    history, latest = load_summary(folder)
    rows = latest[latest["metric_id"] == metric_id]
    if rows.empty:
        flash(f"There are no results for '{metric_id}'.", "warning")
        return redirect(url_for(".overview"))
    found = to_metrics(rows)[0]
    detail = metric_detail(folder, found.filenames)
    filters = DetailFilters.from_args(request.args)
    return render_template(
        "metric.html",
        metric=found,
        files=to_file_results(rows, detail),
        trend=trend(history, {metric_id}),
        about=detail.iloc[0].to_dict() if len(detail) else {},
        page=build_detail(detail, filters, current_app.config["PAGE_SIZE"]),
        detail_filters=filters,
    )
