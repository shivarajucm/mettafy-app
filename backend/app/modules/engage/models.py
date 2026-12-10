"""Engagement tables: what was sent (one nudge per kind per local day, and
the daily cap), milestones reached, and programme enrolments."""

import uuid
from datetime import date, datetime

from sqlalchemy import Date, DateTime, ForeignKey, Index, String, UniqueConstraint, text
from sqlalchemy.dialects.postgresql import JSONB, UUID
from sqlalchemy.orm import Mapped, mapped_column

from app.core.db import Base, IdMixin


class NudgeSent(IdMixin, Base):
    """One row per nudge sent. `key` is the nudge kind ("morning",
    "checkin", "recap", "welcome_back"…); `day` the person's local date."""

    __tablename__ = "engage_nudges"
    __table_args__ = (UniqueConstraint("user_id", "key", "day", name="uq_engage_nudge_day"),)

    user_id: Mapped[uuid.UUID] = mapped_column(UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"),
                                               index=True)
    key: Mapped[str] = mapped_column(String(40))
    day: Mapped[date] = mapped_column(Date, index=True)


class Milestone(IdMixin, Base):
    """A milestone reached: total effort, never a streak. Shown once."""

    __tablename__ = "engage_milestones"
    __table_args__ = (UniqueConstraint("user_id", "key", name="uq_engage_milestone"),)

    user_id: Mapped[uuid.UUID] = mapped_column(UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"),
                                               index=True)
    key: Mapped[str] = mapped_column(String(60))  # e.g. "practices:10"
    reached_on: Mapped[date] = mapped_column(Date)
    seen_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))


class Enrolment(IdMixin, Base):
    """A person following a multi-day programme. One active at a time.
    Days are done in order, at the person's pace: a missed day waits."""

    __tablename__ = "engage_enrolments"
    __table_args__ = (
        Index("uq_engage_enrolment_active", "user_id", unique=True, postgresql_where=text("status = 'active'")),
    )

    user_id: Mapped[uuid.UUID] = mapped_column(UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"),
                                               index=True)
    programme: Mapped[str] = mapped_column(String(40))
    version: Mapped[str] = mapped_column(String(20))
    started_on: Mapped[date] = mapped_column(Date)
    status: Mapped[str] = mapped_column(String(12), default="active")  # active | finished | left
    done: Mapped[list] = mapped_column(JSONB, default=list)  # [{"day": 1, "on": "2026-12-08"}]
    finished_on: Mapped[date | None] = mapped_column(Date)
