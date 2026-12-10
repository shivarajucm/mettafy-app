"""Approved instrument wording, kept outside the code.

Third-party questionnaires are only valid with their exact wording and
validated translations, and some rights holders do not allow that text to be
redistributed in source code. The approved text lives in the database
(`assessment_wording`, one row per instrument, language and instrument
version), managed with `python -m app.modules.assessment.wording_admin`.
A row counts toward release only once a named person has checked it against
the rights holder's official form (`verified_by`).

Files in `settings.licensed_text_dir` are still read, for wording that has
not been imported yet (a database row for the same check and language wins):

    <licensed_text_dir>/<instrument_id>/<language>.json

The import format and the file format are the same:

    {
      "instrument_version": "2026.1",        # must match the registry
      "source": "Official Hindi translation, <publisher>, <date>",
      "attribution": "Credit line the rights holder asks for",
      "stem": "Over the last 2 weeks, how often have you been bothered by…",
      "items": ["…", "…"],                    # one per registry item, in order
      "scale": ["…", "…"],                    # optional: labels of the shared scale
      "item_options": {"3": ["…", "…"]}       # optional: labels of item-specific options
    }

Only structure is taken from the registry; values and scoring never come
from these files. A file that does not match the registry (version, item or
option counts) is refused and logged, so a check is never shown with
misaligned text. Only use a translation that the rights holder lists as
validated: never a machine or in-house translation of a licensed instrument."""

import json
import logging
import time
from dataclasses import dataclass
from pathlib import Path

from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.config import settings
from app.core.i18n import LANGUAGES

from . import registry
from .registry import Instrument

log = logging.getLogger(__name__)


class WordingError(ValueError):
    """A wording file that does not match the registry."""


@dataclass(frozen=True)
class Wording:
    instrument_id: str
    language: str
    instrument_version: str
    source: str
    attribution: str
    stem: str | None
    items: tuple[str, ...]
    scale: tuple[str, ...] | None
    item_options: dict[int, tuple[str, ...]]
    # Checked against the official form by a named person. Files placed in
    # the licensed folder by hand count as checked.
    verified: bool = True
    origin: str = "file"  # file | db


def _strings(v, what: str) -> tuple[str, ...]:
    if not isinstance(v, list) or not all(isinstance(x, str) and x.strip() for x in v):
        raise WordingError(f"{what} must be a list of non-empty strings")
    return tuple(v)


def parse(ins: Instrument, language: str, data: dict, *, verified: bool = True, origin: str = "file") -> Wording:
    """Checks a wording file against the registry entry."""
    if language not in LANGUAGES:
        raise WordingError(f"'{language}' is not a language the app offers")
    if not isinstance(data, dict):
        raise WordingError("the file must hold a JSON object")
    if data.get("instrument_version") != ins.version:
        raise WordingError(f"instrument_version must be {ins.version!r} (registry), "
                           f"found {data.get('instrument_version')!r}")
    source = data.get("source")
    if not isinstance(source, str) or not source.strip():
        raise WordingError("source is required (where this approved text comes from)")
    attribution = data.get("attribution", "")
    if not isinstance(attribution, str):
        raise WordingError("attribution must be a string")
    stem = data.get("stem")
    if stem is not None and (not isinstance(stem, str) or not stem.strip()):
        raise WordingError("stem must be a non-empty string when given")
    items = _strings(data.get("items"), "items")
    if len(items) != len(ins.items):
        raise WordingError(f"items: expected {len(ins.items)}, found {len(items)}")
    scale = None
    if data.get("scale") is not None:
        scale = _strings(data["scale"], "scale")
        if len(scale) != len(ins.scale):
            raise WordingError(f"scale: expected {len(ins.scale)} labels, found {len(scale)}")
    item_options: dict[int, tuple[str, ...]] = {}
    raw_opts = data.get("item_options") or {}
    if not isinstance(raw_opts, dict):
        raise WordingError("item_options must be an object keyed by item index")
    for k, v in raw_opts.items():
        try:
            n = int(k)
        except ValueError:
            raise WordingError(f"item_options key {k!r} is not an item index") from None
        if not 0 <= n < len(ins.items) or ins.items[n].options is None:
            raise WordingError(f"item_options[{n}]: that item has no options of its own")
        labels = _strings(v, f"item_options[{n}]")
        if len(labels) != len(ins.items[n].options):
            raise WordingError(f"item_options[{n}]: expected {len(ins.items[n].options)} labels, "
                               f"found {len(labels)}")
        item_options[n] = labels
    return Wording(instrument_id=ins.id, language=language, instrument_version=ins.version,
                   source=source.strip(), attribution=attribution.strip(), stem=stem, items=items,
                   scale=scale, item_options=item_options, verified=verified, origin=origin)


