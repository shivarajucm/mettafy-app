"""Workspace access rules (RBAC + ABAC, blueprint §11.3) and the assembly
of a client's record from what they shared. Data owned by other modules
is reached only through their service functions, guarded so this module
works before they exist."""

import inspect
import uuid
from datetime import timedelta

from fastapi import HTTPException
from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.audit import audit
from app.modules.care import service as care
from app.modules.care.models import Appointment, Relationship
from app.modules.identity.models import User

from .models import BreakGlass, ResultReview

SECTIONS = ("subjective", "observation", "assessment", "diagnosis", "plan")
PROVENANCE = (
    "user_reported", "validated_score", "ai_summary", "machine_feature", "clinician_observed", "clinician_diagnosis",
)
DEFAULT_PROVENANCE = {
    "subjective": "user_reported",
    "observation": "clinician_observed",
    "assessment": "clinician_observed",
    "diagnosis": "clinician_diagnosis",
    "plan": "clinician_diagnosis",
}
SECTION_LABEL = {
    "subjective": "Subjective", "observation": "Observation", "assessment": "Assessment",
    "diagnosis": "Working impression or diagnosis", "plan": "Plan",
}
CATEGORY_LABEL = {
    "screening_results": "Screening results", "trends": "4-week trends",
    "ai_summary": "AI summary", "check_ins": "Check-in notes",
}
NOT_YET = "Not available yet"
BREAK_GLASS_MINUTES = 60


class Ctx:
    """A professional's view of one client, after the access checks."""

    def __init__(self, client: User, rel: Relationship, access: care.Access, emergency: BreakGlass | None):
        self.client = client
        self.rel = rel
        self.access = access
        self.emergency = emergency

    @property
    def categories(self) -> list[str]:
        if self.emergency:
            return list(care.CATEGORIES)
        return self.access.categories if self.access.can_see else []

    @property
    def can_see(self) -> bool:
        return self.emergency is not None or self.access.can_see


async def active_break_glass(db: AsyncSession, pro_id: uuid.UUID, client_id: uuid.UUID) -> BreakGlass | None:
    return await db.scalar(
        select(BreakGlass)
        .where(BreakGlass.professional_id == pro_id, BreakGlass.client_id == client_id,
               BreakGlass.expires_at > care.now())
        .order_by(BreakGlass.created_at.desc())
        .limit(1)
    )


async def load_client(db: AsyncSession, pro: User, client_id: uuid.UUID) -> Ctx:
    """403 unless this person is in a care relationship with the professional."""
    rel = await care.relationship(db, pro.id, client_id)
    client = await db.get(User, client_id)
    if rel is None or client is None:
        raise HTTPException(403, "This person isn't one of your clients, so their record isn't available to you.")
    acc = await care.access_for(db, pro.id, client_id)
    return Ctx(client, rel, acc, await active_break_glass(db, pro.id, client_id))


def no_access_message(ctx: Ctx) -> str:
    first = ctx.client.first_name or "This client"
    return {
        "paused": f"{first} has paused sharing with you. Shared results and trends are hidden until they turn it back on.",
        "ended": f"{first}'s sharing with you has ended. Your own notes, plans and messages are still here.",
    }.get(ctx.access.state, f"{first} hasn't chosen to share anything with you yet.")


def require_shared(ctx: Ctx, category: str | None = None) -> None:
    if not ctx.can_see:
        raise HTTPException(403, no_access_message(ctx))
    if category and category not in ctx.categories:
        raise HTTPException(
            403, f"{ctx.client.first_name or 'This client'} hasn't shared {CATEGORY_LABEL[category].lower()} with you."
        )


async def audit_read(db: AsyncSession, pro: User, client_id: uuid.UUID, record: str, *,
                     emergency: bool = False, purpose: str = "care") -> None:
    await audit(
        db, "clinical.break_glass.read" if emergency else "clinical.record.viewed",
        actor_id=pro.id, actor_role="professional", target_type="client", target_id=client_id,
        meta={"record": record, "purpose": purpose, "flagged": emergency},
    )


async def shared_results(db: AsyncSession, pro_id: uuid.UUID, client_id: uuid.UUID) -> list[dict]:
    """Shared screening results from the assessment module, if it exists.
    Expected: `async shared_results_for(db, user_id, professional_id=None) -> list[dict]`."""
    try:
        from app.modules.assessment.service import shared_results_for  # type: ignore
    except ImportError:
        return []
    try:
        params = inspect.signature(shared_results_for).parameters
        if "professional_id" in params:
            rows = await shared_results_for(db, client_id, professional_id=pro_id)
        else:
            rows = await shared_results_for(db, client_id)
    except Exception:  # never fail the record because another module did
        return []
    reviews = {
        r.result_id: r.status
        for r in (await db.execute(select(ResultReview).where(ResultReview.professional_id == pro_id))).scalars()
    }
    out = []
    for r in rows or []:
        d = dict(r) if isinstance(r, dict) else {k: getattr(r, k) for k in dir(r) if not k.startswith("_")}
        d["id"] = str(d.get("id", ""))
        d["review"] = reviews.get(d["id"], d.get("review", "needs_review"))
        d["provenance"] = "validated_score"
        d["note"] = "A screening result, not a diagnosis."
        out.append(d)
    return out


