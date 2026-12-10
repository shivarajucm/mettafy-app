import uuid
from datetime import datetime

from sqlalchemy import DateTime, ForeignKey, Integer, String
from sqlalchemy.dialects.postgresql import JSONB, UUID
from sqlalchemy.orm import Mapped, mapped_column

from app.core.db import Base, IdMixin


class DataExport(IdMixin, Base):
    """A copy of the person's own data, assembled in the background and kept
    for 7 days. One open (preparing or ready) request at a time."""

    __tablename__ = "privacy_exports"

    user_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), index=True
    )
    # preparing | ready | failed | cancelled | expired
    status: Mapped[str] = mapped_column(String(12), default="preparing", index=True)
    ready_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    expires_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    downloaded_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    size_bytes: Mapped[int] = mapped_column(Integer, default=0)
    # [{"key", "label", "count"}] and [{"key", "label", "reason"}]
    included: Mapped[list] = mapped_column(JSONB, default=list)
    not_included: Mapped[list] = mapped_column(JSONB, default=list)
    # The export itself. Cleared when cancelled or expired.
    payload: Mapped[dict | None] = mapped_column(JSONB)
