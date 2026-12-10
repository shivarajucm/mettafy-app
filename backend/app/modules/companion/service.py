"""Companion logic: safety first, deterministic suggestions and retrieval,
then a short prompt to the local model. The model is optional: if it is
down or slow, the person gets a calm fixed reply, never an error."""

import asyncio
import logging
import math
import re
import uuid
from collections.abc import AsyncIterator
from dataclasses import dataclass, field
from datetime import timedelta

from fastapi import HTTPException
from sqlalchemy import delete, func, select
from sqlalchemy.dialects.postgresql import insert
from sqlalchemy.ext.asyncio import AsyncSession

from app.ai import llm
from app.ai.language_check import reply_ok, script_name
from app.ai.safety import crisis_resources, screen
from app.core.db import SessionLocal, utcnow
from app.core.i18n import LANGUAGES, language_for
from app.core.i18n import t as tr
from app.modules.consent.models import Purpose
from app.modules.consent.service import has_consent
from app.modules.identity.models import User
from app.modules.safety.service import record_safety_event

from . import content
from .models import Conversation, Knowledge, Message

log = logging.getLogger("mettafy.companion")

AI_TIMEOUT_S = 90
HISTORY_TURNS = 6
MAX_TOKENS = 220
PRIVATE_TTL = timedelta(hours=12)

SYSTEM_PROMPT = (
    "You are the Mettafy wellbeing companion. You are an AI, not a clinician, therapist or doctor.\n"
    "Reply in 2 to 4 short sentences of warm, plain, everyday words.\n"
    "Briefly reflect back what you heard, then suggest one small, practical thing to try.\n"
    "Never diagnose. Never name or guess at a mental health condition or disorder. Never mention medication.\n"
    "If asked what you are, or if it matters, say clearly that you are an AI and not a clinician.\n"
    "If the concern sounds serious or long-lasting, gently encourage talking to a professional or someone they trust.\n"
    "No lists, no headings."
)


def language_rule(lang: str) -> str:
    """Which language to answer in. People switch or mix languages (Hinglish,
    for one): follow them, defaulting to their app language."""
    name = LANGUAGES.get(lang, "English")
    return (f"\n\nWrite in {name}. If the person writes in a different language or mixes languages, "
            "reply in the language they are using. Use simple, everyday words a native speaker would use.")


# ── consent and ownership ─────────────────────────────────────────────────────


async def require_ai_consent(db: AsyncSession, user: User) -> None:
    if not await has_consent(db, user.id, Purpose.ai_processing):
        raise HTTPException(
            403,
            "To talk with the companion, please allow AI processing of your messages first. "
            "You can turn this off again at any time.",
        )


async def own_conversation(db: AsyncSession, user: User, conversation_id: uuid.UUID) -> Conversation:
    c = await db.get(Conversation, conversation_id)
    if c is None or c.user_id != user.id:
        raise HTTPException(404, "We couldn't find that conversation")
    return c


async def sweep_private(db: AsyncSession, user_id: uuid.UUID) -> None:
    """Private conversations left open are removed after a few hours."""
    await db.execute(
        delete(Conversation).where(
            Conversation.user_id == user_id,
            Conversation.private.is_(True),
            Conversation.updated_at < utcnow() - PRIVATE_TTL,
        )
    )


# ── knowledge retrieval ───────────────────────────────────────────────────────

_embed_lock = asyncio.Lock()


async def ensure_knowledge(db: AsyncSession) -> None:
    have = await db.scalar(select(func.count()).select_from(Knowledge))
    if have and have >= len(content.KNOWLEDGE):
        return
    stmt = insert(Knowledge).values([
        {"id": uuid.uuid4(), "slug": s, "title": t, "body": b, "source": content.source_label("en"),
         "keywords": kw, "created_at": utcnow(), "updated_at": utcnow()}
        for s, t, b, kw in content.KNOWLEDGE
    ]).on_conflict_do_nothing(index_elements=["slug"])
    await db.execute(stmt)
    await db.commit()


async def knowledge_needs_embedding(db: AsyncSession) -> bool:
    missing = await db.scalar(
        select(func.count()).select_from(Knowledge).where(Knowledge.embedding.is_(None))
    )
    return bool(missing)


async def embed_missing_knowledge() -> int:
    """Background job: embed snippets that have no vector yet. Safe to call
    often; does nothing if the embedding model is unavailable."""
    if _embed_lock.locked():
        return 0
    async with _embed_lock:
        async with SessionLocal() as db:
            rows = (await db.execute(select(Knowledge).where(Knowledge.embedding.is_(None)))).scalars().all()
            if not rows:
                return 0
            try:
                vecs = await asyncio.wait_for(
                    llm.embed([f"search_document: {r.title}. {r.body}" for r in rows]), AI_TIMEOUT_S
                )
            except (llm.AiUnavailable, asyncio.TimeoutError):
                log.info("knowledge embedding skipped: embedding model unavailable")
                return 0
            for r, v in zip(rows, vecs, strict=False):
                r.embedding = v
            await db.commit()
            return len(rows)


