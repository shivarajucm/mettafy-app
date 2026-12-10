"""Privacy logic: export assembly, what-we-hold counts, active grants,
deletion status and the purge job.

Other modules are reached through `importlib`, so a module that is missing
(or lacks what we need) is skipped and reported as "not included yet"
instead of breaking the export. A module can take over its own section by
adding `async def export_for_user(db, user_id) -> dict | list` to its
`service.py`; that is preferred over the readers below."""

import enum
import importlib
import json
import logging
import uuid
from collections.abc import Awaitable, Callable
from dataclasses import dataclass
from datetime import date, datetime, timedelta
from typing import Any

from sqlalchemy import func, select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.audit import AuditEntry, audit
from app.core.db import SessionLocal, utcnow
from app.modules.identity.models import AccountStatus, Role, User

from .models import DataExport

log = logging.getLogger("mettafy.privacy")

EXPORT_DAYS = 7
DELETION_DAYS = 30
UNFINISHED_HOURS = 24
OPEN = ("preparing", "ready")


class Missing(Exception):
    """A module or function the section needs is not there (yet)."""


def _part(module: str, part: str):
    try:
        return importlib.import_module(f"app.modules.{module}.{part}")
    except ModuleNotFoundError as e:
        if e.name and e.name.startswith(f"app.modules.{module}"):
            raise Missing(f"The {module} part of Mettafy is not available yet") from None
        raise


def _attr(module: str, part: str, name: str):
    obj = getattr(_part(module, part), name, None)
    if obj is None:
        raise Missing(f"{module}.{part}.{name} is not available yet")
    return obj


def _plain(v: Any) -> Any:
    if isinstance(v, datetime | date):
        return v.isoformat()
    if isinstance(v, uuid.UUID):
        return str(v)
    if isinstance(v, enum.Enum):
        return v.value
    return v


_NEVER = {"user_id", "embedding", "media_path", "password_hash", "totp_secret"}


def row(obj, *, skip: tuple[str, ...] = ()) -> dict:
    """Every column of a row, JSON-safe, minus secrets, vectors and paths."""
    return {
        c.key: _plain(getattr(obj, c.key))
        for c in obj.__table__.columns
        if c.key not in _NEVER and c.key not in skip
    }


async def _rows(db: AsyncSession, model, *where, order=None) -> list:
    q = select(model).where(*where)
    if order is not None:
        q = q.order_by(order)
    return list((await db.execute(q)).scalars().all())


# ── Export sections ─────────────────────────────────────────────────────────


async def _profile(db: AsyncSession, u: User) -> dict:
    return {
        "email": u.email,
        "role": u.role.value,
        "status": u.status.value,
        "first_name": u.first_name,
        "full_name": u.full_name,
        "onboarded": u.onboarded,
        "two_step_enabled": u.mfa_enabled,
        "member_since": u.created_at.isoformat(),
        "preferences": u.profile or {},
    }


async def _consents(db: AsyncSession, u: User) -> dict:
    current = await _attr("consent", "service", "current_consents")(db, u.id)
    rec = _attr("consent", "models", "ConsentRecord")
    hist = await _rows(db, rec, rec.user_id == u.id, order=rec.created_at)
    return {
        "current": {_plain(p): v for p, v in current.items()},
        "history": [row(h, skip=("id", "updated_at")) for h in hist],
    }


async def _check_ins(db: AsyncSession, u: User) -> list:
    m = _attr("checkins", "models", "CheckIn")
    return [row(r, skip=("id", "updated_at")) for r in await _rows(db, m, m.user_id == u.id, order=m.day)]


async def _wellness(db: AsyncSession, u: User) -> dict:
    out: dict = {}
    for key, name, order in (
        ("practice_sessions", "PracticeSession", "started_at"),
        ("feedback", "Feedback", "created_at"),
        ("sleep", "SleepEntry", "night"),
        ("saved", "SavedActivity", "created_at"),
        ("wind_down", "WindDownPlan", "created_at"),
    ):
        try:
            m = _attr("wellness", "models", name)
        except Missing:
            continue
        out[key] = [row(r, skip=("updated_at",)) for r in
                    await _rows(db, m, m.user_id == u.id, order=getattr(m, order))]
    if not out:
        raise Missing("Wellness history is not available yet")
    return out


