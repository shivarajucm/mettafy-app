import uuid
from datetime import datetime

from sqlalchemy import DateTime, Integer, LargeBinary, String
from sqlalchemy.dialects.postgresql import UUID
from sqlalchemy.orm import Mapped, mapped_column

from app.core.db import Base, utcnow


class ColdArchive(Base):
    """One deleted account, out of the live tables. No foreign keys: the rows
    it came from no longer exist."""

    __tablename__ = "cold_archives"

    id: Mapped[uuid.UUID] = mapped_column(UUID(as_uuid=True), primary_key=True, default=uuid.uuid4)
    user_id: Mapped[uuid.UUID] = mapped_column(UUID(as_uuid=True), unique=True)
    email: Mapped[str] = mapped_column(String(320), index=True)
    role: Mapped[str] = mapped_column(String(20))
    # Kept outside the bundle so a restore can be authorised without opening it.
    password_hash: Mapped[str] = mapped_column(String(255))
    reason: Mapped[str] = mapped_column(String(40))
    requested_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    archived_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow, index=True)
    row_count: Mapped[int] = mapped_column(Integer)
    format: Mapped[int] = mapped_column(Integer, default=1)
    payload: Mapped[bytes] = mapped_column(LargeBinary)  # zlib-compressed JSON, see service.py
