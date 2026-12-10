"""Admin logic. Reads other modules' tables for counts and statuses only.

The three functions that change another module's row are kept together at
the bottom (`set_account_status`, `set_profile_verified`,
`set_activity_review`) so the owning modules can replace them with their own
service calls later."""

import importlib
import uuid
from datetime import date, datetime, timedelta
from typing import Any

from sqlalchemy import Date, cast, func, select, union
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.audit import AuditEntry
from app.core.db import utcnow
from app.modules.identity.models import AccountStatus, Role, User

from .models import AdminSetting, ProfessionalVerification, SafetyEventReview

# ── fixed vocabularies (reason categories, never free text) ─────────────────

SUSPEND_REASONS = {
    "policy_violation": "Breach of the terms of use",
    "security_concern": "Security concern on the account",
    "member_request": "The member asked for it",
    "legal_request": "Legal or regulatory request",
    "other": "Other (recorded in the case system)",
}
REACTIVATE_REASONS = {
    "review_complete": "Review complete, no further action",
    "member_request": "The member asked for it",
    "error_corrected": "Suspended in error",
}
REJECT_REASONS = {
    "credentials_unverifiable": "Credentials could not be verified",
    "registration_expired": "Registration has expired",
    "scope_mismatch": "Practice scope doesn't match the profile",
    "incomplete_documents": "Documents are incomplete",
    "other": "Other (recorded in the case system)",
}
CONTENT_REASONS = {
    "changes_requested": "Changes requested by the reviewer",
    "safety_concern": "Safety or contraindication concern",
    "evidence_outdated": "Evidence or source needs updating",
    "member_feedback": "Member feedback (made me feel worse)",
    "other": "Other (recorded in the review system)",
}
SAFETY_OUTCOMES = {
    "resources_sufficient": "Crisis resources were shown; no further step",
    "handed_to_crisis_line": "Handed off to a crisis line",
    "handed_to_professional": "Handed off to the person's professional",
    "escalated_clinical_lead": "Escalated to the clinical safety lead",
    "false_positive": "Screen triggered without risk language",
    "no_action_needed": "Reviewed, no action needed",
}

FLAGS = {
    "companion": "AI companion",
    "capture": "Voice and video check-ins",
    "booking": "Booking with professionals",
    "video_calls": "Video consultations",
}

K_MIN = 20
SUPPRESSED = "fewer than 20"
DELETION_DAYS_DEFAULT = 30

# Keys that could ever hold someone's own words. Audit meta must never carry
# them; this is a second line of defence.
_TEXT_KEYS = {"body", "text", "note", "notes", "comment", "message", "content", "transcript",
              "reason_text", "finding", "summary", "answer", "answers"}


# ── helpers ──────────────────────────────────────────────────────────────────


def _model(module: str, name: str, part: str = "models"):
    """Another module's class, or None when that module isn't there."""
    try:
        return getattr(importlib.import_module(f"app.modules.{module}.{part}"), name)
    except (ModuleNotFoundError, AttributeError):
        return None


def iso(v: datetime | date | None) -> str | None:
    return v.isoformat() if v else None


def k(n: int | None) -> dict:
    """k-anonymity: a group of fewer than 20 people is never reported."""
    n = int(n or 0)
    if n < K_MIN:
        return {"value": None, "suppressed": True, "display": SUPPRESSED}
    return {"value": n, "suppressed": False, "display": f"{n:,}"}


def mask_email(email: str) -> str:
    name, _, domain = email.partition("@")
    return f"{name[:2]}{'•' * max(1, min(6, len(name) - 2))}@{domain}"


def clean_meta(meta: dict | None) -> dict:
    out: dict = {}
    for key, v in (meta or {}).items():
        if key.lower() in _TEXT_KEYS:
            continue
        if isinstance(v, str) and len(v) > 80:
            continue
        if isinstance(v, (dict,)):
            continue
        out[key] = v
    return out


async def count(db: AsyncSession, model, *where) -> int:
    if model is None:
        return 0
    return int(await db.scalar(select(func.count()).select_from(model).where(*where)) or 0)


# ── settings / flags ─────────────────────────────────────────────────────────


async def flags(db: AsyncSession) -> dict[str, bool]:
    rows = (await db.execute(select(AdminSetting).where(AdminSetting.key.like("flag.%")))).scalars().all()
    have = {r.key[5:]: bool((r.value or {}).get("enabled", True)) for r in rows}
    return {key: have.get(key, True) for key in FLAGS}


