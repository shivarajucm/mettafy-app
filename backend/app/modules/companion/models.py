import uuid
from datetime import datetime

from pgvector.sqlalchemy import Vector
from sqlalchemy import Boolean, DateTime, ForeignKey, Integer, String, Text
from sqlalchemy.dialects.postgresql import JSONB, UUID
from sqlalchemy.orm import Mapped, mapped_column

from app.core.config import settings
from app.core.db import Base, IdMixin


class Conversation(IdMixin, Base):
    """One companion conversation. A private conversation is removed when
    it ends (and swept if it is left open), so no history or summary is kept."""

    __tablename__ = "companion_conversations"

    user_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), index=True
    )
    title: Mapped[str] = mapped_column(String(120), default="New conversation")
    private: Mapped[bool] = mapped_column(Boolean, default=False)
    mode: Mapped[str] = mapped_column(String(10), default="text")  # text | voice
    ended_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    # {"bullets": [...], "ai_generated": bool, "label": str, "suggestion": {...}|None}
    summary: Mapped[dict | None] = mapped_column(JSONB)
    saved_to_insights: Mapped[bool] = mapped_column(Boolean, default=False)
    shared: Mapped[bool] = mapped_column(Boolean, default=False)  # summary only, never messages


class Message(IdMixin, Base):
    __tablename__ = "companion_messages"

    conversation_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("companion_conversations.id", ondelete="CASCADE"), index=True
    )
    user_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), index=True
    )
    role: Mapped[str] = mapped_column(String(10))  # user | assistant
    text: Mapped[str] = mapped_column(Text)
    mode: Mapped[str] = mapped_column(String(10), default="text")  # text | voice (transcript turn)
    sources: Mapped[list] = mapped_column(JSONB, default=list)  # [{"title", "source"}]
    suggestion: Mapped[str | None] = mapped_column(String(60))  # wellness activity slug
    safety_tier: Mapped[int] = mapped_column(Integer, default=0)
    ai_generated: Mapped[bool] = mapped_column(Boolean, default=False)
    ai_unavailable: Mapped[bool] = mapped_column(Boolean, default=False)


class Knowledge(IdMixin, Base):
    """Short, neutral self-help snippets the companion may ground answers in.
    Not user data. Embedded lazily with the local embedding model."""

    __tablename__ = "companion_knowledge"

    slug: Mapped[str] = mapped_column(String(60), unique=True)
    title: Mapped[str] = mapped_column(String(120))
    body: Mapped[str] = mapped_column(Text)
    source: Mapped[str] = mapped_column(String(160))
    keywords: Mapped[list] = mapped_column(JSONB, default=list)
    embedding: Mapped[list | None] = mapped_column(Vector(settings.embed_dim), nullable=True)
