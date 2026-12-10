"""/companion: AI companion conversations (text and voice transcript turns),
history, delete, end-and-summarise. Needs `ai_processing` consent to talk;
history and deletion always work."""

import json
import uuid
from typing import Literal

from fastapi import APIRouter, BackgroundTasks, Depends, HTTPException
from fastapi.responses import StreamingResponse
from pydantic import BaseModel, Field
from sqlalchemy import delete, func, select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.audit import audit
from app.core.db import SessionLocal, get_db, utcnow
from app.core.deps import consumer_only
from app.core.i18n import language_for
from app.modules.consent.models import Purpose
from app.modules.consent.service import has_consent
from app.modules.identity.models import User

from . import service as svc
from .models import Conversation, Message

router = APIRouter(prefix="/companion", tags=["companion"])


class ConversationIn(BaseModel):
    private: bool = False
    mode: Literal["text", "voice"] = "text"


class MessageIn(BaseModel):
    text: str = Field(min_length=1, max_length=4000)
    mode: Literal["text", "voice"] = "text"


class ConversationPatch(BaseModel):
    shared: bool | None = None
    private: bool | None = None  # private conversations are deleted when they end
    title: str | None = Field(default=None, max_length=120)


# ── conversations ─────────────────────────────────────────────────────────────


@router.get("/conversations")
async def list_conversations(user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    await svc.sweep_private(db, user.id)
    await db.commit()
    convos = (await db.execute(
        select(Conversation).where(Conversation.user_id == user.id, Conversation.private.is_(False))
        .order_by(Conversation.updated_at.desc())
    )).scalars().all()
    out = []
    for c in convos:
        count = await db.scalar(select(func.count()).select_from(Message).where(Message.conversation_id == c.id))
        if not count and c.summary is None:
            continue  # opened but never used
        last = await db.scalar(
            select(Message.text).where(Message.conversation_id == c.id, Message.role == "user")
            .order_by(Message.created_at.desc()).limit(1)
        )
        bullets = (c.summary or {}).get("bullets") or []
        snippet = bullets[0] if bullets else (last or "")
        out.append(svc.conversation_out(c, snippet=snippet[:140], count=count or 0))
    return {"conversations": out}


@router.post("/conversations", status_code=201)
async def create_conversation(body: ConversationIn, user: User = Depends(consumer_only),
                              db: AsyncSession = Depends(get_db)):
    await svc.require_ai_consent(db, user)
    await svc.sweep_private(db, user.id)
    c = Conversation(user_id=user.id, private=body.private, mode=body.mode)
    db.add(c)
    await db.commit()
    return svc.conversation_out(c)


@router.get("/conversations/{conversation_id}")
async def get_conversation(conversation_id: uuid.UUID, user: User = Depends(consumer_only),
                           db: AsyncSession = Depends(get_db)):
    c = await svc.own_conversation(db, user, conversation_id)
    msgs = (await db.execute(
        select(Message).where(Message.conversation_id == c.id).order_by(Message.created_at)
    )).scalars().all()
    return {**svc.conversation_out(c, count=len(msgs)), "messages": [svc.message_out(m) for m in msgs]}


@router.patch("/conversations/{conversation_id}")
async def update_conversation(conversation_id: uuid.UUID, body: ConversationPatch,
                              user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    c = await svc.own_conversation(db, user, conversation_id)
    if body.title is not None and body.title.strip():
        c.title = body.title.strip()
    if body.private is not None:
        c.private = body.private
        if c.private:
            c.shared = False
    if body.shared is not None and body.shared != c.shared:
        if body.shared:
            if c.private or c.summary is None:
                raise HTTPException(400, "Only a saved summary can be shared. End and summarise the conversation first.")
            if not await has_consent(db, user.id, Purpose.clinical_sharing):
                raise HTTPException(403, "To share a summary, please allow sharing with your professional first.")
        c.shared = body.shared
        await audit(db, "companion.summary_shared" if body.shared else "companion.summary_unshared",
                    actor_id=user.id, actor_role=user.role.value, target_type="conversation", target_id=c.id)
    await db.commit()
    return svc.conversation_out(c)


@router.delete("/conversations/{conversation_id}", status_code=204)
async def delete_conversation(conversation_id: uuid.UUID, user: User = Depends(consumer_only),
                              db: AsyncSession = Depends(get_db)):
    c = await svc.own_conversation(db, user, conversation_id)
    await db.delete(c)
    await audit(db, "companion.conversation_deleted", actor_id=user.id, actor_role=user.role.value,
                target_type="conversation", target_id=conversation_id)
    await db.commit()


@router.delete("/conversations", status_code=204)
async def delete_all_conversations(user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    n = await db.scalar(select(func.count()).select_from(Conversation).where(Conversation.user_id == user.id))
    await db.execute(delete(Conversation).where(Conversation.user_id == user.id))
    await audit(db, "companion.conversations_deleted_all", actor_id=user.id, actor_role=user.role.value,
                target_type="user", target_id=user.id, meta={"count": n or 0})
    await db.commit()


# ── messages ──────────────────────────────────────────────────────────────────


async def _open_turn(conversation_id: uuid.UUID, body: MessageIn, user: User, db: AsyncSession) -> svc.Turn:
    await svc.require_ai_consent(db, user)
    c = await svc.own_conversation(db, user, conversation_id)
    if c.ended_at is not None:
        c.ended_at = None  # carrying on reopens it
    return await svc.prepare_turn(db, user, c, body.text, body.mode)


@router.post("/conversations/{conversation_id}/messages")
async def send_message(conversation_id: uuid.UUID, body: MessageIn, background: BackgroundTasks,
                       user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    """Full reply in one response (works everywhere, including Flutter web).
    Tier-1 safety language never reaches the model."""
    turn = await _open_turn(conversation_id, body, user, db)
    if turn.needs_embedding:
        background.add_task(svc.embed_missing_knowledge)
    text, unavailable = await svc.generate(turn)
    reply = await svc.save_reply(db, turn, text, unavailable)
    return svc.turn_out(turn, reply)


def _sse(event: str, data) -> str:
    return f"event: {event}\ndata: {json.dumps(data)}\n\n"


@router.post("/conversations/{conversation_id}/messages/stream")
async def stream_message(conversation_id: uuid.UUID, body: MessageIn, background: BackgroundTasks,
                         user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    """Server-sent events: `meta` (safety, sources, suggestion), then `chunk`
    pieces, then `done` with the same body as the plain POST."""
    turn = await _open_turn(conversation_id, body, user, db)
    if turn.needs_embedding:
        background.add_task(svc.embed_missing_knowledge)

    async def events():
        yield _sse("meta", {
            "conversation_id": str(turn.convo.id),
            "user_message": svc.message_out(turn.user_msg),
            "safety": turn.safety,
            "sources": turn.sources,
            "suggestion": svc.content.suggestion_out(turn.suggestion, turn.lang),
        })
        parts: list[str] = []
        unavailable = False
        async for piece, failed in svc.stream(turn):
            unavailable = unavailable or failed
            parts.append(piece)
            yield _sse("chunk", {"text": piece})
        text = "".join(parts).strip()
        if not unavailable and turn.model_allowed:
            # Pieces already sent are replaced by the checked text in `done`.
            text, unavailable = await svc.ensure_language(turn, text)
        # The request's session may already be closed while streaming.
        async with SessionLocal() as s:
            reply = await svc.save_reply(s, turn, text, unavailable)
            yield _sse("done", svc.turn_out(turn, reply))

    return StreamingResponse(events(), media_type="text/event-stream",
                             headers={"Cache-Control": "no-cache", "X-Accel-Buffering": "no"})


# ── end, summarise, save ──────────────────────────────────────────────────────


@router.post("/conversations/{conversation_id}/end")
async def end_conversation(conversation_id: uuid.UUID, user: User = Depends(consumer_only),
                           db: AsyncSession = Depends(get_db)):
    """Ends the conversation and writes a 3-point summary (AI-generated, or a
    fixed template if the AI is unavailable). A private conversation is
    deleted here: its summary is returned once and not kept."""
    c = await svc.own_conversation(db, user, conversation_id)
    summary = c.summary
    if summary is None or c.ended_at is None:
        use_ai = await has_consent(db, user.id, Purpose.ai_processing)
        summary = await svc.summarise(db, c, use_ai=use_ai, lang=language_for(user))
    if c.private:
        out = {**svc.conversation_out(c), "summary": summary, "kept": False}
        await db.delete(c)
        await db.commit()
        return out
    c.summary = summary
    c.ended_at = utcnow()
    await db.commit()
    return {**svc.conversation_out(c), "kept": True}


@router.post("/conversations/{conversation_id}/save")
async def save_to_insights(conversation_id: uuid.UUID, user: User = Depends(consumer_only),
                           db: AsyncSession = Depends(get_db)):
    """'Save to insights': keeps the summary on the conversation (only)."""
    c = await svc.own_conversation(db, user, conversation_id)
    if c.summary is None:
        raise HTTPException(400, "End and summarise the conversation first.")
    c.saved_to_insights = True
    await db.commit()
    return svc.conversation_out(c)