async def set_flag(db: AsyncSession, key: str, enabled: bool, by: uuid.UUID) -> None:
    row = await db.scalar(select(AdminSetting).where(AdminSetting.key == f"flag.{key}"))
    if row is None:
        row = AdminSetting(key=f"flag.{key}")
        db.add(row)
    row.value = {"enabled": enabled}
    row.updated_by = by


# ── people ───────────────────────────────────────────────────────────────────


def last_sign_in_q(user_id_col):
    return (
        select(func.max(AuditEntry.at))
        .where(AuditEntry.actor_id == user_id_col, AuditEntry.action == "auth.signed_in")
        .scalar_subquery()
    )


async def active_people(db: AsyncSession, since: datetime, until: datetime | None = None) -> int:
    """Members with any recorded activity in the window: an audited action,
    a check-in or a practice session."""
    until = until or utcnow()
    parts = [
        select(AuditEntry.actor_id.label("uid")).where(
            AuditEntry.actor_role == "consumer", AuditEntry.at >= since, AuditEntry.at < until,
            AuditEntry.actor_id.is_not(None)),
    ]
    checkin = _model("checkins", "CheckIn")
    if checkin is not None:
        parts.append(select(checkin.user_id.label("uid")).where(checkin.created_at >= since,
                                                                checkin.created_at < until))
    session = _model("wellness", "PracticeSession")
    if session is not None:
        parts.append(select(session.user_id.label("uid")).where(session.started_at >= since,
                                                                session.started_at < until))
    u = union(*parts).subquery()
    return int(await db.scalar(select(func.count(func.distinct(u.c.uid)))) or 0)


async def record_counts(db: AsyncSession, u: User) -> list[dict]:
    """How many records a person has per category. Counts only."""
    uid = u.id
    specs: list[tuple[str, str, str, str, Any]] = [
        ("check_ins", "Check-ins", "checkins", "CheckIn", lambda m: [m.user_id == uid]),
        ("practice_sessions", "Practice sessions", "wellness", "PracticeSession", lambda m: [m.user_id == uid]),
        ("screenings", "Screening results", "assessment", "AssessmentResult", lambda m: [m.user_id == uid]),
        ("conversations", "Companion conversations", "companion", "Conversation", lambda m: [m.user_id == uid]),
        ("captures", "Voice or video check-ins", "capture", "CaptureCheckIn", lambda m: [m.user_id == uid]),
        ("appointments", "Appointments", "care", "Appointment",
         lambda m: [(m.client_id == uid) | (m.professional_id == uid)]),
        ("safety_events", "Safety events", "safety", "SafetyEvent", lambda m: [m.user_id == uid]),
        ("data_exports", "Data exports", "privacy", "DataExport", lambda m: [m.user_id == uid]),
    ]
    if u.role == Role.professional:
        specs.append(("encounter_notes", "Encounter notes written", "professional", "EncounterNote",
                      lambda m: [m.professional_id == uid]))
    out = []
    for key, label, module, name, where in specs:
        m = _model(module, name)
        if m is None:
            continue
        out.append({"key": key, "label": label, "count": await count(db, m, *where(m))})
    return out


def user_row(u: User, last_sign_in: datetime | None) -> dict:
    return {
        "id": str(u.id),
        "name": u.full_name or u.first_name or "",
        "initials": u.initials,
        "email_masked": mask_email(u.email),
        "role": u.role.value,
        "status": u.status.value,
        "joined": iso(u.created_at),
        "last_sign_in": iso(last_sign_in),
        "mfa": bool(u.mfa_enabled),
        "onboarded": bool(u.onboarded),
    }


# ── professionals ────────────────────────────────────────────────────────────


def verification_status(profile, v: ProfessionalVerification | None) -> str:
    if v is not None:
        return v.status
    return "verified" if profile is not None and profile.verified else "pending"


async def professionals(db: AsyncSession) -> list[tuple[User, Any, ProfessionalVerification | None]]:
    Profile = _model("care", "ProfessionalProfile")
    users = (await db.execute(select(User).where(User.role == Role.professional)
                              .order_by(User.created_at.desc()))).scalars().all()
    ids = [u.id for u in users]
    profiles = {}
    if Profile is not None and ids:
        profiles = {p.user_id: p for p in (await db.execute(
            select(Profile).where(Profile.user_id.in_(ids)))).scalars().all()}
    decisions = {}
    if ids:
        decisions = {v.user_id: v for v in (await db.execute(
            select(ProfessionalVerification).where(ProfessionalVerification.user_id.in_(ids)))).scalars().all()}
    return [(u, profiles.get(u.id), decisions.get(u.id)) for u in users]