def row_data(row) -> dict:
    """An `AssessmentWording` row in the import/file format."""
    return {"instrument_version": row.instrument_version, "source": row.source,
            "attribution": row.attribution or "", "stem": row.stem, "items": row.items,
            "scale": row.scale, "item_options": row.item_options or {}}


class WordingStore:
    """All approved wording: database rows (for the registry's current
    instrument versions) plus files in one directory, checked on load."""

    def __init__(self, root: str | Path | None, rows=()):
        self.root = Path(root) if root else None
        self.rows = list(rows)
        self._by: dict[tuple[str, str], Wording] = {}
        self.errors: list[str] = []
        self.reload()

    def reload(self) -> None:
        self._by, self.errors = {}, []
        for row in self.rows:
            ins = registry.BY_ID.get(row.instrument_id)
            if ins is None:
                self.errors.append(f"db {row.instrument_id}/{row.language}: unknown instrument")
                continue
            if row.instrument_version != ins.version:
                continue  # wording of an earlier version, kept for the record
            try:
                w = parse(ins, row.language, row_data(row), verified=row.verified_by is not None, origin="db")
            except WordingError as e:
                self.errors.append(f"db {row.instrument_id}/{row.language}: {e}")
                continue
            self._by[(ins.id, w.language)] = w
        if self.root is None or not self.root.is_dir():
            self._log_errors()
            return
        for path in sorted(self.root.glob("*/*.json")):
            ins = registry.BY_ID.get(path.parent.name)
            if ins is None:
                self.errors.append(f"{path}: unknown instrument '{path.parent.name}'")
                continue
            try:
                w = parse(ins, path.stem, json.loads(path.read_text(encoding="utf-8")))
            except (WordingError, json.JSONDecodeError, UnicodeDecodeError) as e:
                self.errors.append(f"{path}: {e}")
                continue
            self._by.setdefault((ins.id, w.language), w)  # a database row wins
        self._log_errors()

    def _log_errors(self) -> None:
        for e in self.errors:
            log.error("assessment wording refused: %s", e)

    def get(self, instrument_id: str, language: str) -> Wording | None:
        return self._by.get((instrument_id, language))

    def languages(self, instrument_id: str) -> dict[str, str]:
        """language → attribution for every approved wording of a check."""
        return {lang: w.attribution for (iid, lang), w in self._by.items() if iid == instrument_id}

    def best(self, ins: Instrument, language: str) -> Wording | None:
        """The person's language when an approved translation exists, else
        the approved English original."""
        return self.get(ins.id, language) or self.get(ins.id, "en")


    def verified(self, instrument_id: str, language: str) -> bool:
        w = self.get(instrument_id, language)
        return w is not None and w.verified


_store: WordingStore | None = None
_loaded_at = 0.0
_pinned = False  # tests set a store of their own
REFRESH_SECONDS = 60


def store() -> WordingStore:
    global _store
    if _store is None:
        _store = WordingStore(settings.licensed_text_dir)
    return _store


def set_store(s: WordingStore | None) -> None:
    """Tests: use another store (None → back to the database and files)."""
    global _store, _pinned, _loaded_at
    _store, _pinned, _loaded_at = s, s is not None, 0.0


async def load(db: AsyncSession) -> WordingStore:
    """Reads every wording row and rebuilds the store."""
    from .models import AssessmentWording

    global _store, _loaded_at
    rows = (await db.execute(select(AssessmentWording))).scalars().all()
    _store, _loaded_at = WordingStore(settings.licensed_text_dir, rows), time.monotonic()
    return _store


async def refresh(db: AsyncSession) -> None:
    """Request dependency: picks up wording changed by the admin command
    within a minute, without a restart."""
    if not _pinned and time.monotonic() - _loaded_at > REFRESH_SECONDS:
        await load(db)


def release_blockers(ins: Instrument) -> list[str]:
    s = store()
    out = registry.release_blockers(ins, s.languages(ins.id))
    if ins.licensed and s.get(ins.id, "en") is not None and not s.verified(ins.id, "en"):
        out.append("wording_not_verified")
    return out


def gate_enabled() -> bool:
    """Production refuses checks that are not cleared for release."""
    g = settings.assessment_release_gate
    return (settings.env == "production") if g is None else g


def offered(ins: Instrument) -> bool:
    return not gate_enabled() or not release_blockers(ins)
