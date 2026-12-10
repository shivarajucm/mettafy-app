"""Approved instrument wording, loaded from files kept outside the code.

Third-party questionnaires are only valid with their exact wording and
validated translations, and most rights holders do not allow that text to be
redistributed in source code. The approved text therefore lives in
`settings.licensed_text_dir`, one file per instrument and language:

    <licensed_text_dir>/<instrument_id>/<language>.json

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
from dataclasses import dataclass
from pathlib import Path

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


def _strings(v, what: str) -> tuple[str, ...]:
    if not isinstance(v, list) or not all(isinstance(x, str) and x.strip() for x in v):
        raise WordingError(f"{what} must be a list of non-empty strings")
    return tuple(v)


def parse(ins: Instrument, language: str, data: dict) -> Wording:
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
                   scale=scale, item_options=item_options)


class WordingStore:
    """All approved wording found in one directory, checked on load."""

    def __init__(self, root: str | Path | None):
        self.root = Path(root) if root else None
        self._by: dict[tuple[str, str], Wording] = {}
        self.errors: list[str] = []
        self.reload()

    def reload(self) -> None:
        self._by, self.errors = {}, []
        if self.root is None or not self.root.is_dir():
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
            self._by[(ins.id, w.language)] = w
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


_store: WordingStore | None = None


def store() -> WordingStore:
    global _store
    if _store is None:
        _store = WordingStore(settings.licensed_text_dir)
    return _store


def set_store(s: WordingStore | None) -> None:
    """Tests: use another directory (None → reload from settings)."""
    global _store
    _store = s


def release_blockers(ins: Instrument) -> list[str]:
    return registry.release_blockers(ins, store().languages(ins.id))


def gate_enabled() -> bool:
    """Production refuses checks that are not cleared for release."""
    g = settings.assessment_release_gate
    return (settings.env == "production") if g is None else g


def offered(ins: Instrument) -> bool:
    return not gate_enabled() or not release_blockers(ins)