async def _assessment(db: AsyncSession, u: User) -> list:
    results_for = _attr("assessment", "service", "results_for")
    result_out = _attr("assessment", "service", "result_out")
    rows = await results_for(db, u.id)
    try:
        shares = await _attr("assessment", "service", "active_shares")(db, [r.id for r in rows])
    except Missing:
        shares = {}
    return [result_out(r, *shares.get(r.id, (None, None))) for r in rows]


async def _companion(db: AsyncSession, u: User) -> list:
    convo = _attr("companion", "models", "Conversation")
    msg = _attr("companion", "models", "Message")
    out = []
    for c in await _rows(db, convo, convo.user_id == u.id, convo.private.is_(False), order=convo.created_at):
        messages = await _rows(db, msg, msg.conversation_id == c.id, order=msg.created_at)
        item = row(c, skip=("updated_at",))
        item["messages"] = [
            {"role": m.role, "text": m.text, "at": _plain(m.created_at), "ai_generated": m.ai_generated,
             "mode": m.mode}
            for m in messages
        ]
        out.append(item)
    return out


async def _capture(db: AsyncSession, u: User) -> list:
    m = _attr("capture", "models", "CaptureCheckIn")
    out = []
    for c in await _rows(db, m, m.user_id == u.id, order=m.created_at):
        item = row(c, skip=("updated_at",))
        item["recording_kept"] = c.media_path is not None
        out.append(item)
    return out


async def _care(db: AsyncSession, u: User) -> dict:
    appt = _attr("care", "models", "Appointment")
    grant = _attr("care", "models", "SharingGrant")
    out: dict = {
        "appointments": [row(a, skip=("updated_at", "hold_expires_at")) for a in
                         await _rows(db, appt, appt.client_id == u.id, order=appt.start)],
        "sharing_grants": [row(g, skip=("updated_at",)) for g in
                           await _rows(db, grant, grant.client_id == u.id, order=grant.created_at)],
    }
    try:
        plans_for_client = _attr("care", "service", "plans_for_client")
        plan_json = _attr("care", "service", "plan_json")
        out["care_plans"] = [await plan_json(db, p, for_client=True) for p in await plans_for_client(db, u.id)]
    except Missing:
        pass
    try:
        fb = _attr("care", "models", "Feedback")
        out["feedback_given"] = [row(f, skip=("updated_at",)) for f in
                                 await _rows(db, fb, fb.client_id == u.id, order=fb.created_at)]
    except Missing:
        pass
    try:
        rel = _attr("care", "models", "Relationship")
        cm = _attr("care", "models", "Message")
        rels = await _rows(db, rel, rel.client_id == u.id)
        msgs = []
        for r in rels:
            for m in await _rows(db, cm, cm.relationship_id == r.id, order=cm.created_at):
                msgs.append({"professional_id": str(r.professional_id), "from_professional": m.from_professional,
                             "body": m.body, "at": _plain(m.created_at)})
        out["messages"] = msgs
    except Missing:
        pass
    return out


async def _safety(db: AsyncSession, u: User) -> list:
    m = _attr("safety", "models", "SafetyEvent")
    return [
        {"at": _plain(e.created_at), "source": e.source, "tier": e.tier, "support_shown": e.guidance_shown,
         "help_contacted": e.handoff}
        for e in await _rows(db, m, m.user_id == u.id, order=m.created_at)
    ]


async def _notifications(db: AsyncSession, u: User) -> list:
    m = _attr("notifications", "models", "Notification")
    return [row(n, skip=("id", "updated_at")) for n in await _rows(db, m, m.user_id == u.id, order=m.created_at)]


async def _insights(db: AsyncSession, u: User) -> list:
    # Insight reports and their shares live in the insights module once it
    # exists; it should provide `export_for_user`.
    _part("insights", "service")
    raise Missing("Insight reports are not stored on the server yet")


