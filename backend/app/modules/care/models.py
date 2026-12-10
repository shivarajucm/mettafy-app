"""Human care (blueprint §10.3): professional profiles, availability,
appointments, per-appointment sharing grants, feedback, clinician-authored
care plans and secure messages. Other modules reference these rows only
through `app.modules.care.service`."""

import uuid
from datetime import date, datetime

from sqlalchemy import (
    Boolean,
    Date,
    DateTime,
    Float,
    ForeignKey,
    Integer,
    String,
    Text,
    UniqueConstraint,
)
from sqlalchemy.dialects.postgresql import JSONB, UUID
from sqlalchemy.orm import Mapped, mapped_column

from app.core.db import Base, IdMixin


def _user_fk(**kw):
    return mapped_column(UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), index=True, **kw)


class ProfessionalProfile(IdMixin, Base):
    """Public, verified profile of a user with role professional."""

    __tablename__ = "care_professional_profiles"

    user_id: Mapped[uuid.UUID] = _user_fk(unique=True)
    slug: Mapped[str] = mapped_column(String(80), unique=True, index=True)
    # psychiatrist | clinical_psychologist | counselling_psychologist | counsellor
    kind: Mapped[str] = mapped_column(String(40))
    credentials: Mapped[str] = mapped_column(String(160), default="")
    registration: Mapped[str] = mapped_column(String(160), default="")
    verified: Mapped[bool] = mapped_column(Boolean, default=False)
    verified_on: Mapped[date | None] = mapped_column(Date)
    languages: Mapped[list] = mapped_column(JSONB, default=list)
    modes: Mapped[list] = mapped_column(JSONB, default=list)  # video | audio | in_person | chat
    fees: Mapped[dict] = mapped_column(JSONB, default=dict)  # mode -> INR
    fee_inr: Mapped[int] = mapped_column(Integer, default=1500)  # headline fee
    bio: Mapped[str] = mapped_column(Text, default="")
    city: Mapped[str] = mapped_column(String(80), default="")
    gender: Mapped[str | None] = mapped_column(String(10))  # woman | man | None
    focus: Mapped[list] = mapped_column(JSONB, default=list)
    experience_years: Mapped[int] = mapped_column(Integer, default=0)
    session_minutes: Mapped[int] = mapped_column(Integer, default=50)
    buffer_minutes: Mapped[int] = mapped_column(Integer, default=10)
    notice_hours: Mapped[int] = mapped_column(Integer, default=12)
    window_weeks: Mapped[int] = mapped_column(Integer, default=6)
    rating: Mapped[float | None] = mapped_column(Float)
    reviews: Mapped[int] = mapped_column(Integer, default=0)
    # Session types offered: [{type, fee_inr, modes, enabled}]
    offerings: Mapped[list] = mapped_column(JSONB, default=list)
    # Credential documents: [{name, issuer, reference, status, checked_on, expires_on}]
    credential_docs: Mapped[list] = mapped_column(JSONB, default=list)
    prefs: Mapped[dict] = mapped_column(JSONB, default=dict)


class AvailabilityRule(IdMixin, Base):
    """Weekly working range in IST. weekday 0 = Monday."""

    __tablename__ = "care_availability_rules"

    professional_id: Mapped[uuid.UUID] = _user_fk()
    weekday: Mapped[int] = mapped_column(Integer)
    start_min: Mapped[int] = mapped_column(Integer)
    end_min: Mapped[int] = mapped_column(Integer)


class AvailabilityException(IdMixin, Base):
    """A day (or part of one) that is not bookable."""

    __tablename__ = "care_availability_exceptions"

    professional_id: Mapped[uuid.UUID] = _user_fk()
    day: Mapped[date] = mapped_column(Date, index=True)
    start_min: Mapped[int | None] = mapped_column(Integer)  # None = all day
    end_min: Mapped[int | None] = mapped_column(Integer)
    reason: Mapped[str] = mapped_column(String(120), default="")


class Relationship(IdMixin, Base):
    """A care relationship between a member and a professional. Created on
    the first booking; holds the message thread."""

    __tablename__ = "care_relationships"
    __table_args__ = (UniqueConstraint("professional_id", "client_id"),)

    professional_id: Mapped[uuid.UUID] = _user_fk()
    client_id: Mapped[uuid.UUID] = _user_fk()
    reason: Mapped[str] = mapped_column(Text, default="")  # client's own words
    # When the professional last opened the client's shared record.
    pro_viewed_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))


