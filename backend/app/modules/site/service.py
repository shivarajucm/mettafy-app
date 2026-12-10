"""'Ask Mettafy' on the public website: answers visitors' questions about
Mettafy from knowledge.json, the same facts the site's FAQ is built from.

Order of work (docs/BACKEND.md: deterministic first, AI optional):
1. Safety screen. Risk language gets crisis support and nothing else.
2. Retrieval. Keyword scoring plus semantic similarity (embeddings from the
   local model, about a second on CPU) picks the matching facts; no match
   means "I can only answer questions about Mettafy", so the endpoint is not
   a free general-purpose chatbot. Without embeddings, keywords alone.
3. Optionally (SITE_ASK_GENERATE) the chat model phrases an answer from those
   facts only. A reply that brings in a number the facts don't contain, runs
   long, or doesn't arrive in time is dropped for the best fact's own wording.

Nothing a visitor types is stored or logged."""

import asyncio
import json
import math
import re
import time
from collections import OrderedDict, deque
from dataclasses import dataclass, field
from functools import lru_cache
from pathlib import Path

from app.ai import llm
from app.ai.safety import crisis_resources, screen
from app.core.config import settings

KNOWLEDGE = Path(__file__).with_name("knowledge.json")
EMBED_TIMEOUT_SECONDS = 6
MIN_SCORE = 2.0
# Semantic similarity counts above this floor (calibrated on nomic-embed-text:
# on-topic questions score about 0.60-0.76, off-topic ones 0.45-0.57).
SEM_FLOOR = 0.55
SEM_WEIGHT = 15.0
MAX_WORDS = 120

_STOP = set(
    "a an and are as at be but by can do does for from how i if in is it its me my of on or "
    "so that the their there this to was what when where which who why will with you your "
    "mettafy's about any much get have has would could should tell please there's i'm im".split()
)
_WORD = re.compile(r"[a-z0-9₹][a-z0-9₹\-]*")
_NUM = re.compile(r"\d[\d,]*")


@dataclass(frozen=True)
class Entry:
    id: str
    q: str
    a: str
    keywords: tuple[str, ...]
    faq: bool
    q_words: frozenset[str] = field(default=frozenset())
    a_words: frozenset[str] = field(default=frozenset())


# "how much" is all stopwords, yet it is the clearest price signal there is
# ("how much is Pro?"), so it is read as "price" before stopwords are dropped.
_HOW_MUCH = re.compile(r"\bhow\s+much\b")


def _words(text: str) -> list[str]:
    text = _HOW_MUCH.sub(" price ", text.lower())
    return [w for w in _WORD.findall(text) if w not in _STOP]


@lru_cache
def entries() -> tuple[Entry, ...]:
    data = json.loads(KNOWLEDGE.read_text(encoding="utf-8"))
    return tuple(
        Entry(
            id=e["id"], q=e["q"], a=e["a"], faq=bool(e.get("faq")),
            keywords=tuple(k.lower() for k in e.get("keywords", ())),
            q_words=frozenset(_words(e["q"])), a_words=frozenset(_words(e["a"])),
        )
        for e in data["entries"]
    )


def _hit(word: str, pool) -> bool:
    """Exact, or a shared stem of 5+ letters (booking ~ book, therapist ~ therapy)."""
    if word in pool:
        return True
    if len(word) < 4:
        return False
    stem = word[:5] if len(word) >= 5 else word
    return any(len(p) >= 4 and (p.startswith(stem) or word.startswith(p)) for p in pool)


def _keyword_score(words: set[str], e: Entry) -> float:
    s = 0.0
    for w in words:
        if _hit(w, e.keywords):
            s += 3
        elif _hit(w, e.q_words):
            s += 1.5
        elif w in e.a_words:
            s += 0.5
    return s


def rank(question: str, similarity: list[float] | None = None) -> list[tuple[float, Entry]]:
    """Keyword score, plus a semantic bonus when similarities are given."""
    words = set(_words(question))
    scored = []
    for i, e in enumerate(entries()):
        s = _keyword_score(words, e)
        if similarity is not None:
            s += SEM_WEIGHT * max(0.0, similarity[i] - SEM_FLOOR)
        if s:
            scored.append((s, e))
    scored.sort(key=lambda x: -x[0])
    return scored


def _cosine(a: list[float], b: list[float]) -> float:
    dot = sum(x * y for x, y in zip(a, b))
    norm = math.sqrt(sum(x * x for x in a) * sum(y * y for y in b))
    return dot / norm if norm else 0.0


_doc_vectors: list[list[float]] | None = None
_doc_lock = asyncio.Lock()