@dataclass(frozen=True)
class Section:
    key: str
    label: str
    module: str
    collect: Callable[[AsyncSession, User], Awaitable[Any]]


SECTIONS = [
    Section("profile", "Profile and preferences", "identity", _profile),
    Section("consents", "Consents and their history", "consent", _consents),
    Section("check_ins", "Daily check-ins", "checkins", _check_ins),
    Section("wellness", "Practice sessions, feedback and sleep", "wellness", _wellness),
    Section("screening_results", "Screening results", "assessment", _assessment),
    Section("conversations", "Companion conversations you kept", "companion", _companion),
    Section("capture_check_ins", "Voice and video check-ins (measurements only)", "capture", _capture),
    Section("care", "Appointments, sharing, care plan and messages", "care", _care),
    Section("safety", "Times support was shown", "safety", _safety),
    Section("notifications", "Notifications", "notifications", _notifications),
    Section("insights_shares", "Insight reports and shares", "insights", _insights),
]


def _count_of(v: Any) -> int:
    if isinstance(v, list):
        return len(v)
    if isinstance(v, dict):
        lists = [x for x in v.values() if isinstance(x, list)]
        return sum(len(x) for x in lists) if lists else 1
    return 1


async def collect_export(db: AsyncSession, user: User) -> tuple[dict, list, list]:
    data: dict = {}
    included: list = []
    skipped: list = []
    for s in SECTIONS:
        try:
            try:
                own = _attr(s.module, "service", "export_for_user")
            except Missing:
                own = None
            # A savepoint per section: a failed query rolls back only itself.
            async with db.begin_nested():
                value = await (own(db, user.id) if own else s.collect(db, user))
        except Missing as e:
            skipped.append({"key": s.key, "label": s.label, "reason": str(e)})
            continue
        except Exception:  # one broken section never blocks the rest
            log.exception("export section %s failed", s.key)
            skipped.append({"key": s.key, "label": s.label, "reason": "Could not be collected this time"})
            continue
        data[s.key] = value
        included.append({"key": s.key, "label": s.label, "count": _count_of(value)})
    return data, included, skipped


def _json_safe(v: Any) -> Any:
    return json.loads(json.dumps(v, default=_plain))


async def run_export(export_id: uuid.UUID) -> None:
    """Background task: assemble the export in its own session."""
    async with SessionLocal() as db:
        exp = await db.get(DataExport, export_id)
        if exp is None or exp.status != "preparing":
            return
        user = await db.get(User, exp.user_id)
        if user is None:
            return
        try:
            data, included, skipped = await collect_export(db, user)
            doc = _json_safe({
                "format": "mettafy-export/1",
                "generated_at": utcnow(),
                "person": user.email,
                "about": "A copy of the data your Mettafy account holds. Screening results are screening "
                         "results, not diagnoses. Clinical notes written by a professional are part of "
                         "their record; ask them for a copy.",
                "included": included,
                "not_included_yet": skipped,
                "data": data,
            })
        except Exception:
            log.exception("export %s failed", export_id)
            await db.rollback()
            exp = await db.get(DataExport, export_id)
            if exp is not None and exp.status == "preparing":
                exp.status = "failed"
                await db.commit()
            return
        await db.refresh(exp)
        if exp.status != "preparing":  # cancelled meanwhile
            return
        now = utcnow()
        exp.payload = doc
        exp.included = included
        exp.not_included = skipped
        exp.size_bytes = len(json.dumps(doc))
        exp.status = "ready"
        exp.ready_at = now
        exp.expires_at = now + timedelta(days=EXPORT_DAYS)
        await db.commit()


async def expire_exports(db: AsyncSession, user_id: uuid.UUID | None = None, now: datetime | None = None) -> int:
    now = now or utcnow()
    q = select(DataExport).where(DataExport.status == "ready", DataExport.expires_at < now)
    if user_id is not None:
        q = q.where(DataExport.user_id == user_id)
    rows = (await db.execute(q)).scalars().all()
    for e in rows:
        e.status = "expired"
        e.payload = None
    return len(rows)


