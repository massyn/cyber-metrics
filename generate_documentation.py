"""Write 00-docs/metrics.md, the single-page catalogue of the metric library.

python generate_documentation.py
"""

from __future__ import annotations

import logging
from pathlib import Path

from jinja2 import Environment, FileSystemLoader, select_autoescape

from library import load_library

REPO_ROOT = Path(__file__).resolve().parent


logger = logging.getLogger("generate_documentation")


def main() -> None:
    logging.basicConfig(level=logging.INFO, format="%(levelname)s %(message)s")
    # escapes HTML and XML templates only: these are Markdown, which holds SQL as written
    environment = Environment(
        loader=FileSystemLoader(REPO_ROOT / "99-templates"),
        autoescape=select_autoescape(),
    )
    page = environment.get_template("metrics.md").render(data=load_library(REPO_ROOT))
    target = REPO_ROOT / "00-docs" / "metrics.md"
    target.write_text(page + "\n", encoding="utf-8", newline="\n")
    logger.info("Wrote %s", target)


if __name__ == "__main__":
    main()
