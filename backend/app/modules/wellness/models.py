"""Wellness tables (blueprint §5): the reviewed activity catalogue, each
person's daily routine, practice sessions, feedback, saved sessions,
wind-down plan and nightly sleep rating.

Other modules reference activities by `activity_slug`, never by FK."""

import enum
import uuid
from datetime import date, datetime

from pgvector.sqlalchemy import Vector
from sqlalchemy import (
    Boolean,
    CheckConstraint,
    Date,
    DateTime,
    Enum,
    Float,
    ForeignKey,
    Integer,
    SmallInteger,
    String,
    Text,
    UniqueConstraint,
)
from sqlalchemy.dialects.postgresql import JSONB, UUID
from sqlalchemy.orm import Mapped, mapped_column

from app.core.config import settings
from app.core.db import Base, IdMixin


class ReviewStatus(str, enum.Enum):
    """Content workflow. Only `published` is ever served to members."""

    draft = "draft"
    in_review = "in_review"
    approved = "approved"
    published = "published"
    retired = "retired"


class Slot(str, enum.Enum):
    morning = "morning"
    midday = "midday"
    afternoon = "afternoon"
    evening = "evening"
    before_sleep = "before_sleep"


class Rating(str, enum.Enum):
    helpful = "helpful"
    not_helpful = "not_helpful"
    uncomfortable = "uncomfortable"
    made_worse = "made_worse"


class SleepRating(str, enum.Enum):
    restless = "restless"
    okay = "okay"
    rested = "rested"


class Activity(IdMixin, Base):
    """One reviewed practice. Metadata follows §5.5: owner, reviewer,
    evidence note, version, language, audience, contraindications and a
    review date on every record."""

    __tablename__ = "wellness_activities"

    slug: Mapped[str] = mapped_column(String(80), unique=True, index=True)
    title: Mapped[str] = mapped_column(String(160))
    category: Mapped[str] = mapped_column(String(30), index=True)  # yoga, meditation, breathing…
    formats: Mapped[list] = mapped_column(JSONB, default=list)  # audio | video | text | guided
    minutes: Mapped[int] = mapped_column(Integer)
    level: Mapped[str] = mapped_column(String(30), default="Beginner")
    intensity: Mapped[str] = mapped_column(String(20), default="low")
    description: Mapped[str] = mapped_column(Text, default="")
    reason: Mapped[str] = mapped_column(String(300), default="")  # approved "why" copy
    steps: Mapped[list] = mapped_column(JSONB, default=list)
    stages: Mapped[list] = mapped_column(JSONB, default=list)  # [{"title", "line"}]
    transcript: Mapped[str] = mapped_column(Text, default="")
    needs: Mapped[str] = mapped_column(String(300), default="")
    alternatives: Mapped[list] = mapped_column(JSONB, default=list)  # slugs
    tags: Mapped[list] = mapped_column(JSONB, default=list)
    stop_if: Mapped[str] = mapped_column(
        String(300), default="Stop if you feel pain, dizziness, breathlessness or more distressed."
    )
    contraindications: Mapped[list] = mapped_column(JSONB, default=list)
    chair_friendly: Mapped[bool] = mapped_column(Boolean, default=False)
    eyes_open: Mapped[bool] = mapped_column(Boolean, default=False)
    captions: Mapped[bool] = mapped_column(Boolean, default=False)
    breath_in: Mapped[int | None] = mapped_column(Integer)  # guided breathing pace, no holds
    breath_out: Mapped[int | None] = mapped_column(Integer)
    art: Mapped[str] = mapped_column(String(20), default="brand")  # cover gradient
    # Full image URL (Supabase Storage / CDN). Empty: media/covers/<slug>.*,
    # else the gradient.
    cover_url: Mapped[str | None] = mapped_column(String(500))
    icon: Mapped[str] = mapped_column(String(40), default="self_improvement")
    instructor: Mapped[str] = mapped_column(String(120), default="Mettafy practice team")

    # Governance (§5.5)
    review_status: Mapped[ReviewStatus] = mapped_column(
        Enum(ReviewStatus, name="wellness_review_status"), default=ReviewStatus.draft, index=True
    )
    reviewed_by: Mapped[str] = mapped_column(String(160), default="")
    reviewed_at: Mapped[date | None] = mapped_column(Date)
    review_date: Mapped[date | None] = mapped_column(Date)  # next review due
    owner: Mapped[str] = mapped_column(String(120), default="Mettafy content team")
    evidence_note: Mapped[str] = mapped_column(String(400), default="")
    version: Mapped[int] = mapped_column(Integer, default=1)
    language: Mapped[str] = mapped_column(String(10), default="en")
    audience: Mapped[str] = mapped_column(String(80), default="adults")

    # Semantic search: filled lazily in the background; null until then.
    embedding: Mapped[list[float] | None] = mapped_column(Vector(settings.embed_dim))