def professional_json(u: User, p, v: ProfessionalVerification | None, *, clients: int = 0,
                      full: bool = False) -> dict:
    out = {
        "id": str(u.id),
        "name": u.full_name or u.first_name,
        "initials": u.initials,
        "email_masked": mask_email(u.email),
        "account_status": u.status.value,
        "status": verification_status(p, v),
        "has_profile": p is not None,
        "slug": p.slug if p else None,
        "kind": p.kind if p else None,
        "credentials": p.credentials if p else "",
        "registration": p.registration if p else "",
        "verified_on": iso(p.verified_on) if p else None,
        "submitted": iso(p.created_at if p else u.created_at),
        "reason": v.reason if v else None,
        "decided_at": iso(v.decided_at) if v else None,
        "active_clients": clients,
        "mfa": bool(u.mfa_enabled),
    }
    if full:
        out |= {
            "languages": list(p.languages or []) if p else [],
            "modes": list(p.modes or []) if p else [],
            "focus": list(p.focus or []) if p else [],
            "city": p.city if p else "",
            "experience_years": p.experience_years if p else 0,
            "credential_docs": [
                {k2: d.get(k2) for k2 in ("name", "issuer", "reference", "status", "checked_on", "expires_on")}
                for d in (p.credential_docs or [])
            ] if p else [],
        }
    return out


async def client_counts(db: AsyncSession) -> dict[uuid.UUID, int]:
    Rel = _model("care", "Relationship")
    if Rel is None:
        return {}
    rows = await db.execute(select(Rel.professional_id, func.count()).group_by(Rel.professional_id))
    return {pid: n for pid, n in rows.all()}


# ── content (wellness activities) ────────────────────────────────────────────

CONTENT_ACTIONS: dict[str, tuple[set[str], str]] = {
    "submit": ({"draft"}, "in_review"),
    "approve": ({"in_review"}, "approved"),
    "request_changes": ({"in_review", "approved"}, "draft"),
    "publish": ({"approved"}, "published"),
    "retire": ({"published", "approved"}, "retired"),
    "reopen": ({"retired"}, "draft"),
}


def activity_summary(a, worse: int = 0, total: int = 0) -> dict:
    return {
        "id": a.slug,
        "title": a.title,
        "category": a.category,
        "formats": list(a.formats or []),
        "minutes": a.minutes,
        "intensity": a.intensity,
        "level": a.level,
        "status": a.review_status.value,
        "version": a.version,
        "language": a.language,
        "audience": a.audience,
        "owner": a.owner,
        "instructor": a.instructor,
        "reviewed_by": a.reviewed_by or None,
        "reviewed_at": iso(a.reviewed_at),
        "review_date": iso(a.review_date),
        "updated": iso(a.updated_at),
        "captions": bool(a.captions),
        "chair_friendly": bool(a.chair_friendly),
        "contraindications": list(a.contraindications or []),
        "alternatives": list(a.alternatives or []),
        "has_stop_instructions": bool((a.stop_if or "").strip()),
        "feedback_worse": worse,
        "feedback_total": total,
    }


def activity_detail(a, worse: int = 0, total: int = 0) -> dict:
    """Content under review is the platform's own copy, not member data."""
    return activity_summary(a, worse, total) | {
        "description": a.description,
        "reason": a.reason,
        "steps": list(a.steps or []),
        "stop_if": a.stop_if,
        "needs": a.needs,
        "evidence_note": a.evidence_note,
        "tags": list(a.tags or []),
        "eyes_open": bool(a.eyes_open),
    }


async def feedback_counts(db: AsyncSession, days: int = 30) -> dict[str, tuple[int, int]]:
    """slug -> (made worse or uncomfortable, all ratings) in the last N days."""
    Fb = _model("wellness", "Feedback")
    if Fb is None:
        return {}
    since = utcnow() - timedelta(days=days)
    worse = func.count().filter(Fb.rating.in_(["uncomfortable", "made_worse"]))
    rows = await db.execute(select(Fb.activity_slug, worse, func.count())
                            .where(Fb.created_at >= since).group_by(Fb.activity_slug))
    return {slug: (int(w), int(t)) for slug, w, t in rows.all()}


# ── analytics ────────────────────────────────────────────────────────────────


