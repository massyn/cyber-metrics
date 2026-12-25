"""Show the results of the last metrics.py run in a browser. It never runs a metric."""

from __future__ import annotations

import logging
from pathlib import Path

from dotenv import load_dotenv

# before web.config reads the environment
load_dotenv(Path(__file__).resolve().parent / ".env")

from web import create_app
from web.config import Config

app = create_app(Config.from_env())

if __name__ == "__main__":
    logging.basicConfig(
        level=logging.INFO, format="%(asctime)s %(levelname)s %(name)s: %(message)s"
    )
    app.run(host=app.config["HOST"], port=app.config["PORT"], debug=app.config["DEBUG"])
