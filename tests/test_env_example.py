from __future__ import annotations

from generate_env_example import PREFILLED, render


def test_only_prefilled_settings_are_live_so_a_copy_switches_no_source_on() -> None:
    live = [line for line in render().splitlines() if line and line[0] != "#"]
    assert sorted(live) == sorted(
        f"{name}={value}" for name, value in PREFILLED.items()
    )


def test_lists_source_and_backend_variables() -> None:
    text = render()
    for name in ("CROWDSTRIKE_CLIENT_ID", "POSTURE_POSTGRES_DSN", "POSTURE_S3_BUCKET"):
        assert f"# {name}=" in text
