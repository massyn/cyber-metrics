"""Dashboard settings, read from the environment (or the repository's .env)."""

from __future__ import annotations

import os
import secrets
from dataclasses import dataclass
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent


@dataclass(frozen=True)
class Config:
    RESULTS_PATH: Path
    PAGE_SIZE: int
    SECRET_KEY: str
    HOST: str
    PORT: int
    DEBUG: bool

    @classmethod
    def from_env(cls) -> Config:
        # the folder metrics.py writes to; a relative path is from the repository root
        results = Path(os.environ.get("METRICS_OUTPUT") or "data")
        return cls(
            RESULTS_PATH=REPO_ROOT / results,
            PAGE_SIZE=int(os.environ.get("DASHBOARD_PAGE_SIZE", "50")),
            # only signs flash messages, so a per-process random key is fine for one worker
            SECRET_KEY=os.environ.get("DASHBOARD_SECRET_KEY") or secrets.token_hex(32),
            HOST=os.environ.get("DASHBOARD_HOST", "127.0.0.1"),
            PORT=int(os.environ.get("DASHBOARD_PORT", "5000")),
            DEBUG=os.environ.get("FLASK_DEBUG", "false").lower()
            in ("1", "true", "yes", "on"),
        )
