"""Tables of the multimodal assessment engine (docs/ASSESSMENT_ENGINE.md).

A *pathway* is a versioned blueprint (stages → tasks → rules). A *run* is one
person going through one pathway version: its tasks, the adaptive decisions
taken (with the rule version), recordings, processing jobs and the integrated
report. Questionnaire tasks reuse the existing sessions and results
(`assessment_sessions`, `assessment_results`), so history and trends stay in
one place. Stimuli come from the media library, by exact version."""

import uuid
from datetime import datetime

from sqlalchemy import BigInteger, Boolean, DateTime, ForeignKey, Index, Integer, String, Text, UniqueConstraint, text
from sqlalchemy.dialects.postgresql import JSONB, UUID
from sqlalchemy.orm import Mapped, mapped_column

from app.core.db import Base, IdMixin, utcnow


def _user_fk(nullable: bool = False, index: bool = True):
    return mapped_column(UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), nullable=nullable,
                         index=index)


# ── Configuration ───────────────────────────────────────────────────────────
class AssessmentPathway(IdMixin, Base):
    """One version of a pathway blueprint. Published versions are immutable:
    a change is a new version. `blueprint` is validated by
    pathways.Blueprint before it is stored."""

    __tablename__ = "assessment_pathways"
    __table_args__ = (
        UniqueConstraint("pathway_id", "version", name="uq_assessment_pathway_version"),
        Index("uq_assessment_pathway_published", "pathway_id", unique=True,
              postgresql_where=text("status = 'published'")),
    )

    pathway_id: Mapped[str] = mapped_column(String(60), index=True)
    version: Mapped[str] = mapped_column(String(20))
    status: Mapped[str] = mapped_column(String(20), default="draft")  # draft | published | retired
    blueprint: Mapped[dict] = mapped_column(JSONB)
    checksum: Mapped[str] = mapped_column(String(64))
    origin: Mapped[str] = mapped_column(String(20), default="builtin")  # builtin | admin
    # Clinical governance: a named reviewer approves the protocol and rules.
    clinical_approved_by: Mapped[str | None] = mapped_column(String(200))
    clinical_approved_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    clinical_notes: Mapped[str] = mapped_column(Text, default="")
    published_by: Mapped[uuid.UUID | None] = mapped_column(UUID(as_uuid=True), ForeignKey("users.id",
                                                                                          ondelete="SET NULL"))
    published_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    retired_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))


class AssessmentReviewer(IdMixin, Base):
    """Staff allowed to give clinical approval (pathways, rules, media used in
    clinical tasks). Granted by an admin; the name and role are recorded on
    every approval."""

    __tablename__ = "assessment_reviewers"

    user_id: Mapped[uuid.UUID] = mapped_column(UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"),
                                               unique=True)
    display_name: Mapped[str] = mapped_column(String(200))  # "Dr A. B., Clinical Psychologist"
    qualification: Mapped[str] = mapped_column(String(200), default="")
    active: Mapped[bool] = mapped_column(Boolean, default=True)
    granted_by: Mapped[uuid.UUID | None] = mapped_column(UUID(as_uuid=True), ForeignKey("users.id",
                                                                                        ondelete="SET NULL"))