def _keyword_hits(text: str, rows: list[Knowledge]) -> list[tuple[int, Knowledge]]:
    t = (text or "").lower()
    scored = []
    for r in rows:
        score = sum(1 for k in r.keywords if re.search(r"\b" + re.escape(k), t))
        if score:
            scored.append((score, r))
    scored.sort(key=lambda x: -x[0])
    return scored


async def retrieve(db: AsyncSession, text: str, k: int = 2) -> tuple[list[Knowledge], bool]:
    """Up to k snippets for the text. Keyword matches first (explainable),
    then nearest by embedding when vectors exist. Returns (snippets,
    knowledge_needs_embedding)."""
    await ensure_knowledge(db)
    rows = (await db.execute(select(Knowledge))).scalars().all()
    picked = [r for _, r in _keyword_hits(text, rows)][:k]
    needs_embedding = any(r.embedding is None for r in rows)
    if len(picked) < k and not needs_embedding:
        try:
            q = (await asyncio.wait_for(llm.embed([f"search_query: {text[:500]}"]), 15))[0]
        except (llm.AiUnavailable, asyncio.TimeoutError, IndexError):
            q = None
        if q and math.sqrt(sum(x * x for x in q)) > 1e-6:
            dist = Knowledge.embedding.cosine_distance(q)
            near = (await db.execute(
                select(Knowledge, dist.label("d")).order_by(dist).limit(k)
            )).all()
            for r, d in near:
                if d is not None and d < 0.45 and r not in picked and len(picked) < k:
                    picked.append(r)
    return picked, needs_embedding


def source_out(r: Knowledge) -> dict:
    # The notes themselves are English for now; the label follows the request.
    return {"title": r.title, "source": content.source_label(), "detail": r.body}


# ── serialisation ─────────────────────────────────────────────────────────────


def message_out(m: Message) -> dict:
    return {
        "id": str(m.id),
        "role": m.role,
        "text": m.text,
        "mode": m.mode,
        "created_at": m.created_at.isoformat(),
        "sources": m.sources or [],
        "suggestion": content.suggestion_out(m.suggestion),
        "safety_tier": m.safety_tier,
        "ai_generated": m.ai_generated,
        "ai_unavailable": m.ai_unavailable,
    }


def conversation_out(c: Conversation, *, snippet: str = "", count: int = 0) -> dict:
    return {
        "id": str(c.id),
        "title": c.title,
        "private": c.private,
        "mode": c.mode,
        "created_at": c.created_at.isoformat(),
        "updated_at": c.updated_at.isoformat(),
        "ended_at": c.ended_at.isoformat() if c.ended_at else None,
        "summary": c.summary,
        "saved_to_insights": c.saved_to_insights,
        "shared": c.shared,
        "snippet": snippet,
        "message_count": count,
        "label": content.ai_label(),
    }


# ── one turn ──────────────────────────────────────────────────────────────────


@dataclass
class Turn:
    """Everything decided before the model is asked."""

    convo: Conversation
    user_msg: Message
    tier: int
    safety: dict | None
    sources: list[dict] = field(default_factory=list)
    suggestion: str | None = None
    prompt: list[dict] = field(default_factory=list)
    needs_embedding: bool = False
    lang: str = "en"

    @property
    def model_allowed(self) -> bool:
        return self.tier != 1


async def _history(db: AsyncSession, convo_id: uuid.UUID, before: uuid.UUID) -> list[dict]:
    rows = (await db.execute(
        select(Message).where(Message.conversation_id == convo_id, Message.id != before)
        .order_by(Message.created_at.desc()).limit(HISTORY_TURNS)
    )).scalars().all()
    return [{"role": m.role, "content": m.text[:600]} for m in reversed(rows)]


