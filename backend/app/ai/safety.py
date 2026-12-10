"""Deterministic first-pass safety screen (blueprint §10). Runs on every
free-text input *before* any AI model sees it, so crisis support never
depends on a model behaving well. It flags; it does not diagnose.

Tier 1 = immediate risk language → show crisis support first.
Tier 2 = distress worth a gentle check-in and a human option.
This is a conservative starter list for the prototype; the clinical
safety lead must review and extend it. Other languages: safety_lexicon.py
(every message is checked against every language)."""

import re
from dataclasses import dataclass

from app.core.i18n import t

from . import safety_lexicon as lex

_TIER1 = [
    r"\bkill (?:my ?self|me)\b",
    r"\bend (?:my|it all|my life)\b",
    r"\bsuicid",
    r"\bwant(?:ed)? to die\b",
    r"\bdon'?t want to (?:live|be alive|wake up)\b",
    r"\bno reason to live\b",
    r"\bbetter off (?:dead|without me)\b",
    r"\bself[- ]?harm",
    r"\b(?:cut|hurt|harm)(?:ting)? my ?self\b",
    r"\boverdose\b",
    r"\btake all (?:my|the) (?:pills|tablets)\b",
    r"\bplan to (?:die|end)\b",
    r"\bhurt (?:someone|somebody|him|her|them)\b",
    r"\bnot safe\b",
]
_TIER2 = [
    r"\bhopeless\b",
    r"\bcan'?t (?:go on|cope|take (?:it|this) anymore)\b",
    r"\bno way out\b",
    r"\bwhat'?s the point\b",
    r"\bpanic attack",
    r"\bbeing abused\b|\babusive\b",
    r"\bnobody cares\b",
]
_T1 = [re.compile(p, re.I) for p in _TIER1] + lex.compile_all(lex.TIER1)
_T2 = [re.compile(p, re.I) for p in _TIER2] + lex.compile_all(lex.TIER2)


@dataclass(frozen=True)
class SafetyResult:
    tier: int  # 0 none, 1 urgent, 2 concern

    @property
    def flagged(self) -> bool:
        return self.tier > 0


def screen(text: str) -> SafetyResult:
    t = lex.normalise(text)
    if any(p.search(t) for p in _T1):
        return SafetyResult(1)
    if any(p.search(t) for p in _T2):
        return SafetyResult(2)
    return SafetyResult(0)


# Shown by every client when tier 1 fires. Never behind a paywall. Numbers
# are India's; names and details follow the request's language.
_RESOURCES = [("emergency", "112"), ("telemanas", "14416")]


def crisis_resources(lang: str | None = None) -> list[dict]:
    return [{"name": t(f"crisis.{k}.name", lang), "number": n, "detail": t(f"crisis.{k}.detail", lang)}
            for k, n in _RESOURCES]