# ── Runs ────────────────────────────────────────────────────────────────────
class AssessmentRun(IdMixin, Base):
    """One person's pass through one pathway version (the "session" of the
    engine). State machine in orchestrator.STATES."""

    __tablename__ = "assessment_runs"

    user_id: Mapped[uuid.UUID] = _user_fk()
    pathway_id: Mapped[str] = mapped_column(String(60), index=True)
    pathway_version: Mapped[str] = mapped_column(String(20))
    pathway_row_id: Mapped[uuid.UUID] = mapped_column(UUID(as_uuid=True),
                                                      ForeignKey("assessment_pathways.id", ondelete="RESTRICT"))
    mode: Mapped[str] = mapped_column(String(20), default="standard")  # quick | standard | comprehensive
    state: Mapped[str] = mapped_column(String(30), default="created", index=True)
    rules_version: Mapped[str] = mapped_column(String(20))
    current_task: Mapped[str | None] = mapped_column(String(60))
    language: Mapped[str] = mapped_column(String(10), default="en")
    # {"screening_ack": true, "processing": true, "audio": bool, "video": bool,
    #  "keep_recordings": bool, "at": iso}
    consents: Mapped[dict] = mapped_column(JSONB, default=dict)
    # {"microphone": "available"|"denied"|"unsupported"|"declined", "camera": …,
    #  "speaker": …}
    modalities: Mapped[dict] = mapped_column(JSONB, default=dict)
    # Platform, input type, screen size, measured tap latency: quality only.
    device: Mapped[dict] = mapped_column(JSONB, default=dict)
    safety_flag: Mapped[bool] = mapped_column(Boolean, default=False)
    # Set by a "require_review" rule: the run ends in REQUIRES_CLINICAL_REVIEW.
    review_required: Mapped[bool] = mapped_column(Boolean, default=False)
    # Clinician-assisted runs: who assigned it, which tasks, who reviewed it.
    assigned_by: Mapped[uuid.UUID | None] = mapped_column(UUID(as_uuid=True), ForeignKey("users.id",
                                                                                         ondelete="SET NULL"))
    task_filter: Mapped[list | None] = mapped_column(JSONB)
    reviewed_by: Mapped[uuid.UUID | None] = mapped_column(UUID(as_uuid=True), ForeignKey("users.id",
                                                                                         ondelete="SET NULL"))
    reviewed_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    entitlement: Mapped[str] = mapped_column(String(20), default="free")  # what unlocked it; never scoring
    started_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    paused_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    completed_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    last_activity_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow)


class AssessmentRunTask(IdMixin, Base):
    """One task of a run. Results are stored per task and never merged into a
    combined clinical score."""

    __tablename__ = "assessment_run_tasks"
    __table_args__ = (UniqueConstraint("run_id", "task_key", name="uq_assessment_run_task"),)

    run_id: Mapped[uuid.UUID] = mapped_column(UUID(as_uuid=True),
                                              ForeignKey("assessment_runs.id", ondelete="CASCADE"), index=True)
    task_key: Mapped[str] = mapped_column(String(60))
    kind: Mapped[str] = mapped_column(String(40))  # questionnaire | visual_attention | … (tasks.KINDS)
    modality: Mapped[str] = mapped_column(String(20))  # questionnaire | visual | audio | audiovisual | self_report
    layer: Mapped[str] = mapped_column(String(20))  # screening | cognitive | exploratory | self_report
    stage: Mapped[str] = mapped_column(String(60))
    position: Mapped[int] = mapped_column(Integer)
    required: Mapped[bool] = mapped_column(Boolean, default=True)
    # pending | active | completed | skipped | unavailable | failed | processing
    status: Mapped[str] = mapped_column(String(20), default="pending")
    reason: Mapped[str | None] = mapped_column(String(60))  # why skipped / unavailable / failed
    attempts: Mapped[int] = mapped_column(Integer, default=0)
    instrument_id: Mapped[str | None] = mapped_column(String(40))
    assessment_session_id: Mapped[uuid.UUID | None] = mapped_column(UUID(as_uuid=True))
    result_id: Mapped[uuid.UUID | None] = mapped_column(
        UUID(as_uuid=True), ForeignKey("assessment_results.id", ondelete="SET NULL"))
    # Exactly what was shown: generator, version, seed, media version ids.
    stimulus: Mapped[dict] = mapped_column(JSONB, default=dict)
    events: Mapped[list] = mapped_column(JSONB, default=list)  # raw trial events (bounded)
    metrics: Mapped[dict] = mapped_column(JSONB, default=dict)  # deterministic task metrics
    quality: Mapped[dict] = mapped_column(JSONB, default=dict)  # {"ok": bool, "issues": [...]}
    scoring_version: Mapped[str | None] = mapped_column(String(20))
    started_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    completed_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))


class AssessmentDecision(IdMixin, Base):
    """Audit trail of every adaptive decision: which rule (and version) fired,
    on which inputs, with what effect."""

    __tablename__ = "assessment_decisions"

    run_id: Mapped[uuid.UUID] = mapped_column(UUID(as_uuid=True),
                                              ForeignKey("assessment_runs.id", ondelete="CASCADE"), index=True)
    rule_id: Mapped[str] = mapped_column(String(60))
    rules_version: Mapped[str] = mapped_column(String(20))
    task_key: Mapped[str | None] = mapped_column(String(60))
    action: Mapped[str] = mapped_column(String(30))  # skip | offer | include | retry | safety | state
    inputs: Mapped[dict] = mapped_column(JSONB, default=dict)  # no free text, no answers


