import uuid
from datetime import datetime

from sqlalchemy import DateTime, ForeignKey, String
from sqlalchemy.dialects.postgresql import UUID
from sqlalchemy.orm import Mapped, mapped_column

from app.core.db import Base, IdMixin

KINDS = ("routine", "care", "assess", "insight", "system")


class Notification(IdMixin, Base):
    """In-app notifications. Titles and bodies are written by the app (never
    copies of what the person wrote)."""

    __tablename__ = "notifications"

    user_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), index=True
    )
    kind: Mapped[str] = mapped_column(String(20), default="system")  # see KINDS
    title: Mapped[str] = mapped_column(String(160))
    body: Mapped[str] = mapped_column(String(400), default="")
    route: Mapped[str | None] = mapped_column(String(200))  # in-app link
    read_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
