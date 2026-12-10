import uuid
from datetime import datetime

from sqlalchemy import Boolean, DateTime, ForeignKey, String, UniqueConstraint
from sqlalchemy.dialects.postgresql import JSONB, UUID
from sqlalchemy.orm import Mapped, mapped_column

from app.core.db import Base, IdMixin


class InsightDismissal(IdMixin, Base):
    """A card the person closed with "Not now". Card ids include the week,
    so a pattern that is still there can come back the next week."""

    __tablename__ = "insight_dismissals"
    __table_args__ = (UniqueConstraint("user_id", "card_id", name="uq_insight_dismissals_user_card"),)

    user_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), index=True
    )
    card_id: Mapped[str] = mapped_column(String(160))


class ReportShare(IdMixin, Base):
    """A report snapshot the person chose to share. Only the sections they
    picked are stored. professional_id null = "my professional" (any
    professional with an active sharing grant, checked by the care module)."""

    __tablename__ = "insight_report_shares"

    user_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), index=True
    )
    professional_id: Mapped[uuid.UUID | None] = mapped_column(
        UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), index=True
    )
    period: Mapped[str] = mapped_column(String(10))
    sections: Mapped[list] = mapped_column(JSONB, default=list)
    snapshot: Mapped[dict] = mapped_column(JSONB, default=dict)
    active: Mapped[bool] = mapped_column(Boolean, default=True, index=True)
    revoked_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