def export_out(e: DataExport) -> dict:
    return {
        "id": str(e.id),
        "status": e.status,
        "requested_at": e.created_at.isoformat(),
        "ready_at": _plain(e.ready_at),
        "expires_at": _plain(e.expires_at),
        "downloaded_at": _plain(e.downloaded_at),
        "size_bytes": e.size_bytes,
        "included": e.included or [],
        "not_included": e.not_included or [],
    }


# ── What we hold ────────────────────────────────────────────────────────────


async def _count(db: AsyncSession, module: str, model: str, where: Callable) -> int:
    m = _attr(module, "models", model)
    return int(await db.scalar(select(func.count()).select_from(m).where(*where(m))) or 0)


HOLDINGS: list[tuple[str, str, str, str, Callable, tuple[str, str]]] = [
    ("check_ins", "Check-ins", "checkins", "CheckIn", lambda m, u: [m.user_id == u], ("entry", "entries")),
    ("screening_results", "Screening results", "assessment", "AssessmentResult",
     lambda m, u: [m.user_id == u], ("result", "results")),
    ("conversations", "Companion conversations", "companion", "Conversation",
     lambda m, u: [m.user_id == u, m.private.is_(False)], ("conversation", "conversations")),
    ("recordings", "Voice and video recordings", "capture", "CaptureCheckIn",
     lambda m, u: [m.user_id == u, m.media_path.is_not(None)], ("recording", "recordings")),
    ("capture_check_ins", "Voice and video check-ins", "capture", "CaptureCheckIn",
     lambda m, u: [m.user_id == u], ("check-in", "check-ins")),
    ("practice_sessions", "Practice sessions", "wellness", "PracticeSession",
     lambda m, u: [m.user_id == u], ("session", "sessions")),
    ("sleep", "Sleep ratings", "wellness", "SleepEntry", lambda m, u: [m.user_id == u], ("night", "nights")),
    ("appointments", "Appointments", "care", "Appointment",
     lambda m, u: [m.client_id == u], ("appointment", "appointments")),
    ("consents", "Consent choices", "consent", "ConsentRecord",
     lambda m, u: [m.user_id == u], ("choice", "choices")),
]


async def holdings(db: AsyncSession, user: User) -> list[dict]:
    items = [{"key": "profile", "label": "Profile and goals", "count": 1, "summary": "1 profile"}]
    for key, label, module, model, where, (one, many) in HOLDINGS:
        try:
            n = await _count(db, module, model, lambda m, w=where: w(m, user.id))
        except Missing:
            continue
        items.append({"key": key, "label": label, "count": n, "summary": f"{n} {one if n == 1 else many}"})
    return items


# ── Who can see what ───────────────────────────────────────────────────────


async def active_grants(db: AsyncSession, user: User) -> list[dict]:
    """Professionals who can see something right now, via the care module."""
    try:
        grant = _attr("care", "models", "SharingGrant")
        appt = _attr("care", "models", "Appointment")
        access_for = _attr("care", "service", "access_for")
    except Missing:
        return []
    grants = await _rows(db, grant, grant.client_id == user.id, order=grant.created_at)
    out = []
    for pro_id in dict.fromkeys(g.professional_id for g in grants):
        acc = await access_for(db, pro_id, user.id)
        if acc.state in ("none", "ended"):
            continue
        pro = await db.get(User, pro_id)
        latest = [g for g in grants if g.professional_id == pro_id][-1]
        a = await db.get(appt, latest.appointment_id)
        out.append({
            "professional_id": str(pro_id),
            "name": pro.full_name if pro else "A professional",
            "state": acc.state,
            "categories": acc.categories,
            "expires_at": _plain(acc.expires_at),
            "since": _plain(acc.granted_at),
            "appointment_code": a.code if a else None,
            "consent_on": acc.consent,
        })
    return out


# ── Deletion ────────────────────────────────────────────────────────────────