async def four_week_trends(db: AsyncSession, client_id: uuid.UUID) -> dict:
    """The last 28 days, oldest first: daily self-rated mood, weekly average
    sleep hours and weekly practice minutes. Numbers only, never note text."""
    from datetime import date as _date

    today = care.now().date() if hasattr(care, "now") else _date.today()
    start = today - timedelta(days=27)
    days = [start + timedelta(days=i) for i in range(28)]
    try:
        from app.modules.checkins.service import in_range, sleep_hours
        rows = {c.day: c for c in await in_range(db, client_id, start, today)}
    except ImportError:
        rows, sleep_hours = {}, None
    try:
        from app.modules.wellness.service import practice_minutes
        practice = await practice_minutes(db, client_id, start, today)
    except ImportError:
        practice = {}
    mood = [float(rows[d].mood) if d in rows and rows[d].mood is not None else None for d in days]
    sleep_weeks, practice_weeks = [], []
    for w in range(4):
        week = days[w * 7:(w + 1) * 7]
        hours = [sleep_hours(rows[d].sleep) for d in week
                 if sleep_hours and d in rows and rows[d].sleep is not None]
        hours = [h for h in hours if h is not None]
        sleep_weeks.append(round(sum(hours) / len(hours), 1) if hours else 0.0)
        practice_weeks.append(float(sum(practice.get(d, 0) for d in week)))
    return {"start": start.isoformat(), "end": today.isoformat(), "checkins": len(rows),
            "mood_4w": mood, "sleep_4w": sleep_weeks, "practice_weeks": practice_weeks}


async def shared_reports(db: AsyncSession, pro_id: uuid.UUID, client_id: uuid.UUID) -> list[dict]:
    """Insight reports the client chose to share (insights module), newest
    first. Only the sections they picked are in each snapshot."""
    try:
        from app.modules.insights.service import shared_reports_for
    except ImportError:
        return []
    try:
        return await shared_reports_for(db, client_id, pro_id)
    except Exception:  # never fail the record because another module did
        return []


async def shared_sections(db: AsyncSession, pro: User, ctx: Ctx) -> dict:
    """Only the categories granted. Every category returned is audited."""
    cats = ctx.categories
    out: dict = {}
    em = ctx.emergency is not None
    if "screening_results" in cats:
        out["screening_results"] = await shared_results(db, pro.id, ctx.client.id)
        await audit_read(db, pro, ctx.client.id, "screening_results", emergency=em)
    if "trends" in cats:
        series = await four_week_trends(db, ctx.client.id)
        reports = await shared_reports(db, pro.id, ctx.client.id)
        out["trends"] = {"available": bool(series["checkins"] or reports), **series, "reports": reports,
                         "provenance": "user_reported"}
        await audit_read(db, pro, ctx.client.id, "trends", emergency=em)
    for c in ("check_ins", "ai_summary"):
        if c in cats:
            out[c] = {"available": False, "message": NOT_YET, "provenance": {
                "trends": "user_reported", "check_ins": "user_reported", "ai_summary": "ai_summary"}[c]}
            await audit_read(db, pro, ctx.client.id, c, emergency=em)
    return out


async def client_summary(db: AsyncSession, pro: User, client: User, rel: Relationship,
                         acc: care.Access, appts: list[Appointment]) -> dict:
    at = care.now()
    upcoming = [a for a in appts if a.status in ("upcoming", "pending_payment")
                and a.start + timedelta(minutes=a.minutes) > at]
    done = [a for a in appts if care.display_status(a, at) == "completed"]
    if acc.state == "paused":
        status = "on_hold"
    elif not done:
        status = "new"
    elif not upcoming or (appts and appts[-1].status == "no_show"):
        status = "follow_up_due"
    else:
        status = "active"
    prof = client.profile or {}
    last_mode = appts[-1].mode if appts else "video"
    changed = acc.changed_at or acc.granted_at
    return {
        "id": str(client.id),
        "name": client.full_name or client.first_name,
        "first_name": client.first_name,
        "initials": client.initials,
        "age": prof.get("age"),
        "city": prof.get("city", ""),
        "languages": prof.get("languages") or ([prof["language_name"]] if prof.get("language_name") else []),
        "since": care.iso(rel.created_at),
        "status": status,
        "reason": rel.reason,
        "prefers": last_mode,
        "next_session": care.iso(upcoming[0].start) if upcoming else None,
        "consent": {
            "status": acc.state if acc.state != "none" else "pending",
            "categories": acc.categories,
            "granted_on": care.iso(acc.granted_at),
            "expires_on": care.iso(acc.expires_at),
            "changed_on": care.iso(acc.changed_at),
            "purpose": "Consultations with you",
        },
        "last_shared_update": care.iso(changed),
        "shared_changed": bool(acc.can_see and changed and (rel.pro_viewed_at is None or changed > rel.pro_viewed_at)),
    }


async def my_clients(db: AsyncSession, pro: User) -> list[tuple[User, Relationship]]:
    rows = (
        await db.execute(
            select(User, Relationship)
            .join(Relationship, Relationship.client_id == User.id)
            .where(Relationship.professional_id == pro.id)
            .order_by(User.full_name)
        )
    ).all()
    return [(u, r) for u, r in rows]
