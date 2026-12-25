"""The shipped urgency metrics, run for every scanner over the same made-up situation."""

from __future__ import annotations

import datetime
import json
import re
from pathlib import Path

import pandas as pd
import pytest

from definitions import load_definitions
from runner import run_query

DEFINITIONS = {
    d.name: d
    for d in load_definitions(Path(__file__).resolve().parent.parent / "metrics")
    if d.metric_id.startswith(("vm_posture_", "vm_performance_"))
}
SOURCES = ("crowdstrike", "tenable", "mde", "qualys", "wiz")
NOW = datetime.datetime.now(datetime.timezone.utc)

NETWORK = "CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H"
LOCAL = "CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H"
# cve: (vector, is_kev, days since publication)
CVES = {
    "CVE-VECTOR": (NETWORK, 0, 100),
    "CVE-KEV": (LOCAL, 1, 5),
    "CVE-NORMAL-NEW": (LOCAL, 0, 10),
    "CVE-NORMAL-OLD": (LOCAL, 0, 100),
}
# host: days since it last reported
HOSTS = {"urgent": 1, "clean": 1, "slow": 1, "kev": 1, "quiet": 60}
# (host, cve, days since detected, still open)
FINDINGS = [
    ("urgent", "CVE-VECTOR", 20, True),
    ("urgent", "CVE-NORMAL-NEW", 10, True),
    ("clean", "CVE-VECTOR", 200, False),
    ("slow", "CVE-NORMAL-OLD", 100, True),
    ("kev", "CVE-KEV", 5, True),
    ("quiet", "CVE-VECTOR", 90, True),
]


def ago(days: int) -> datetime.datetime:
    return NOW - datetime.timedelta(days=days)


def source_tables(source: str, names: dict[str, str]) -> dict[str, list[dict]]:
    """The situation above, in the shape posture collects it from each scanner."""
    if source == "crowdstrike":
        return {
            "crowdstrike_hosts": [
                {
                    "device_id": h,
                    "hostname": names[h],
                    "serial_number": h,
                    "last_seen": ago(d),
                }
                for h, d in HOSTS.items()
            ],
            "crowdstrike_vulnerabilities": [
                {
                    "agent_id": h,
                    "cve_id": c,
                    "status": "open" if is_open else "closed",
                    "created_at": ago(d),
                    "published_on": ago(CVES[c][2]),
                    "is_cisa_kev": bool(CVES[c][1]),
                    "severity": "HIGH",
                    "remediation_level": "O",
                }
                for h, c, d, is_open in FINDINGS
            ],
        }
    if source == "tenable":
        return {
            "tenableio_assets": [
                {
                    "asset_id": h,
                    "hostname": names[h],
                    "fqdn": names[h],
                    "ipv4": "",
                    "last_seen": ago(d),
                }
                for h, d in HOSTS.items()
            ],
            "tenableio_vulnerabilities": [
                {
                    "asset_uuid": h,
                    "cve": json.dumps([c]),
                    "state": "OPEN" if is_open else "FIXED",
                    "first_found": ago(d),
                    "publication_date": ago(CVES[c][2]),
                    "severity": "high",
                    "has_patch": True,
                }
                for h, c, d, is_open in FINDINGS
            ],
        }
    if source == "mde":
        return {
            "mde_machines": [
                {"machine_id": h, "device_name": names[h], "last_seen": ago(d)}
                for h, d in HOSTS.items()
            ],
            # MDE only holds what is still present
            "mde_machine_vulnerabilities": [
                {
                    "machine_id": h,
                    "cve_id": c,
                    "first_seen_timestamp": ago(d),
                    "vulnerability_severity_level": "High",
                    "security_update_available": True,
                }
                for h, c, d, is_open in FINDINGS
                if is_open
            ],
            "mde_vulnerabilities": [
                {"vulnerability_id": c, "published_on": ago(v[2])}
                for c, v in CVES.items()
            ],
        }
    if source == "qualys":
        return {
            "qualys_vm_hosts": [
                {
                    "host_id": h,
                    "dns_name": names[h],
                    "netbios_name": "",
                    "ip": "",
                    "last_vm_scan": ago(d),
                }
                for h, d in HOSTS.items()
            ],
            "qualys_vm_detections": [
                {
                    "host_id": h,
                    "qid": c,
                    "status": "Active" if is_open else "Fixed",
                    "detection_type": "Confirmed",
                    "is_ignored": False,
                    "is_disabled": False,
                    "first_found": ago(d),
                    "severity": 4,
                }
                for h, c, d, is_open in FINDINGS
            ],
            "qualys_vm_knowledgebase": [
                {
                    "qid": c,
                    "cve_list": json.dumps([{"ID": c, "URL": "x"}]),
                    "published": ago(v[2]),
                    "patchable": True,
                }
                for c, v in CVES.items()
            ],
        }
    return {
        "wiz_vulnerabilities": [
            {
                "asset_id": h,
                "asset_name": names[h],
                "asset_external_id": h,
                "name": c,
                "status": "OPEN" if is_open else "RESOLVED",
                "first_detected_at": ago(d),
                "last_detected_at": ago(HOSTS[h]),
                "has_cisa_kev_exploit": bool(CVES[c][1]),
                "vendor_severity": "HIGH",
                "fixed_version": "1.1",
            }
            for h, c, d, is_open in FINDINGS
        ]
    }