async def deletion_requested_at(db: AsyncSession, user: User) -> datetime | None:
    at = await db.scalar(
        select(AuditEntry.at)
        .where(AuditEntry.action == "account.deletion_requested", AuditEntry.target_id == str(user.id))
        .order_by(AuditEntry.id.desc()).limit(1)
    )
    return at or (user.updated_at if user.status == AccountStatus.pending_deletion else None)


async def deletion_status(db: AsyncSession, user: User) -> dict:
    pending = user.status == AccountStatus.pending_deletion
    at = await deletion_requested_at(db, user) if pending else None
    return {
        "status": user.status.value,
        "pending": pending,
        "requested_at": _plain(at),
        "delete_on": _plain(at + timedelta(days=DELETION_DAYS)) if at else None,
        "can_cancel": pending,
        "window_days": DELETION_DAYS,
    }


async def _has_check_ins(db: AsyncSession, user_id: uuid.UUID) -> bool:
    try:
        return await _count(db, "checkins", "CheckIn", lambda m: [m.user_id == user_id]) > 0
    except Missing:
        return False


async def _remove_media(db: AsyncSession, user_id: uuid.UUID) -> None:
    """Recording files live on disk or in object storage, so they don't
    cascade with the row."""
    try:
        from app.modules.assessment import processing as assessment_processing

        await assessment_processing.delete_user_recordings(db, user_id)
    except ImportError:
        pass
    try:
        m = _attr("capture", "models", "CaptureCheckIn")
        remove_media = _attr("capture", "service", "remove_media")
    except Missing:
        return
    for c in await _rows(db, m, m.user_id == user_id, m.media_path.is_not(None)):
        remove_media(c)


async def due_for_purge(db: AsyncSession, now: datetime) -> list[tuple[User, str]]:
    due: list[tuple[User, str]] = []
    pending = await _rows(db, User, User.status == AccountStatus.pending_deletion)
    for u in pending:
        at = await deletion_requested_at(db, u)
        if at is not None and at <= now - timedelta(days=DELETION_DAYS):
            due.append((u, "deletion_window_ended"))
    unfinished = await _rows(
        db, User,
        User.role == Role.consumer,
        User.onboarded.is_(False),
        User.status == AccountStatus.active,
        User.created_at <= now - timedelta(hours=UNFINISHED_HOURS),
    )
    for u in unfinished:
        if (u.profile or {}).get("demo"):
            continue  # seeded demo account kept in its "just signed up" state
        if not await _has_check_ins(db, u.id):
            due.append((u, "unfinished_signup"))
    return due


async def purge_due(db: AsyncSession, now: datetime | None = None, *, dry_run: bool = False) -> dict:
    """Moves accounts whose 30-day deletion window has passed to cold storage
    (restorable), and hard-deletes consumer sign-ups never finished (not
    onboarded, no check-ins) older than 24 hours. Commits."""
    now = now or utcnow()
    due = await due_for_purge(db, now)
    out = {
        "deleted": 0 if dry_run else len(due),
        "would_delete": len(due) if dry_run else 0,
        "deletion_window_ended": sum(1 for _, r in due if r == "deletion_window_ended"),
        "unfinished_signup": sum(1 for _, r in due if r == "unfinished_signup"),
        "dry_run": dry_run,
    }
    if dry_run:
        return out
    from app.modules.archive import service as archive

    for u, reason in due:
        await _remove_media(db, u.id)
        if reason == "deletion_window_ended":
            # Kept in cold storage, restorable (app/modules/archive).
            await archive.archive_user(db, u, reason=reason, requested_at=await deletion_requested_at(db, u))
        else:
            # A sign-up never finished: nothing to keep.
            await audit(db, "account.purged", actor_role="system", target_type="user", target_id=u.id,
                        meta={"reason": reason})
            await db.delete(u)
    out["archived"] = out["deletion_window_ended"] if not dry_run else 0
    expired = await expire_exports(db, now=now)
    out["exports_expired"] = expired
    out["archives_expired"] = await archive.expire(db, now)
    await db.commit()
    return out