class Appointment(IdMixin, Base):
    __tablename__ = "care_appointments"

    code: Mapped[str] = mapped_column(String(20), unique=True, index=True)  # "apt-1042"
    client_id: Mapped[uuid.UUID] = _user_fk()
    professional_id: Mapped[uuid.UUID] = _user_fk()
    start: Mapped[datetime] = mapped_column(DateTime(timezone=True), index=True)
    minutes: Mapped[int] = mapped_column(Integer, default=50)
    mode: Mapped[str] = mapped_column(String(20), default="video")
    session_type: Mapped[str] = mapped_column(String(20), default="follow_up")
    fee_inr: Mapped[int] = mapped_column(Integer, default=0)
    # pending_payment | upcoming | completed | cancelled | no_show  ("live" is computed)
    status: Mapped[str] = mapped_column(String(20), default="pending_payment", index=True)
    # unpaid | pending | paid | failed | refunded  (no card data, ever)
    payment_state: Mapped[str] = mapped_column(String(20), default="unpaid")
    hold_expires_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    cancelled_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    cancelled_by: Mapped[str | None] = mapped_column(String(20))  # client | professional
    note: Mapped[str] = mapped_column(Text, default="")  # what the client wants to talk about
    # Moves made inside the 24-hour window (one is free).
    late_reschedules: Mapped[int] = mapped_column(Integer, default=0)
    # Price breakdown from billing at booking: list_fee, discount, member_pays,
    # platform_fee, professional_payout, mettafy_net (whole rupees). None = list fee.
    pricing: Mapped[dict | None] = mapped_column(JSONB, nullable=True)


class SharingGrant(IdMixin, Base):
    """What a member shares with a professional for one appointment."""

    __tablename__ = "care_sharing_grants"

    appointment_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("care_appointments.id", ondelete="CASCADE"), unique=True
    )
    client_id: Mapped[uuid.UUID] = _user_fk()
    professional_id: Mapped[uuid.UUID] = _user_fk()
    categories: Mapped[list] = mapped_column(JSONB, default=list)
    status: Mapped[str] = mapped_column(String(10), default="active")  # active | paused | ended
    expires_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    changed_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))


class Feedback(IdMixin, Base):
    __tablename__ = "care_feedback"

    appointment_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("care_appointments.id", ondelete="CASCADE"), unique=True
    )
    client_id: Mapped[uuid.UUID] = _user_fk()
    rating: Mapped[str] = mapped_column(String(20))  # helpful | mixed | not_helpful
    comment: Mapped[str] = mapped_column(Text, default="")
    concern: Mapped[bool] = mapped_column(Boolean, default=False)


class CarePlan(IdMixin, Base):
    """Authored by a clinician. The member reads it and ticks their own tasks."""

    __tablename__ = "care_plans"

    client_id: Mapped[uuid.UUID] = _user_fk()
    professional_id: Mapped[uuid.UUID] = _user_fk()
    title: Mapped[str] = mapped_column(String(160), default="Care plan")
    summary: Mapped[str] = mapped_column(Text, default="")
    focus: Mapped[list] = mapped_column(JSONB, default=list)
    between_sessions: Mapped[list] = mapped_column(JSONB, default=list)
    shared: Mapped[bool] = mapped_column(Boolean, default=False)
    review_on: Mapped[date | None] = mapped_column(Date)
    review_label: Mapped[str] = mapped_column(String(160), default="")


class CarePlanGoal(IdMixin, Base):
    __tablename__ = "care_plan_goals"

    plan_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("care_plans.id", ondelete="CASCADE"), index=True
    )
    title: Mapped[str] = mapped_column(String(200))
    measure: Mapped[str] = mapped_column(String(200), default="")
    progress: Mapped[float] = mapped_column(Float, default=0)
    position: Mapped[int] = mapped_column(Integer, default=0)


class CarePlanTask(IdMixin, Base):
    __tablename__ = "care_plan_tasks"

    plan_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("care_plans.id", ondelete="CASCADE"), index=True
    )
    title: Mapped[str] = mapped_column(String(200))
    owner: Mapped[str] = mapped_column(String(10), default="client")  # client | clinician
    due_label: Mapped[str] = mapped_column(String(80), default="")
    done: Mapped[bool] = mapped_column(Boolean, default=False)
    visible_to_client: Mapped[bool] = mapped_column(Boolean, default=True)
    route: Mapped[str | None] = mapped_column(String(120))
    position: Mapped[int] = mapped_column(Integer, default=0)


class Message(IdMixin, Base):
    """Secure message inside a care relationship. Part of the clinical record."""

    __tablename__ = "care_messages"

    relationship_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("care_relationships.id", ondelete="CASCADE"), index=True
    )
    sender_id: Mapped[uuid.UUID] = _user_fk()
    from_professional: Mapped[bool] = mapped_column(Boolean)
    body: Mapped[str] = mapped_column(Text)
    read_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