def write_tables(source: str, path: Path, names: dict[str, str] | None = None) -> None:
    tables = source_tables(source, names or {h: h for h in HOSTS})
    tables["cve_db_cve_summary"] = [
        {
            "cve_id": cve,
            "published": ago(days),
            "epss": 0.5,
            "vuln_status": "Analyzed",
            "is_kev": kev,
            "is_remote": int("AV:N" in vector),
            "requires_auth": int("PR:N" not in vector),
            "requires_user_interaction": 0,
            "cvss_vector": vector,
        }
        for cve, (vector, kev, days) in CVES.items()
    ]
    for table, rows in tables.items():
        pd.DataFrame(rows).to_parquet(path / f"{table}.parquet")


@pytest.fixture(params=SOURCES)
def scanner(request: pytest.FixtureRequest, tmp_path: Path) -> tuple[str, Path]:
    write_tables(request.param, tmp_path)
    return request.param, tmp_path


def run(scanner: tuple[str, Path], metric_id: str) -> dict[str, int]:
    source, data = scanner
    definition = DEFINITIONS[f"{metric_id}_{source}"]
    df = run_query(definition.query, data, definition.params)
    # "name (id)" or "name (id) | CVE": the id is dropped to keep the expectations readable
    return {
        re.sub(r" \([^)]*\)", "", r): int(c)
        for r, c in zip(df["resource_id"], df["compliance"])
    }


@pytest.mark.parametrize(
    "metric_id, failing",
    [
        ("vm_posture_urgent", {"urgent", "kev"}),
        ("vm_performance_urgent", {"urgent"}),
        ("vm_performance_normal", {"slow"}),
    ],
)
def test_systems(scanner, metric_id, failing):
    # the quiet system is left out, and the clean one passes
    assert run(scanner, metric_id) == {
        host: int(host not in failing) for host in HOSTS if host != "quiet"
    }


def test_systems_sharing_a_name_are_counted_apart(scanner):
    source, data = scanner
    write_tables(source, data, {h: "laptop" for h in HOSTS})
    definition = DEFINITIONS[f"vm_posture_urgent_{source}"]
    df = run_query(definition.query, data, definition.params)
    assert len(df) == 4 and df["resource_id"].nunique() == 4


def test_aged_findings(scanner):
    assert run(scanner, "vm_posture_aged_urgent") == {
        "urgent | CVE-VECTOR": 0,
        "kev | CVE-KEV": 1,
    }
    assert run(scanner, "vm_posture_aged_normal") == {
        "urgent | CVE-NORMAL-NEW": 1,
        "slow | CVE-NORMAL-OLD": 0,
    }


def test_limit_can_be_set_in_the_environment(scanner, monkeypatch):
    monkeypatch.setenv("VM_NORMAL_SLA_DAYS", "200")
    assert set(run(scanner, "vm_performance_normal").values()) == {1}


def test_every_scanner_uses_the_same_urgency_rule():
    rules = {
        d.query[d.query.index("-- Urgent:") : d.query.index("\nSELECT\n")]
        for d in DEFINITIONS.values()
    }
    assert len(DEFINITIONS) == 25 and len(rules) == 1


def test_every_variable_has_a_default():
    for definition in DEFINITIONS.values():
        used = set(re.findall(r"getvariable\('(\w+)'\)", definition.query))
        assert used == {name for name, _ in definition.params}, definition.filename