class AssessmentRecording(IdMixin, Base):
    """A person's audio or video for one task. The bytes live in private
    object storage (app/core/storage.py), never in the database. Deleted
    once processed unless kept; kept ones expire."""

    __tablename__ = "assessment_recordings"

    user_id: Mapped[uuid.UUID] = _user_fk()
    run_id: Mapped[uuid.UUID] = mapped_column(UUID(as_uuid=True),
                                              ForeignKey("assessment_runs.id", ondelete="CASCADE"), index=True)
    task_id: Mapped[uuid.UUID] = mapped_column(UUID(as_uuid=True),
                                               ForeignKey("assessment_run_tasks.id", ondelete="CASCADE"))
    kind: Mapped[str] = mapped_column(String(10))  # audio | video
    content_type: Mapped[str] = mapped_column(String(60))
    provider: Mapped[str | None] = mapped_column(String(20))
    storage_key: Mapped[str | None] = mapped_column(String(260))
    resource_type: Mapped[str] = mapped_column(String(10), default="raw")
    fmt: Mapped[str] = mapped_column(String(10), default="")
    size_bytes: Mapped[int] = mapped_column(BigInteger, default=0)
    sha256: Mapped[str] = mapped_column(String(64), default="")
    seconds: Mapped[float | None] = mapped_column()
    # uploaded | processing | processed | failed
    status: Mapped[str] = mapped_column(String(20), default="uploaded")
    keep: Mapped[bool] = mapped_column(Boolean, default=False)
    keep_until: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    deleted_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    delete_reason: Mapped[str | None] = mapped_column(String(30))  # processed | person | expired | account
    # For a speech task: the transcript is kept only for the person (never
    # shown to staff) and deleted with the recording unless kept.
    transcript: Mapped[str | None] = mapped_column(Text)


class AssessmentJob(IdMixin, Base):
    """Background processing (feature extraction, report). Claimed with
    SELECT … FOR UPDATE SKIP LOCKED, retried with back-off, dead after
    `max_attempts`."""

    __tablename__ = "assessment_jobs"
    __table_args__ = (Index("ix_assessment_jobs_due", "status", "run_after"),)

    kind: Mapped[str] = mapped_column(String(30))  # process_recording | build_report
    ref_id: Mapped[uuid.UUID] = mapped_column(UUID(as_uuid=True), index=True)
    status: Mapped[str] = mapped_column(String(20), default="queued")  # queued | running | done | dead
    attempts: Mapped[int] = mapped_column(Integer, default=0)
    max_attempts: Mapped[int] = mapped_column(Integer, default=3)
    run_after: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow)
    locked_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    finished_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    last_error: Mapped[str | None] = mapped_column(String(300))  # error class + short reason, no content


class AssessmentReport(IdMixin, Base):
    """The integrated report of a run. `body` is built deterministically from
    stored results; `narrative` is optional AI wording around it (labelled
    AI, validated against a schema, never containing numbers of its own)."""

    __tablename__ = "assessment_reports"

    run_id: Mapped[uuid.UUID] = mapped_column(UUID(as_uuid=True),
                                              ForeignKey("assessment_runs.id", ondelete="CASCADE"), unique=True)
    user_id: Mapped[uuid.UUID] = _user_fk()
    report_version: Mapped[str] = mapped_column(String(20))
    body: Mapped[dict] = mapped_column(JSONB, default=dict)
    narrative: Mapped[dict | None] = mapped_column(JSONB)
    narrative_model: Mapped[str | None] = mapped_column(String(60))
    requires_review: Mapped[bool] = mapped_column(Boolean, default=False)


