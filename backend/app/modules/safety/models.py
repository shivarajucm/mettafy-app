import enum
import uuid

from sqlalchemy import Enum, ForeignKey, Integer, String
from sqlalchemy.dialects.postgresql import JSONB, UUID
from sqlalchemy.orm import Mapped, mapped_column

from app.core.db import Base, IdMixin


class SafetyReview(str, enum.Enum):
    new = "new"
    in_review = "in_review"
    reviewed = "reviewed"
    escalated = "escalated"


class SafetyEvent(IdMixin, Base):
    """What triggered support and what was shown — never the words the
    person wrote (admins see events, not conversation bodies)."""

    __tablename__ = "safety_events"

    user_id: Mapped[uuid.UUID] = mapped_column(UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), index=True)
    source: Mapped[str] = mapped_column(String(30))  # companion | assessment | check_in | capture | note
    tier: Mapped[int] = mapped_column(Integer)
    trigger: Mapped[str] = mapped_column(String(60))  # e.g. "keyword_screen", "phq9_item9"
    guidance_shown: Mapped[list] = mapped_column(JSONB, default=list)
    handoff: Mapped[list] = mapped_column(JSONB, default=list)  # [{"to": "crisis_line", "at": ...}]
    review: Mapped[SafetyReview] = mapped_column(Enum(SafetyReview, name="safety_review"), default=SafetyReview.new)
    finding: Mapped[str | None] = mapped_column(String(400))
