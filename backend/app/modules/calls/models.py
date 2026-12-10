"""One row per person per consultation call. Holds the Cloudflare session
that person's connection uses and the names of what they publish; never any
SDP, media or chat text."""

import uuid
from datetime import datetime

from sqlalchemy import Boolean, DateTime, ForeignKey, Integer, String, UniqueConstraint
from sqlalchemy.dialects.postgresql import JSONB, UUID
from sqlalchemy.orm import Mapped, mapped_column

from app.core.db import Base, IdMixin


class CallParticipant(IdMixin, Base):
    __tablename__ = "call_participants"
    __table_args__ = (UniqueConstraint("appointment_id", "user_id"),)

    appointment_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("care_appointments.id", ondelete="CASCADE"), index=True
    )
    user_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), index=True
    )
    role: Mapped[str] = mapped_column(String(12))  # member | pro
    cf_session_id: Mapped[str | None] = mapped_column(String(64))
    # {"audio": {"name": "pro-audio", "mid": "0"}, "video": {...}}
    tracks: Mapped[dict] = mapped_column(JSONB, default=dict)
    chat: Mapped[bool] = mapped_column(Boolean, default=False)
    # Goes up on every join, so the other side knows to subscribe again.
    version: Mapped[int] = mapped_column(Integer, default=0)
    # joined | published | left | ended
    state: Mapped[str] = mapped_column(String(12), default="joined")
    joined_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    left_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
