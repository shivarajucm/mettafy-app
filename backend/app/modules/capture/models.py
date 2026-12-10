import uuid
from datetime import datetime

from sqlalchemy import Boolean, DateTime, ForeignKey, Integer, String
from sqlalchemy.dialects.postgresql import JSONB, UUID
from sqlalchemy.orm import Mapped, mapped_column

from app.core.db import Base, IdMixin


class CaptureCheckIn(IdMixin, Base):
    """One optional audio (or audio + video) check-in. Holds only simple,
    explainable measurements and cautious wording, never a score. The raw
    recording is not kept unless the person chose to keep it (7 days)."""

    __tablename__ = "capture_check_ins"

    user_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), index=True
    )
    kind: Mapped[str] = mapped_column(String(10), default="audio")  # audio | video
    simulated: Mapped[bool] = mapped_column(Boolean, default=True)
    media_format: Mapped[str | None] = mapped_column(String(10))  # wav | webm | ogg
    analysed: Mapped[bool] = mapped_column(Boolean, default=False)
    # {"duration_s", "loudness_dbfs", "pause_ratio", "longest_pause_s"} or {"status": "not analysed"}
    features: Mapped[dict] = mapped_column(JSONB, default=dict)
    quality: Mapped[dict] = mapped_column(JSONB, default=dict)  # {"had_noise": bool, "seconds": int}
    keep_media: Mapped[bool] = mapped_column(Boolean, default=False)
    media_path: Mapped[str | None] = mapped_column(String(300))
    media_expires_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    media_deleted_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    shared: Mapped[bool] = mapped_column(Boolean, default=False)  # summary only, never the recording
    questions: Mapped[int] = mapped_column(Integer, default=0)
