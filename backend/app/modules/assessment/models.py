"""Assessment tables. Instruments (structure, scoring, values) live in code
(registry.py) and are referenced by their stable `instrument_id`; their
approved question wording lives in `assessment_wording`."""

import uuid
from datetime import datetime

from sqlalchemy import Boolean, DateTime, ForeignKey, Index, Integer, String, Text, UniqueConstraint, text
from sqlalchemy.dialects.postgresql import JSONB, UUID
from sqlalchemy.orm import Mapped, mapped_column

from app.core.db import Base, IdMixin, utcnow


class AssessmentSession(IdMixin, Base):
    """An unfinished check. One in progress per person and instrument;
    answers are kept for 7 days. Removed when discarded or finished."""

    __tablename__ = "assessment_sessions"
    __table_args__ = (
        Index("uq_assessment_session_open", "user_id", "instrument_id", unique=True,
              postgresql_where=text("status = 'in_progress'")),
    )

    user_id: Mapped[uuid.UUID] = mapped_column(UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"),
                                               index=True)
    instrument_id: Mapped[str] = mapped_column(String(40), index=True)
    instrument_version: Mapped[str] = mapped_column(String(40))
    status: Mapped[str] = mapped_column(String(20), default="in_progress")  # in_progress | completed
    answers: Mapped[dict] = mapped_column(JSONB, default=dict)  # {"<item index>": value}
    skipped: Mapped[list] = mapped_column(JSONB, default=list)  # [item index, …]
    position: Mapped[int] = mapped_column(Integer, default=0)
    # Ticks from the details screen: screening_ack, processing, share.
    consents: Mapped[dict] = mapped_column(JSONB, default=dict)
    safety_flag: Mapped[bool] = mapped_column(Boolean, default=False)
    # Language of the approved wording shown when the check started.
    language: Mapped[str] = mapped_column(String(10), default="en", server_default="en")
    last_activity_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow)


class AssessmentResult(IdMixin, Base):
    """A scored result (blueprint Appendix B). Raw answers, skipped items,
    score, versions and flags are stored separately from any wording."""

    __tablename__ = "assessment_results"

    user_id: Mapped[uuid.UUID] = mapped_column(UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"),
                                               index=True)
    session_id: Mapped[uuid.UUID | None] = mapped_column(
        UUID(as_uuid=True), ForeignKey("assessment_sessions.id", ondelete="SET NULL"))
    instrument_id: Mapped[str] = mapped_column(String(40), index=True)
    instrument_version: Mapped[str] = mapped_column(String(40))
    scoring_version: Mapped[str] = mapped_column(String(20))
    interpretation_version: Mapped[str] = mapped_column(String(20))
    language: Mapped[str] = mapped_column(String(10), default="en")
    raw_responses: Mapped[dict] = mapped_column(JSONB, default=dict)
    skipped_items: Mapped[list] = mapped_column(JSONB, default=list)
    answered: Mapped[int] = mapped_column(Integer)
    question_count: Mapped[int] = mapped_column(Integer)
    score: Mapped[int | None] = mapped_column(Integer)
    min_score: Mapped[int] = mapped_column(Integer, default=0)
    max_score: Mapped[int | None] = mapped_column(Integer)
    band: Mapped[str | None] = mapped_column(String(20))
    domains: Mapped[list] = mapped_column(JSONB, default=list)  # per-area bands (wellbeing)
    # The score in the instrument's published form: {value, min, max, unit}
    # with unit total | mean | percent | count. Null on results scored before
    # scoring versions that report it.
    reported: Mapped[dict | None] = mapped_column(JSONB)
    # Screening criteria met (rule-scored checks), or "gate_closed".
    criteria: Mapped[list] = mapped_column(JSONB, default=list, server_default=text("'[]'::jsonb"))
    review_recommended: Mapped[bool] = mapped_column(Boolean, default=False)
    safety_flag: Mapped[bool] = mapped_column(Boolean, default=False)
    outcome: Mapped[str] = mapped_column(String(20))  # typical | mild | elevated | review
    flags: Mapped[list] = mapped_column(JSONB, default=list)
    review_status: Mapped[str] = mapped_column(String(40), default="screening_result_not_diagnosis")
    # Reminder job (jobs.py): each sent at most once per result.
    recheck_reminded_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    safety_followup_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    completed_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow, index=True)


class AssessmentShare(IdMixin, Base):
    """The person chose to share a result with a professional (or, when
    `professional_id` is null, with whoever their active care grant covers).
    The care module reads these through `service.shared_results_for`."""

    __tablename__ = "assessment_shares"

    user_id: Mapped[uuid.UUID] = mapped_column(UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"),
                                               index=True)
    result_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("assessment_results.id", ondelete="CASCADE"), index=True)
    professional_id: Mapped[uuid.UUID | None] = mapped_column(
        UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), index=True)
    active: Mapped[bool] = mapped_column(Boolean, default=True)
    source: Mapped[str] = mapped_column(String(20), default="result")  # result | intro
    revoked_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))


class AssessmentWording(IdMixin, Base):
    """The approved wording of one check in one language, for one instrument
    version: stem, items and option labels, in registry order. Structure,
    values and scoring always come from the registry; a row that does not
    match it is refused when loaded (wording.parse).

    A row only counts toward release once a named person has compared it
    with the rights holder's official form (`verified_by`, `verified_at`).
    Changing the text clears that. Managed with
    `python -m app.modules.assessment.wording_admin`."""

    __tablename__ = "assessment_wording"
    __table_args__ = (
        UniqueConstraint("instrument_id", "language", "instrument_version", name="uq_assessment_wording"),
    )

    instrument_id: Mapped[str] = mapped_column(String(40), index=True)
    language: Mapped[str] = mapped_column(String(10))
    instrument_version: Mapped[str] = mapped_column(String(40))
    # Where the text comes from (form, edition, URL) and how it was checked.
    source: Mapped[str] = mapped_column(Text)
    attribution: Mapped[str] = mapped_column(Text, default="")
    stem: Mapped[str | None] = mapped_column(Text)
    items: Mapped[list] = mapped_column(JSONB)  # one string per registry item
    scale: Mapped[list | None] = mapped_column(JSONB)  # labels of the shared scale, in registry order
    item_options: Mapped[dict] = mapped_column(JSONB, default=dict)  # {"<item index>": [labels]}
    notes: Mapped[str] = mapped_column(Text, default="")
    verified_by: Mapped[str | None] = mapped_column(String(200))
    verified_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))


# The multimodal engine's tables (pathways, runs, media library) live in
# engine_models.py; importing them here registers them with the module.
from .engine_models import (  # noqa: E402,F401
    AssessmentDecision,
    AssessmentJob,
    AssessmentMediaAsset,
    AssessmentMediaCollection,
    AssessmentMediaUsage,
    AssessmentMediaVersion,
    AssessmentPathway,
    AssessmentRecording,
    AssessmentReport,
    AssessmentReviewer,
    AssessmentRun,
    AssessmentRunTask,
)