def week_starts(weeks: int, today: date | None = None) -> list[date]:
    today = today or utcnow().date()
    monday = today - timedelta(days=today.weekday())
    return [monday - timedelta(weeks=i) for i in range(weeks - 1, -1, -1)]


async def per_week(db: AsyncSession, col, people_col, *where, extra=None) -> dict[date, tuple[int, Any]]:
    wk = cast(func.date_trunc("week", col), Date)
    cols = [wk, func.count(func.distinct(people_col))]
    if extra is not None:
        cols.append(extra)
    rows = await db.execute(select(*cols).where(*where).group_by(wk))
    return {r[0]: (int(r[1]), r[2] if extra is not None else None) for r in rows.all()}


async def analytics(db: AsyncSession, weeks: int) -> dict:
    starts = week_starts(weeks)
    since_d = starts[0]
    since = datetime.combine(since_d, datetime.min.time()).replace(tzinfo=utcnow().tzinfo)

    def label(d: date) -> str:
        return f"W{d.isocalendar()[1]}"

    signups = await per_week(db, User.created_at, User.id, User.role == Role.consumer, User.created_at >= since)

    CheckIn = _model("checkins", "CheckIn")
    checkins = await per_week(db, CheckIn.day, CheckIn.user_id, CheckIn.day >= since_d,
                              extra=func.count()) if CheckIn is not None else {}

    Sess = _model("wellness", "PracticeSession")
    practice = await per_week(db, Sess.day, Sess.user_id, Sess.day >= since_d, Sess.count_it.is_(True),
                              extra=func.coalesce(func.sum(Sess.seconds), 0)) if Sess is not None else {}

    series = []
    for d in starts:
        s = signups.get(d, (0, None))[0]
        cp, cn = checkins.get(d, (0, 0))
        pp, secs = practice.get(d, (0, 0))
        series.append({
            "week": d.isoformat(),
            "label": label(d),
            "signups": k(s),
            "check_in_participants": k(cp),
            "check_ins": int(cn or 0) if cp >= K_MIN else None,
            "practice_participants": k(pp),
            "practice_minutes": int((secs or 0) // 60) if pp >= K_MIN else None,
        })

    screenings = []
    Res = _model("assessment", "AssessmentResult")
    if Res is not None:
        rows = await db.execute(
            select(Res.instrument_id, Res.band, func.count(func.distinct(Res.user_id)), func.count())
            .where(Res.completed_at >= since).group_by(Res.instrument_id, Res.band)
            .order_by(Res.instrument_id, Res.band))
        for ins, band, people, n in rows.all():
            screenings.append({"instrument": ins, "band": band or "not_banded", "people": k(people),
                               "results": int(n) if people >= K_MIN else None})

    appointments = []
    Apt = _model("care", "Appointment")
    if Apt is not None:
        rows = await db.execute(
            select(Apt.status, func.count(func.distinct(Apt.client_id)), func.count())
            .where(Apt.start >= since).group_by(Apt.status).order_by(Apt.status))
        for status, people, n in rows.all():
            appointments.append({"status": status, "people": k(people),
                                 "appointments": int(n) if people >= K_MIN else None})

    return {
        "weeks": weeks,
        "from": since_d.isoformat(),
        "threshold": K_MIN,
        "notice": "Aggregated only. Any group of fewer than 20 people is shown as \"fewer than 20\".",
        "series": series,
        "screenings": screenings,
        "appointments": appointments,
    }


# ── writes to other modules' rows (owners may replace with their own) ──────


def set_account_status(u: User, status: AccountStatus) -> None:
    """identity.users.status — only the account status, never profile data."""
    u.status = status


def set_profile_verified(profile, verified: bool, on: date | None) -> None:
    """care_professional_profiles.verified / verified_on. Discovery in the
    care module already shows only verified profiles."""
    profile.verified = verified
    profile.verified_on = on if verified else None


def set_activity_review(activity, status: str, *, reviewer: str | None = None, on: date | None = None) -> None:
    """wellness_activities governance fields (§5.5). Only `published` is
    served to members by the wellness module."""
    ReviewStatus = _model("wellness", "ReviewStatus")
    activity.review_status = ReviewStatus(status)
    if reviewer is not None:
        activity.reviewed_by = reviewer
        activity.reviewed_at = on
    if status == "published" and (activity.review_date is None or activity.review_date <= (on or date.today())):
        activity.review_date = (on or date.today()) + timedelta(days=365)