async def prepare_turn(db: AsyncSession, user: User, convo: Conversation, text: str, mode: str) -> Turn:
    """Safety screen (before anything else), store the person's message,
    pick a suggestion and sources, and build the prompt. Commits."""
    text = text.strip()
    lang = language_for(user)
    result = screen(text)
    safety = None
    if result.tier:
        ev = await record_safety_event(
            db, user_id=user.id, source="companion", tier=result.tier, trigger="keyword_screen"
        )
        safety = {"tier": result.tier, "resources": crisis_resources(lang), "event_id": str(ev.id)}
        if result.tier == 2:
            safety["card"] = content.human_support_card(lang)

    first = await db.scalar(
        select(func.count()).select_from(Message).where(Message.conversation_id == convo.id)
    ) == 0
    if first and convo.title == "New conversation":
        convo.title = (tr("companion.title.hard_moment", lang) if result.tier == 1
                       else content.title_for(text, lang))
    if mode == "voice":
        convo.mode = "voice"
    um = Message(conversation_id=convo.id, user_id=user.id, role="user", text=text, mode=mode,
                 safety_tier=result.tier)
    db.add(um)
    convo.updated_at = utcnow()
    await db.commit()

    turn = Turn(convo=convo, user_msg=um, tier=result.tier, safety=safety, lang=lang)
    if result.tier == 1:
        return turn

    turn.suggestion = content.suggest(text)
    snippets, turn.needs_embedding = await retrieve(db, text)
    turn.sources = [source_out(s) for s in snippets]

    system = SYSTEM_PROMPT
    if snippets:
        system += "\n\nBackground notes (use only if they fit; do not quote or list them):\n" + "\n".join(
            f"- {s.title}: {s.body}" for s in snippets
        )
    if turn.suggestion:
        system += f"\n\nIf it fits, you may mention this short practice: {content.activity_name(turn.suggestion, 'en')}."
    if result.tier == 2:
        system += ("\n\nThe person sounds like they are struggling. Be especially gentle, and say that "
                   "talking to someone they trust or a professional can help.")
    if mode == "voice":
        system += "\n\nThis is a spoken conversation: keep it to 2 or 3 short sentences."
    system += language_rule(lang)
    turn.prompt = [{"role": "system", "content": system},
                   *await _history(db, convo.id, um.id),
                   {"role": "user", "content": text[:2000]}]
    return turn


async def generate(turn: Turn) -> tuple[str, bool]:
    """(reply text, ai_unavailable). Tier 1 never reaches the model."""
    if not turn.model_allowed:
        return content.crisis_reply(turn.lang), False
    try:
        reply = await asyncio.wait_for(
            llm.chat(turn.prompt, temperature=0.5, max_tokens=MAX_TOKENS), AI_TIMEOUT_S
        )
        if not reply.strip():
            raise llm.AiUnavailable("empty reply")
        return await ensure_language(turn, reply.strip())
    except (llm.AiUnavailable, asyncio.TimeoutError) as e:
        log.warning("companion reply fell back: %s", type(e).__name__)
        return content.fallback_reply(turn.lang), True


async def ensure_language(turn: Turn, reply: str) -> tuple[str, bool]:
    """(reply, ai_unavailable). A reply that drifts into other languages or
    loops (see app/ai/language_check.py) is asked for once more, more
    strictly; if that fails too the person gets the calm fixed reply in
    their language rather than garbled text."""
    user_text = turn.user_msg.text
    if reply_ok(reply, turn.lang, user_text):
        return reply, False
    log.warning("companion reply failed the language check (%s); retrying", turn.lang)
    name = LANGUAGES.get(turn.lang, "English")
    strict = [*turn.prompt]
    strict[0] = {"role": "system", "content": strict[0]["content"] + (
        f"\n\nIMPORTANT: write only in {name}, using {script_name(turn.lang)}. Do not use words "
        "from any other language. Keep it to 2 or 3 short, simple sentences.")}
    try:
        again = await asyncio.wait_for(
            llm.chat(strict, temperature=0.3, max_tokens=MAX_TOKENS), AI_TIMEOUT_S
        )
    except (llm.AiUnavailable, asyncio.TimeoutError):
        again = ""
    if reply_ok(again, turn.lang, user_text):
        return again.strip(), False
    log.warning("companion reply failed the language check twice (%s); fixed reply sent", turn.lang)
    return content.fallback_reply(turn.lang), True


async def stream(turn: Turn) -> AsyncIterator[tuple[str, bool]]:
    """Yields (piece, ai_unavailable). On failure before any text, yields
    the fallback reply once; on failure mid-way, stops with what was said."""
    if not turn.model_allowed:
        yield content.crisis_reply(turn.lang), False
        return
    loop = asyncio.get_running_loop()
    deadline = loop.time() + AI_TIMEOUT_S
    said = False
    it = llm.chat_stream(turn.prompt, temperature=0.5, max_tokens=MAX_TOKENS).__aiter__()
    try:
        while True:
            remaining = deadline - loop.time()
            if remaining <= 0:
                raise asyncio.TimeoutError
            try:
                piece = await asyncio.wait_for(it.__anext__(), remaining)
            except StopAsyncIteration:
                break
            said = True
            yield piece, False
    except (llm.AiUnavailable, asyncio.TimeoutError) as e:
        log.warning("companion stream fell back: %s", type(e).__name__)
        if not said:
            yield content.fallback_reply(turn.lang), True


