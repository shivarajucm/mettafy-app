"""Admin-owned tables. Decisions about rows other modules own (a
professional's verification, a safety event's review) are recorded here,
keyed by the other row's id, so those modules' tables stay theirs."""

import uuid
from datetime import datetime

from sqlalchemy import DateTime, ForeignKey, String
from sqlalchemy.dialects.postgresql import JSONB, UUID
from sqlalchemy.orm import Mapped, mapped_column

from app.core.db import Base, IdMixin


class AdminSetting(IdMixin, Base):
    """Small key/value settings, e.g. feature flags (`flag.companion`)."""

    __tablename__ = "admin_settings"

    key: Mapped[str] = mapped_column(String(60), unique=True, index=True)
    value: Mapped[dict] = mapped_column(JSONB, default=dict)  # {"enabled": true}
    updated_by: Mapped[uuid.UUID | None] = mapped_column(UUID(as_uuid=True))


class ProfessionalVerification(IdMixin, Base):
    """The verification decision for one professional. The public flag
    (`care_professional_profiles.verified`) mirrors `status == verified`."""

    __tablename__ = "admin_professional_verifications"

    user_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), unique=True, index=True
    )
    status: Mapped[str] = mapped_column(String(12), default="pending", index=True)  # pending | verified | rejected
    reason: Mapped[str | None] = mapped_column(String(40))  # a REJECT_REASONS key, never free text
    decided_by: Mapped[uuid.UUID | None] = mapped_column(UUID(as_uuid=True))
    decided_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))


class SafetyEventReview(IdMixin, Base):
    """An administrator's review of a safety event: a status and an outcome
    category. Never a note about what the person wrote."""

    __tablename__ = "admin_safety_reviews"

    event_id: Mapped[uuid.UUID] = mapped_column(UUID(as_uuid=True), unique=True, index=True)
    status: Mapped[str] = mapped_column(String(12), default="in_review")  # in_review | reviewed | handed_off
    outcome: Mapped[str | None] = mapped_column(String(40))  # a SAFETY_OUTCOMES key
    reviewer_id: Mapped[uuid.UUID | None] = mapped_column(UUID(as_uuid=True))
    reviewed_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
