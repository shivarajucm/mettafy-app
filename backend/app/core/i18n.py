"""Languages and server-side text (the app's own strings live in the Flutter
app; this is only text the API writes: companion fixed replies, labels…).

The person's language is `users.profile["language"]`, else the request's
`Accept-Language` (set for every request by the app), else English.
Translations: app/locales/<code>.json, keyed like en.json; a missing key
falls back to English, so a new string never breaks a reply."""

import json
from contextvars import ContextVar
from functools import cache
from pathlib import Path

from starlette.types import ASGIApp, Receive, Scope, Send

# Same list and order as the app (lib/core/i18n/app_language.dart).
LANGUAGES: dict[str, str] = {
    "en": "English", "hi": "Hindi", "bn": "Bengali", "mr": "Marathi", "te": "Telugu",
    "ta": "Tamil", "gu": "Gujarati", "ur": "Urdu", "kn": "Kannada", "or": "Odia",
    "ml": "Malayalam", "zh": "Simplified Chinese", "es": "Spanish", "ar": "Arabic",
    "fr": "French", "pt": "Portuguese", "ru": "Russian", "sw": "Swahili",
}
DEFAULT = "en"
_LOCALES = Path(__file__).resolve().parent.parent / "locales"

_request_language: ContextVar[str] = ContextVar("request_language", default=DEFAULT)


def normalise(code: object) -> str | None:
    """'hi-IN' → 'hi'; None if not a language we offer."""
    if not isinstance(code, str) or not code.strip():
        return None
    c = code.strip().replace("_", "-").split("-")[0].lower()
    return c if c in LANGUAGES else None


def from_accept_language(header: str | None) -> str:
    """First offered language in an Accept-Language header (q-values in order)."""
    if not header:
        return DEFAULT
    parts = []
    for i, item in enumerate(header.split(",")):
        tag, _, q = item.strip().partition(";q=")
        try:
            weight = float(q) if q else 1.0
        except ValueError:
            weight = 0.0
        parts.append((-weight, i, tag))
    for _, _, tag in sorted(parts):
        if (c := normalise(tag)):
            return c
    return DEFAULT


def language_for(user=None) -> str:
    """The language to write in for this person and request."""
    profile = getattr(user, "profile", None) or {}
    return normalise(profile.get("language")) or _request_language.get()


@cache
def _table(code: str) -> dict[str, str]:
    path = _LOCALES / f"{code}.json"
    if not path.exists():
        return {}
    return json.loads(path.read_text(encoding="utf-8"))


def t(key: str, lang: str | None = None, **values) -> str:
    """Server text in `lang` (default: this request's language)."""
    lang = lang or _request_language.get()
    text = _table(lang).get(key) or _table(DEFAULT).get(key)
    if text is None:
        raise KeyError(f"no server string '{key}'")
    return text.format(**values) if values else text


class LanguageMiddleware:
    """Records the request's Accept-Language for `t()` and `language_for()`."""

    def __init__(self, app: ASGIApp) -> None:
        self.app = app

    async def __call__(self, scope: Scope, receive: Receive, send: Send) -> None:
        if scope["type"] != "http":
            return await self.app(scope, receive, send)
        header = next((v.decode("latin-1") for k, v in scope.get("headers", [])
                       if k == b"accept-language"), None)
        token = _request_language.set(from_accept_language(header))
        try:
            await self.app(scope, receive, send)
        finally:
            _request_language.reset(token)