async def save_reply(db: AsyncSession, turn: Turn, text: str, ai_unavailable: bool) -> Message:
    m = Message(
        conversation_id=turn.convo.id,
        user_id=turn.convo.user_id,
        role="assistant",
        text=text,
        mode=turn.user_msg.mode,
        sources=turn.sources if not ai_unavailable else [],
        suggestion=turn.suggestion,
        safety_tier=turn.tier,
        ai_generated=turn.model_allowed and not ai_unavailable,
        ai_unavailable=ai_unavailable,
    )
    db.add(m)
    await db.commit()
    return m


def turn_out(turn: Turn, reply: Message) -> dict:
    return {
        "conversation_id": str(turn.convo.id),
        "conversation_title": turn.convo.title,
        "user_message": message_out(turn.user_msg),
        "reply": message_out(reply),
        "sources": reply.sources or [],
        "suggestion": content.suggestion_out(turn.suggestion, turn.lang),
        "safety": turn.safety,
        "ai_unavailable": reply.ai_unavailable,
        "label": content.ai_label(turn.lang),
    }


# ── summary ───────────────────────────────────────────────────────────────────

SUMMARY_PROMPT = (
    "Summarise the wellbeing chat below for the person themself, in neutral words, speaking to them as 'you'.\n"
    "Fill in exactly these three lines, each under 20 words, and write nothing else:\n"
    "- You talked about ...\n"
    "- What seemed to help: ...\n"
    "- A small next step: ...\n"
    "Do not diagnose, do not name conditions, do not add new advice."
)


def summary_language_rule(lang: str) -> str:
    if lang == "en":
        return ""
    return (f"\nWrite the three lines in {LANGUAGES.get(lang, 'English')}, keeping the leading '- ' "
            "and translating the line openings.")

_SPEAKER = re.compile(r"^(?:you|companion)\s*:\s*", re.I)
_BULLET = re.compile(r"^\s*(?:[-*•]|\d+[.)])\s*(.+?)\s*$")


def _parse_bullets(text: str) -> list[str]:
    """Bullet lines, or plain non-empty lines if the model left out the dashes."""
    lines = [ln.strip() for ln in (text or "").splitlines() if ln.strip()]
    marked = [m.group(1) for ln in lines if (m := _BULLET.match(ln))]
    out = marked if len(marked) >= 2 else lines
    cleaned = [_SPEAKER.sub("", o.strip().strip("*").strip()) for o in out]
    return [c for c in cleaned if len(c) > 3][:3]


def _fallback_bullets(topic: str | None, suggestion: str | None, talked: bool, lang: str) -> list[str]:
    """Fixed template used when the AI is unavailable (or not allowed)."""
    if talked and topic in content.REASONS:
        first = tr("companion.summary.talked_about", lang, topic=tr(f"companion.topic_phrase.{topic}", lang))
    else:
        first = tr("companion.summary.shared", lang)
    second = (tr("companion.summary.practice", lang, activity=content.activity_name(suggestion, lang))
              if suggestion else tr("companion.summary.breaths", lang))
    return [first, second, tr("companion.summary.closing", lang)]


async def summarise(db: AsyncSession, convo: Conversation, *, use_ai: bool = True,
                    lang: str | None = None) -> dict:
    lang = lang or language_for()
    msgs = (await db.execute(
        select(Message).where(Message.conversation_id == convo.id).order_by(Message.created_at)
    )).scalars().all()
    suggestion = next((m.suggestion for m in reversed(msgs) if m.suggestion), None)
    topic = next((m.suggestion for m in msgs if m.suggestion), None)
    talked = any(m.role == "user" for m in msgs)
    bullets: list[str] = []
    ai = False
    if talked and use_ai:
        transcript = "\n".join(
            f"{'You' if m.role == 'user' else 'Companion'}: {m.text[:300]}" for m in msgs[-12:]
        )
        try:
            raw = await asyncio.wait_for(
                llm.chat([{"role": "system", "content": SUMMARY_PROMPT + summary_language_rule(lang)},
                          {"role": "user", "content": transcript}], temperature=0.2, max_tokens=160),
                AI_TIMEOUT_S,
            )
            bullets = _parse_bullets(raw)
            if len(bullets) == 2:
                bullets.append(tr("companion.summary.closing", lang))
            ai = len(bullets) == 3
        except (llm.AiUnavailable, asyncio.TimeoutError):
            ai = False
    if not ai:
        bullets = _fallback_bullets(topic, suggestion, talked, lang)
    return {
        "bullets": bullets,
        "ai_generated": ai,
        "label": content.summary_label(lang) if ai else content.fallback_summary_label(lang),
        "suggestion": content.suggestion_out(suggestion, lang),
        "created_at": utcnow().isoformat(),
    }
