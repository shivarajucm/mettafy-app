"""Images served from MEDIA_DIR at /media (session covers, banners).

Convention: media/covers/<slug>.webp (or .jpg / .jpeg / .png). Add or replace a
file and it shows up on the next request; the `?v=` stamp (file time) makes
browsers fetch a replaced image instead of their cached copy. Later, a full
URL in the database (Supabase Storage, a CDN) takes precedence.
"""

import re
from pathlib import Path

from app.core.config import settings

EXTENSIONS = (".webp", ".jpg", ".jpeg", ".png")
_SAFE = re.compile(r"^[a-z0-9][a-z0-9-]{0,80}$")


def root() -> Path:
    return Path(settings.media_dir)


def image_url(folder: str, name: str) -> str | None:
    """`/media/<folder>/<name>.<ext>?v=<mtime>` if such a file exists."""
    if not _SAFE.match(name):
        return None
    base = root() / folder
    for ext in EXTENSIONS:
        f = base / f"{name}{ext}"
        try:
            st = f.stat()
        except OSError:
            continue
        if st.st_size > 0:
            return f"/media/{folder}/{name}{ext}?v={int(st.st_mtime)}"
    return None


def cover_for(slug: str, override: str | None = None) -> str | None:
    return override or image_url("covers", slug)


BANNERS = ("hero-explore", "hero-breathing", "hero-sleep")


def banners() -> dict[str, str | None]:
    return {b: image_url("banners", b) for b in BANNERS}
