#!/usr/bin/env python3
"""Adds a version to the addresses of the site's own pictures, styles and
scripts in its pages, so that a changed one shows at once: Cloudflare has
browsers keep these files for hours, but not the pages.

Usage: version_assets.py SITE
"""

import hashlib
import re
import sys
from functools import cache
from pathlib import Path

ADDRESS = re.compile(r'\b((?:src|href)=")(?!//)([^":?#]+\.\w+)(?=")')
# The theme's own files have a hash in their name.
HASHED = re.compile(r"\.[0-9a-f]{8}\.")


@cache
def version(file: Path) -> str:
    return hashlib.sha256(file.read_bytes()).hexdigest()[:8]


def versioned(address: str, page: Path, site: Path) -> str:
    folder = site if address.startswith("/") else page.parent
    file = (folder / address.lstrip("/")).resolve()
    if file.suffix == ".html" or HASHED.search(file.name) or not file.is_file():
        return address
    return f"{address}?v={version(file)}"


def main() -> None:
    site = Path(sys.argv[1]).resolve()
    for page in site.rglob("*.html"):
        text = page.read_bytes().decode()
        text = ADDRESS.sub(lambda m: m[1] + versioned(m[2], page, site), text)
        page.write_bytes(text.encode())
    files = version.cache_info().currsize
    if not files:
        sys.exit(f"No files to version in {site}")
    print(f"Versioned the addresses of {files} files")


if __name__ == "__main__":
    main()
