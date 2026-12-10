import uuid
from datetime import date

from sqlalchemy import Date, ForeignKey, Integer, SmallInteger, Text, UniqueConstraint
from sqlalchemy.dialects.postgresql import UUID
from sqlalchemy.orm import Mapped, mapped_column

from app.core.db import Base, IdMixin


class CheckIn(IdMixin, Base):
    """One daily check-in per person per local day (blueprint §9 inputs).
    Saving again on the same day updates the row. The note is private to
    the person: never returned to admins and never put in audit meta."""

    __tablename__ = "checkins"
    __table_args__ = (UniqueConstraint("user_id", "day", name="uq_checkins_user_day"),)

    user_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), index=True
    )
    day: Mapped[date] = mapped_column(Date, index=True)  # the person's local date
    mood: Mapped[int] = mapped_column(SmallInteger)  # 1 rough … 5 great
    # Option indexes as shown in the app; null = not answered.
    energy: Mapped[int | None] = mapped_column(SmallInteger)  # 0 low · 1 steady · 2 high
    sleep: Mapped[int | None] = mapped_column(SmallInteger)  # 0 poorly · 1 lightly · 2 okay · 3 well
    stress: Mapped[int | None] = mapped_column(SmallInteger)  # 0 very little · 1 some · 2 quite a lot
    note: Mapped[str] = mapped_column(Text, default="")
    safety_tier: Mapped[int] = mapped_column(Integer, default=0)  # from the note screen