class Routine(IdMixin, Base):
    """A person's plan for one day. Created on first read."""

    __tablename__ = "wellness_routines"
    __table_args__ = (UniqueConstraint("user_id", "day", name="uq_wellness_routine_day"),)

    user_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), index=True
    )
    day: Mapped[date] = mapped_column(Date, index=True)
    # Minimum viable day: only `minimum_slot` is shown; the rest is kept.
    minimum_day: Mapped[bool] = mapped_column(Boolean, default=False)
    minimum_slot: Mapped[str | None] = mapped_column(String(20))


class RoutineItem(IdMixin, Base):
    __tablename__ = "wellness_routine_items"
    __table_args__ = (UniqueConstraint("routine_id", "slot", name="uq_wellness_routine_slot"),)

    routine_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("wellness_routines.id", ondelete="CASCADE"), index=True
    )
    user_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), index=True
    )
    slot: Mapped[Slot] = mapped_column(Enum(Slot, name="wellness_slot"))
    activity_slug: Mapped[str] = mapped_column(String(80), index=True)
    reason: Mapped[str] = mapped_column(String(300), default="")
    chosen_by: Mapped[str] = mapped_column(String(20), default="planner")  # planner | person | swap
    done: Mapped[bool] = mapped_column(Boolean, default=False)
    skipped: Mapped[bool] = mapped_column(Boolean, default=False)
    done_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))


class PracticeSession(IdMixin, Base):
    """One time someone opened a practice. Stopping early is never a
    failure: `count_it` decides whether it counts toward practice minutes."""

    __tablename__ = "wellness_sessions"
    __table_args__ = (
        CheckConstraint("mood_before BETWEEN 1 AND 5", name="ck_wellness_sessions_mood_before"),
        CheckConstraint("mood_after BETWEEN 1 AND 5", name="ck_wellness_sessions_mood_after"),
    )

    user_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), index=True
    )
    activity_slug: Mapped[str] = mapped_column(String(80), index=True)
    started_at: Mapped[datetime] = mapped_column(DateTime(timezone=True))
    ended_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    day: Mapped[date] = mapped_column(Date, index=True)  # the person's local day
    seconds: Mapped[int] = mapped_column(Integer, default=0)
    completed: Mapped[bool] = mapped_column(Boolean, default=False)
    count_it: Mapped[bool] = mapped_column(Boolean, default=False)
    # How the person felt before and after (1 rough … 5 great); optional, never required.
    mood_before: Mapped[int | None] = mapped_column(SmallInteger)
    mood_after: Mapped[int | None] = mapped_column(SmallInteger)


class Feedback(IdMixin, Base):
    """How a practice felt. `uncomfortable` and `made_worse` stop it being
    suggested to this person (§5.5)."""

    __tablename__ = "wellness_feedback"

    user_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), index=True
    )
    activity_slug: Mapped[str] = mapped_column(String(80), index=True)
    session_id: Mapped[uuid.UUID | None] = mapped_column(
        UUID(as_uuid=True), ForeignKey("wellness_sessions.id", ondelete="SET NULL")
    )
    rating: Mapped[Rating] = mapped_column(Enum(Rating, name="wellness_rating"))


class SavedActivity(IdMixin, Base):
    __tablename__ = "wellness_saved"
    __table_args__ = (UniqueConstraint("user_id", "activity_slug", name="uq_wellness_saved"),)

    user_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), index=True
    )
    activity_slug: Mapped[str] = mapped_column(String(80))


class WindDownPlan(IdMixin, Base):
    __tablename__ = "wellness_wind_down"

    user_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), unique=True
    )
    start: Mapped[str] = mapped_column(String(5), default="22:15")  # HH:MM, local
    lights_out: Mapped[str] = mapped_column(String(5), default="22:45")
    minutes: Mapped[int] = mapped_column(Integer, default=20)
    steps: Mapped[list] = mapped_column(JSONB, default=list)
    enabled: Mapped[bool] = mapped_column(Boolean, default=True)
    checks: Mapped[list] = mapped_column(JSONB, default=list)  # ticks for checks_day
    checks_day: Mapped[date | None] = mapped_column(Date)


class SleepEntry(IdMixin, Base):
    """How a night felt, rated the next morning. Not a sleep measurement."""

    __tablename__ = "wellness_sleep"
    __table_args__ = (UniqueConstraint("user_id", "night", name="uq_wellness_sleep_night"),)

    user_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), index=True
    )
    night: Mapped[date] = mapped_column(Date)
    rating: Mapped[SleepRating] = mapped_column(Enum(SleepRating, name="wellness_sleep_rating"))
    hours: Mapped[float | None] = mapped_column(Float)
