"""Write the pages of the published metric library into docs/docs/.

cd docs && python generate.py
"""

from __future__ import annotations

import logging
import sys
from pathlib import Path

from jinja2 import Environment, FileSystemLoader, select_autoescape

DOCS = Path(__file__).resolve().parent
sys.path.insert(0, str(DOCS.parent))

from library import load_library

logger = logging.getLogger("generate")


def main() -> None:
    logging.basicConfig(level=logging.INFO, format="%(levelname)s %(message)s")
    # escapes HTML and XML templates only: these are Markdown, which holds SQL as written
    environment = Environment(
        loader=FileSystemLoader(DOCS), autoescape=select_autoescape()
    )
    output = DOCS / "docs"
    output.mkdir(exist_ok=True)

    def write(template: str, name: str, data: object) -> None:
        page = environment.get_template(template).render(data=data)
        (output / name).write_text(page + "\n", encoding="utf-8", newline="\n")

    library = load_library(DOCS.parent)
    write("index.md", "index.md", library)
    write("library.md", "library.md", library)
    entries = [entry for domain in library.values() for entry in domain]
    for entry in entries:
        write("metric.md", f"{entry['metric_id']}.md", entry)
    logger.info("Wrote %d metric pages to %s", len(entries), output)


if __name__ == "__main__":
    main()