# ── Media library ───────────────────────────────────────────────────────────
class AssessmentMediaAsset(IdMixin, Base):
    """A reusable stimulus (image, sound, video, interview prompt) with its
    provenance and licence. Only approved assets with a cleared licence may
    be published in a collection."""

    __tablename__ = "assessment_media_assets"

    key: Mapped[str] = mapped_column(String(80), unique=True)  # tone-low, face-set-a-01 …
    name: Mapped[str] = mapped_column(String(200))
    category: Mapped[str] = mapped_column(String(30))  # media.CATEGORIES
    media_type: Mapped[str] = mapped_column(String(10))  # image | audio | video | text | model
    language: Mapped[str | None] = mapped_column(String(10))
    # Provenance and licence (the media provenance register).
    source_kind: Mapped[str] = mapped_column(String(20))  # original | licensed
    source_name: Mapped[str] = mapped_column(String(200))
    source_url: Mapped[str] = mapped_column(String(500), default="")
    licence_type: Mapped[str] = mapped_column(String(120))
    commercial_use: Mapped[bool] = mapped_column(Boolean, default=False)
    redistribution: Mapped[bool] = mapped_column(Boolean, default=False)
    derivatives: Mapped[bool] = mapped_column(Boolean, default=False)
    attribution: Mapped[str] = mapped_column(Text, default="")
    consent_reference: Mapped[str] = mapped_column(String(200), default="")  # people shown, model releases
    restrictions: Mapped[str] = mapped_column(Text, default="")
    licence_cleared_by: Mapped[str | None] = mapped_column(String(200))
    licence_cleared_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    # draft | approved | rejected | retired
    status: Mapped[str] = mapped_column(String(20), default="draft")
    approved_by: Mapped[uuid.UUID | None] = mapped_column(UUID(as_uuid=True), ForeignKey("users.id",
                                                                                         ondelete="SET NULL"))
    approved_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    meta: Mapped[dict] = mapped_column(JSONB, default=dict)  # e.g. {"label": "happy"}, {"hz": 440}


class AssessmentMediaVersion(IdMixin, Base):
    """An immutable file of an asset. A replaced file is a new version; old
    versions stay readable so past runs can be reproduced."""

    __tablename__ = "assessment_media_versions"
    __table_args__ = (UniqueConstraint("asset_id", "version", name="uq_assessment_media_version"),)

    asset_id: Mapped[uuid.UUID] = mapped_column(UUID(as_uuid=True),
                                                ForeignKey("assessment_media_assets.id", ondelete="RESTRICT"),
                                                index=True)
    version: Mapped[int] = mapped_column(Integer)
    content_type: Mapped[str] = mapped_column(String(60))
    provider: Mapped[str] = mapped_column(String(20))
    storage_key: Mapped[str] = mapped_column(String(260))
    resource_type: Mapped[str] = mapped_column(String(10), default="raw")
    fmt: Mapped[str] = mapped_column(String(10), default="")
    size_bytes: Mapped[int] = mapped_column(BigInteger)
    sha256: Mapped[str] = mapped_column(String(64))
    notes: Mapped[str] = mapped_column(Text, default="")
    created_by: Mapped[uuid.UUID | None] = mapped_column(UUID(as_uuid=True), ForeignKey("users.id",
                                                                                        ondelete="SET NULL"))


class AssessmentMediaCollection(IdMixin, Base):
    """A versioned stimulus set (e.g. "auditory-tones" v1) that a blueprint
    task references by key and version. Published collections are
    immutable: `items` lists exact media version ids."""

    __tablename__ = "assessment_media_collections"
    __table_args__ = (
        UniqueConstraint("key", "version", name="uq_assessment_media_collection"),
        Index("uq_assessment_media_collection_published", "key", unique=True,
              postgresql_where=text("status = 'published'")),
    )

    key: Mapped[str] = mapped_column(String(80), index=True)
    version: Mapped[int] = mapped_column(Integer)
    name: Mapped[str] = mapped_column(String(200))
    purpose: Mapped[str] = mapped_column(String(60))  # auditory_attention | emotion_recognition | picture_description
    status: Mapped[str] = mapped_column(String(20), default="draft")  # draft | published | retired
    items: Mapped[list] = mapped_column(JSONB, default=list)  # [{"version_id": "...", "role": "target"}]
    published_by: Mapped[uuid.UUID | None] = mapped_column(UUID(as_uuid=True), ForeignKey("users.id",
                                                                                          ondelete="SET NULL"))
    published_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))


class AssessmentMediaUsage(IdMixin, Base):
    """Which exact stimulus versions a run task showed."""

    __tablename__ = "assessment_media_usage"

    task_id: Mapped[uuid.UUID] = mapped_column(UUID(as_uuid=True),
                                               ForeignKey("assessment_run_tasks.id", ondelete="CASCADE"), index=True)
    version_id: Mapped[uuid.UUID] = mapped_column(UUID(as_uuid=True),
                                                  ForeignKey("assessment_media_versions.id", ondelete="RESTRICT"),
                                                  index=True)
    collection_key: Mapped[str] = mapped_column(String(80))
    collection_version: Mapped[int] = mapped_column(Integer)