async def _similarity(question: str) -> list[float] | None:
    """Similarity of the question to every fact, or None without embeddings."""
    global _doc_vectors
    try:
        if _doc_vectors is None:
            async with _doc_lock:
                if _doc_vectors is None:
                    docs = [f"search_document: {e.q} {e.a}" for e in entries()]
                    _doc_vectors = await asyncio.wait_for(llm.embed(docs), EMBED_TIMEOUT_SECONDS * 3)
        (q,) = await asyncio.wait_for(llm.embed([f"search_query: {question}"]), EMBED_TIMEOUT_SECONDS)
    except (llm.AiUnavailable, asyncio.TimeoutError, ValueError):
        return None
    if len(_doc_vectors) != len(entries()):
        return None
    return [_cosine(q, d) for d in _doc_vectors]


def suggestions(n: int = 4) -> list[str]:
    return [e.q for e in entries() if e.faq][:n]


_SYSTEM = (
    "You answer visitors' questions on Mettafy's public website. Mettafy is a mental-wellbeing app. "
    "Use ONLY the facts given. Reply in at most 80 words, warm and plain, in the visitor's language. "
    "If the facts don't answer the question, say you're not sure and suggest the FAQ or the Mettafy team. "
    "Never give medical, diagnostic or treatment advice. Never invent prices, numbers, people, features "
    "or promises. Don't mention 'facts' or 'context'; just answer."
)


def _usable(reply: str, facts: str) -> bool:
    """Deterministic guard against a model inventing details."""
    if not reply or len(reply.split()) > MAX_WORDS:
        return False
    known = {n.replace(",", "") for n in _NUM.findall(facts)}
    return all(n.replace(",", "") in known for n in _NUM.findall(reply))


async def _phrase(question: str, picked: list[Entry]) -> str | None:
    facts = "\n".join(f"- {e.q} {e.a}" for e in picked)
    try:
        reply = await asyncio.wait_for(
            llm.chat(
                [{"role": "system", "content": _SYSTEM},
                 {"role": "user", "content": f"Facts:\n{facts}\n\nVisitor's question: {question}"}],
                temperature=0.2, max_tokens=220,
            ),
            settings.site_ask_timeout_seconds,
        )
    except (llm.AiUnavailable, asyncio.TimeoutError):
        return None
    reply = reply.strip().strip('"')
    return reply if _usable(reply, facts) else None


# Same question, same answer: saves the local model's time. Small and bounded.
_cache: OrderedDict[str, dict] = OrderedDict()
_CACHE_MAX = 256


def _key(question: str) -> str:
    return " ".join(sorted(set(_words(question))))


async def answer(question: str, *, generate: bool | None = None) -> dict:
    generate = settings.site_ask_generate if generate is None else generate
    risk = screen(question)
    if risk.tier == 1:
        return {
            "kind": "crisis", "mode": "none", "sources": [], "suggestions": [],
            "answer": ("It sounds like things are really hard right now. You deserve support straight "
                       "away. If you might be in danger, please call 112. For free, confidential support "
                       "at any hour, call Tele-MANAS on 14416."),
            "support": crisis_resources(),
        }
    support = crisis_resources() if risk.tier == 2 else None

    similarity = await _similarity(question)
    ranked = rank(question, similarity)
    search = "semantic" if similarity is not None else "keyword"
    if not ranked or ranked[0][0] < MIN_SCORE:
        return {
            "kind": "unknown", "mode": "none", "sources": [], "support": support,
            "answer": ("I can only answer questions about Mettafy: what it does, pricing, privacy, "
                       "professionals and booking. Try one of these:"),
            "suggestions": suggestions(),
        }

    top = ranked[0][0]
    picked = [e for s, e in ranked[:3] if s >= max(MIN_SCORE, top * 0.5)]
    key = _key(question)
    if generate and key in _cache:
        _cache.move_to_end(key)
        return {**_cache[key], "support": support}

    text, mode = None, "faq"
    if generate:
        text = await _phrase(question, picked)
        mode = "ai" if text else "faq"
    result = {
        "kind": "answer", "mode": mode, "search": search, "answer": text or picked[0].a,
        "sources": [{"id": e.id, "q": e.q} for e in picked],
        "suggestions": [], "support": support,
    }
    if mode == "ai":
        _cache[key] = {k: v for k, v in result.items() if k != "support"}
        if len(_cache) > _CACHE_MAX:
            _cache.popitem(last=False)
    return result


class RateLimiter:
    """Per-visitor sliding windows, in memory (one API process). Behind a load
    balancer with several workers, move this to the proxy or Redis."""

    def __init__(self, per_minute: int = 8, per_hour: int = 60):
        self.limits = ((60.0, per_minute), (3600.0, per_hour))
        self.hits: dict[str, deque[float]] = {}

    def allow(self, who: str, now: float | None = None) -> bool:
        now = time.monotonic() if now is None else now
        q = self.hits.setdefault(who, deque())
        while q and now - q[0] > 3600:
            q.popleft()
        for window, limit in self.limits:
            if sum(1 for t in q if now - t <= window) >= limit:
                return False
        q.append(now)
        if len(self.hits) > 10_000:  # forget idle visitors
            for k in [k for k, v in self.hits.items() if not v or now - v[-1] > 3600]:
                del self.hits[k]
        return True


limiter = RateLimiter()
