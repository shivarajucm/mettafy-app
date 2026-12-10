import enum
import uuid

from sqlalchemy import Boolean, Enum, ForeignKey, String
from sqlalchemy.dialects.postgresql import UUID
from sqlalchemy.orm import Mapped, mapped_column

from app.core.db import Base, IdMixin


class Purpose(str, enum.Enum):
    """Blueprint §14: separate, revocable consent per purpose."""

    account = "account"  # required to have an account
    ai_processing = "ai_processing"  # companion conversations
    audio = "audio"  # voice check-ins
    video = "video"  # video check-ins
    clinical_sharing = "clinical_sharing"  # share with a chosen professional
    trends = "trends"  # monitoring & insights
    research = "research"  # de-identified research (off by default)
    reminders = "reminders"


class ConsentRecord(IdMixin, Base):
    """Append-only: a change adds a row; the latest row per purpose wins."""

    __tablename__ = "consent_records"

    user_id: Mapped[uuid.UUID] = mapped_column(UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), index=True)
    purpose: Mapped[Purpose] = mapped_column(Enum(Purpose, name="consent_purpose"), index=True)
    granted: Mapped[bool] = mapped_column(Boolean)
    version: Mapped[str] = mapped_column(String(20), default="2026.1")
    source: Mapped[str] = mapped_column(String(40), default="settings")  # onboarding | settings | capture …
