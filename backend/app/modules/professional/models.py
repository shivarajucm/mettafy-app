"""Professional workspace records: encounter notes (with provenance per
section), addenda, result reviews and break-glass access."""

import uuid
from datetime import datetime

from sqlalchemy import DateTime, ForeignKey, String, Text, UniqueConstraint
from sqlalchemy.dialects.postgresql import JSONB, UUID
from sqlalchemy.orm import Mapped, mapped_column

from app.core.db import Base, IdMixin


def _user_fk():
    return mapped_column(UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), index=True)


class EncounterNote(IdMixin, Base):
    """SOAP-style note. `sections` maps section -> {text, provenance,
    ai_unconfirmed}. Signing locks it; changes after that are addenda."""

    __tablename__ = "pro_encounter_notes"

    professional_id: Mapped[uuid.UUID] = _user_fk()
    client_id: Mapped[uuid.UUID] = _user_fk()
    appointment_code: Mapped[str | None] = mapped_column(String(20))
    at: Mapped[datetime] = mapped_column(DateTime(timezone=True))
    session_type: Mapped[str] = mapped_column(String(20), default="follow_up")
    status: Mapped[str] = mapped_column(String(10), default="draft")  # draft | signed
    sections: Mapped[dict] = mapped_column(JSONB, default=dict)
    ai_draft: Mapped[str | None] = mapped_column(Text)  # AI-generated, never clinician-confirmed by itself
    signed_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))


class NoteAddendum(IdMixin, Base):
    __tablename__ = "pro_note_addenda"

    note_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("pro_encounter_notes.id", ondelete="CASCADE"), index=True
    )
    author_id: Mapped[uuid.UUID] = _user_fk()
    text: Mapped[str] = mapped_column(Text)


class ResultReview(IdMixin, Base):
    """A professional's review state for a shared screening result
    (referenced by the assessment module's stable result id)."""

    __tablename__ = "pro_result_reviews"
    __table_args__ = (UniqueConstraint("professional_id", "result_id"),)

    professional_id: Mapped[uuid.UUID] = _user_fk()
    result_id: Mapped[str] = mapped_column(String(80))
    status: Mapped[str] = mapped_column(String(20), default="reviewed")  # needs_review | reviewed | discussed


class BreakGlass(IdMixin, Base):
    """Emergency access with a mandatory written reason. Time-limited,
    audited and flagged for clinical governance review."""

    __tablename__ = "pro_break_glass"

    professional_id: Mapped[uuid.UUID] = _user_fk()
    client_id: Mapped[uuid.UUID] = _user_fk()
    reason: Mapped[str] = mapped_column(Text)
    expires_at: Mapped[datetime] = mapped_column(DateTime(timezone=True))
    reviewed: Mapped[bool] = mapped_column(default=False)
