"""/admin: the administrator workspace. Every route needs role admin except
`GET /admin/flags/public` (any signed-in account). Responses carry
metadata, counts and statuses only; every action is audited."""

import importlib
import math
import uuid
from datetime import date, datetime, time, timedelta, timezone

from fastapi import APIRouter, Depends, HTTPException, Query
from sqlalchemy import func, or_, select, text
from sqlalchemy.ext.asyncio import AsyncSession

from app.ai import llm
from app.core.audit import AuditEntry, audit, verify_chain
from app.core.db import get_db, utcnow
from app.core.deps import admin_only, current_user
from app.modules.consent.service import current_consents
from app.modules.identity.models import AccountStatus, Role, User

from . import service as svc
from .models import ProfessionalVerification, SafetyEventReview
from .schemas import ApproveIn, FlagIn, OptionalReasonIn, PurgeIn, ReasonIn, SafetyReviewIn

router = APIRouter(prefix="/admin", tags=["admin"])


async def _audit(db: AsyncSession, admin: User, action: str, target_type: str | None = None,
                 target_id=None, meta: dict | None = None) -> None:
    await audit(db, action, actor_id=admin.id, actor_role="admin", target_type=target_type,
                target_id=target_id, meta=meta or {})


def _page(total: int, page: int, size: int, items: list) -> dict:
    return {"items": items, "total": total, "page": page, "size": size,
            "pages": max(1, math.ceil(total / size)) if size else 1}


def _check_reason(reason: str | None, allowed: dict, required: bool = True) -> None:
    if reason is None and not required:
        return
    if reason not in allowed:
        raise HTTPException(422, "Choose one of the listed reasons")


# ── public flags (any signed-in account) ────────────────────────────────────


@router.get("/flags/public")
async def public_flags(_: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    return await svc.flags(db)


@router.get("/reasons")
async def reasons(_: User = Depends(admin_only)):
    def opts(d: dict) -> list[dict]:
        return [{"key": key, "label": label} for key, label in d.items()]

    return {
        "suspend": opts(svc.SUSPEND_REASONS),
        "reactivate": opts(svc.REACTIVATE_REASONS),
        "reject": opts(svc.REJECT_REASONS),
        "content_review": opts(svc.CONTENT_REASONS),
        "safety": opts(svc.SAFETY_OUTCOMES),
    }


# ── overview ─────────────────────────────────────────────────────────────────


async def _health(db: AsyncSession) -> list[dict]:
    try:
        await db.execute(text("select 1"))
        db_ok = True
    except Exception:
        db_ok = False
    ai = await llm.status()
    if ai.get("reachable") and ai.get("chat_model"):
        ai_state, ai_detail = ("ok", "Local model ready") if ai.get("embed_model") else (
            "degraded", "Chat ready; search model missing")
    elif ai.get("reachable"):
        ai_state, ai_detail = "degraded", "Model service up; chat model not pulled"
    else:
        ai_state, ai_detail = "down", "Model service unreachable; fixed messages are shown"
    return [
        {"key": "api", "name": "API", "state": "ok", "detail": "Responding"},
        {"key": "database", "name": "Database", "state": "ok" if db_ok else "down",
         "detail": "Connected" if db_ok else "Not reachable"},
        {"key": "ai", "name": "AI companion model", "state": ai_state, "detail": ai_detail},
    ]


@router.get("/overview")
async def overview(admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    now = utcnow()
    members = await svc.count(db, User, User.role == Role.consumer)
    pros = await svc.professionals(db)
    pro_status = [svc.verification_status(p, v) for _, p, v in pros]

    Act = svc._model("wellness", "Activity")
    content = {}
    if Act is not None:
        rows = await db.execute(select(Act.review_status, func.count()).group_by(Act.review_status))
        content = {s.value: int(n) for s, n in rows.all()}

    safety = await _safety_rows(db, "needs_review", None, 1, 5)
    pending_del = await svc.count(db, User, User.status == AccountStatus.pending_deletion)

    queue = []
    if Act is not None:
        for a in (await db.execute(select(Act).where(Act.review_status.in_(["in_review", "approved"]))
                                   .order_by(Act.updated_at))).scalars().all():
            queue.append({"kind": "content", "id": a.slug, "title": a.title, "area": a.category,
                          "version": a.version, "status": a.review_status.value,
                          "approver": a.reviewed_by or None, "since": svc.iso(a.updated_at)})
    for u, p, v in pros:
        if svc.verification_status(p, v) == "pending":
            queue.append({"kind": "professional", "id": str(u.id), "title": u.full_name or u.first_name,
                          "area": (p.kind if p else "profile incomplete"), "version": None,
                          "status": "pending", "approver": None,
                          "since": svc.iso(p.created_at if p else u.created_at)})

    weekly = []
    for d in svc.week_starts(7):
        start = datetime.combine(d, time.min, tzinfo=timezone.utc)
        n = await svc.active_people(db, start, start + timedelta(days=7))
        weekly.append({"week": d.isoformat(), "label": f"W{d.isocalendar()[1]}", **svc.k(n)})

    await _audit(db, admin, "admin.overview.viewed")
    await db.commit()
    return {
        "counts": {
            "members": members,
            "active_7d": await svc.active_people(db, now - timedelta(days=7)),
            "active_30d": await svc.active_people(db, now - timedelta(days=30)),
            "professionals_verified": pro_status.count("verified"),
            "professionals_pending": pro_status.count("pending"),
            "professionals_rejected": pro_status.count("rejected"),
            "safety_open": safety["total"],
            "content_in_review": content.get("in_review", 0),
            "content_approved": content.get("approved", 0),
            "content_draft": content.get("draft", 0),
            "pending_deletions": pending_del,
        },
        "health": await _health(db),
        "queue": queue,
        "safety": safety["items"],
        "active_weeks": weekly,
    }


# ── users ────────────────────────────────────────────────────────────────────


@router.get("/users")
async def list_users(
    q: str = "", role: str | None = None, status: str | None = None,
    page: int = Query(1, ge=1), size: int = Query(25, ge=1, le=100),
    admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db),
):
    where = []
    if q.strip():
        like = f"%{q.strip().lower()}%"
        where.append(or_(func.lower(User.email).like(like), func.lower(User.full_name).like(like),
                         func.lower(User.first_name).like(like)))
    if role:
        try:
            where.append(User.role == Role(role))
        except ValueError:
            raise HTTPException(422, "Unknown role") from None
    if status:
        try:
            where.append(User.status == AccountStatus(status))
        except ValueError:
            raise HTTPException(422, "Unknown status") from None
    total = await svc.count(db, User, *where)
    last = svc.last_sign_in_q(User.id)
    rows = await db.execute(select(User, last).where(*where).order_by(User.created_at.desc())
                            .offset((page - 1) * size).limit(size))
    items = [svc.user_row(u, ls) for u, ls in rows.all()]
    await _audit(db, admin, "admin.users.listed", meta={"page": page, "filtered": bool(where)})
    await db.commit()
    return _page(total, page, size, items)


async def _user_or_404(db: AsyncSession, user_id: uuid.UUID) -> User:
    u = await db.get(User, user_id)
    if u is None:
        raise HTTPException(404, "We couldn't find that account")
    return u


async def _user_detail(db: AsyncSession, u: User) -> dict:
    last = await db.scalar(
        select(func.max(AuditEntry.at)).where(AuditEntry.actor_id == u.id, AuditEntry.action == "auth.signed_in"))
    consents = await current_consents(db, u.id)
    history = (await db.execute(
        select(AuditEntry).where(AuditEntry.target_type == "user", AuditEntry.target_id == str(u.id),
                                 AuditEntry.action.in_(["admin.user.suspended", "admin.user.reactivated"]))
        .order_by(AuditEntry.id.desc()).limit(10))).scalars().all()
    return svc.user_row(u, last) | {
        "email": u.email,
        "consents": [{"purpose": p.value, "granted": g} for p, g in consents.items()],
        "consents_on": sum(1 for g in consents.values() if g),
        "records": await svc.record_counts(db, u),
        "status_history": [{"at": svc.iso(h.at), "action": h.action.split(".")[-1],
                            "reason": (h.meta or {}).get("reason")} for h in history],
    }


@router.get("/users/{user_id}")
async def user_detail(user_id: uuid.UUID, admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    u = await _user_or_404(db, user_id)
    out = await _user_detail(db, u)
    await _audit(db, admin, "admin.user.viewed", "user", u.id)
    await db.commit()
    return out


@router.post("/users/{user_id}/suspend")
async def suspend_user(user_id: uuid.UUID, body: ReasonIn, admin: User = Depends(admin_only),
                       db: AsyncSession = Depends(get_db)):
    _check_reason(body.reason, svc.SUSPEND_REASONS)
    u = await _user_or_404(db, user_id)
    if u.id == admin.id or u.role == Role.admin:
        raise HTTPException(409, "Administrator accounts can't be suspended here")
    if u.status != AccountStatus.active:
        raise HTTPException(409, "Only an active account can be suspended")
    svc.set_account_status(u, AccountStatus.suspended)
    await _audit(db, admin, "admin.user.suspended", "user", u.id, {"reason": body.reason})
    await db.commit()
    return await _user_detail(db, u)


@router.post("/users/{user_id}/reactivate")
async def reactivate_user(user_id: uuid.UUID, body: ReasonIn, admin: User = Depends(admin_only),
                          db: AsyncSession = Depends(get_db)):
    _check_reason(body.reason, svc.REACTIVATE_REASONS)
    u = await _user_or_404(db, user_id)
    if u.status not in (AccountStatus.suspended, AccountStatus.locked):
        raise HTTPException(409, "This account isn't suspended or locked")
    svc.set_account_status(u, AccountStatus.active)
    await _audit(db, admin, "admin.user.reactivated", "user", u.id, {"reason": body.reason})
    await db.commit()
    return await _user_detail(db, u)


# ── professional verification ────────────────────────────────────────────────


@router.get("/professionals")
async def list_professionals(status: str | None = None, admin: User = Depends(admin_only),
                             db: AsyncSession = Depends(get_db)):
    clients = await svc.client_counts(db)
    rows = [svc.professional_json(u, p, v, clients=clients.get(u.id, 0)) for u, p, v in await svc.professionals(db)]
    summary = {s: sum(1 for r in rows if r["status"] == s) for s in ("pending", "verified", "rejected")}
    if status:
        rows = [r for r in rows if r["status"] == status]
    await _audit(db, admin, "admin.professionals.listed")
    await db.commit()
    return {"items": rows, "counts": summary}


async def _pro(db: AsyncSession, user_id: uuid.UUID):
    u = await db.get(User, user_id)
    if u is None or u.role != Role.professional:
        raise HTTPException(404, "We couldn't find that professional")
    Profile = svc._model("care", "ProfessionalProfile")
    p = await db.scalar(select(Profile).where(Profile.user_id == u.id)) if Profile is not None else None
    v = await db.scalar(select(ProfessionalVerification).where(ProfessionalVerification.user_id == u.id))
    return u, p, v


async def _pro_out(db: AsyncSession, u, p, v) -> dict:
    clients = (await svc.client_counts(db)).get(u.id, 0)
    return svc.professional_json(u, p, v, clients=clients, full=True)


@router.get("/professionals/{user_id}")
async def professional_detail(user_id: uuid.UUID, admin: User = Depends(admin_only),
                              db: AsyncSession = Depends(get_db)):
    u, p, v = await _pro(db, user_id)
    await _audit(db, admin, "admin.professional.viewed", "user", u.id)
    await db.commit()
    return await _pro_out(db, u, p, v)


def _decision(db: AsyncSession, u: User, v: ProfessionalVerification | None) -> ProfessionalVerification:
    if v is None:
        v = ProfessionalVerification(user_id=u.id)
        db.add(v)
    return v


@router.post("/professionals/{user_id}/approve")
async def approve_professional(user_id: uuid.UUID, body: ApproveIn, admin: User = Depends(admin_only),
                               db: AsyncSession = Depends(get_db)):
    u, p, v = await _pro(db, user_id)
    if p is None:
        raise HTTPException(409, "This professional hasn't completed a profile yet")
    on = body.verified_on or utcnow().date()
    if on > utcnow().date():
        raise HTTPException(422, "The verified date can't be in the future")
    v = _decision(db, u, v)
    v.status, v.reason, v.decided_by, v.decided_at = "verified", None, admin.id, utcnow()
    svc.set_profile_verified(p, True, on)
    await _audit(db, admin, "admin.professional.verified", "user", u.id, {"verified_on": on.isoformat()})
    await db.commit()
    return await _pro_out(db, u, p, v)


@router.post("/professionals/{user_id}/reject")
async def reject_professional(user_id: uuid.UUID, body: ReasonIn, admin: User = Depends(admin_only),
                              db: AsyncSession = Depends(get_db)):
    _check_reason(body.reason, svc.REJECT_REASONS)
    u, p, v = await _pro(db, user_id)
    v = _decision(db, u, v)
    v.status, v.reason, v.decided_by, v.decided_at = "rejected", body.reason, admin.id, utcnow()
    if p is not None:
        svc.set_profile_verified(p, False, None)
    await _audit(db, admin, "admin.professional.rejected", "user", u.id, {"reason": body.reason})
    await db.commit()
    return await _pro_out(db, u, p, v)


# ── content review (wellness activities) ─────────────────────────────────────


def _activity_model():
    Act = svc._model("wellness", "Activity")
    if Act is None:
        raise HTTPException(503, "The content library isn't available")
    return Act


@router.get("/content")
async def list_content(status: str | None = None, q: str = "", category: str | None = None,
                       admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    Act = _activity_model()
    where = []
    if status:
        if status not in ("draft", "in_review", "approved", "published", "retired"):
            raise HTTPException(422, "Unknown review status")
        where.append(Act.review_status == status)
    if category:
        where.append(Act.category == category)
    if q.strip():
        where.append(func.lower(Act.title).like(f"%{q.strip().lower()}%"))
    rows = (await db.execute(select(Act).where(*where).order_by(Act.title))).scalars().all()
    fb = await svc.feedback_counts(db)
    counts = dict((s.value, int(n)) for s, n in (await db.execute(
        select(Act.review_status, func.count()).group_by(Act.review_status))).all())
    await _audit(db, admin, "admin.content.listed")
    await db.commit()
    return {"items": [svc.activity_summary(a, *fb.get(a.slug, (0, 0))) for a in rows], "counts": counts}


async def _activity(db: AsyncSession, slug: str):
    Act = _activity_model()
    a = await db.scalar(select(Act).where(Act.slug == slug))
    if a is None:
        raise HTTPException(404, "We couldn't find that activity")
    return a


@router.get("/content/{slug}")
async def content_detail(slug: str, admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    a = await _activity(db, slug)
    fb = await svc.feedback_counts(db)
    return svc.activity_detail(a, *fb.get(a.slug, (0, 0)))


@router.post("/content/{slug}/{action}")
async def content_action(slug: str, action: str, body: OptionalReasonIn | None = None,
                         admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    if action not in svc.CONTENT_ACTIONS:
        raise HTTPException(404, "Unknown action")
    reason = body.reason if body else None
    needs_reason = action in ("request_changes", "retire")
    _check_reason(reason, svc.CONTENT_REASONS, required=needs_reason)
    a = await _activity(db, slug)
    allowed, to = svc.CONTENT_ACTIONS[action]
    frm = a.review_status.value
    if frm not in allowed:
        raise HTTPException(409, f"This item is {frm.replace('_', ' ')}, so it can't be moved that way")
    today = utcnow().date()
    reviewer = admin.full_name or admin.first_name or admin.email
    if action == "approve":
        svc.set_activity_review(a, to, reviewer=reviewer, on=today)
    elif action == "publish":
        if not a.reviewed_by:
            raise HTTPException(409, "A named reviewer must approve this before it's published")
        svc.set_activity_review(a, to)
    elif action == "reopen":
        svc.set_activity_review(a, to, reviewer="", on=None)
        a.version = (a.version or 1) + 1
    elif action == "request_changes":
        svc.set_activity_review(a, to, reviewer="", on=None)
    else:
        svc.set_activity_review(a, to)
    meta = {"from": frm, "to": to, "version": a.version}
    if reason:
        meta["reason"] = reason
    await _audit(db, admin, f"admin.content.{action}", "wellness_activity", a.slug, meta)
    await db.commit()
    fb = await svc.feedback_counts(db)
    return svc.activity_detail(a, *fb.get(a.slug, (0, 0)))


# ── safety events ────────────────────────────────────────────────────────────


def _safety_state(ev, r: SafetyEventReview | None) -> str:
    if r is not None:
        return r.status
    return {"new": "needs_review", "in_review": "in_review", "reviewed": "reviewed",
            "escalated": "in_review"}.get(ev.review.value, "needs_review")


async def _safety_rows(db: AsyncSession, status: str | None, tier: int | None, page: int, size: int) -> dict:
    Ev = svc._model("safety", "SafetyEvent")
    if Ev is None:
        return _page(0, page, size, [])
    stmt = (select(Ev, SafetyEventReview).outerjoin(SafetyEventReview, SafetyEventReview.event_id == Ev.id))
    if tier:
        stmt = stmt.where(Ev.tier == tier)
    rows = (await db.execute(stmt.order_by(Ev.created_at.desc()))).all()
    items = []
    for ev, r in rows:
        state = _safety_state(ev, r)
        closed = state in ("reviewed", "handed_off")
        if status == "needs_review" and state != "needs_review":
            continue
        if status == "open" and closed:
            continue
        if status == "in_review" and state != "in_review":
            continue
        if status == "closed" and not closed:
            continue
        items.append({
            "id": str(ev.id),
            "ref": f"SE-{ev.id.hex[:6].upper()}",
            "at": svc.iso(ev.created_at),
            "tier": ev.tier,
            "source": ev.source,
            "trigger": ev.trigger,
            "guidance_shown": list(ev.guidance_shown or []),
            "handoff": [{"to": str(h.get("to", ""))[:40], "at": h.get("at")} for h in (ev.handoff or [])],
            "status": state,
            "outcome": r.outcome if r else None,
            "reviewed_at": svc.iso(r.reviewed_at) if r else None,
            "reviewer_id": str(r.reviewer_id) if r and r.reviewer_id else None,
        })
    total = len(items)
    return _page(total, page, size, items[(page - 1) * size: page * size])


@router.get("/safety")
async def list_safety(status: str | None = None, tier: int | None = None,
                      page: int = Query(1, ge=1), size: int = Query(25, ge=1, le=100),
                      admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    out = await _safety_rows(db, status, tier, page, size)
    reviewers = {r["reviewer_id"] for r in out["items"] if r["reviewer_id"]}
    names = {}
    if reviewers:
        names = {str(u.id): u.full_name or u.first_name for u in (await db.execute(
            select(User).where(User.id.in_([uuid.UUID(x) for x in reviewers])))).scalars().all()}
    for r in out["items"]:
        r["reviewer"] = names.get(r.pop("reviewer_id") or "", None)
    await _audit(db, admin, "admin.safety.listed")
    await db.commit()
    return out


@router.post("/safety/{event_id}/review")
async def review_safety(event_id: uuid.UUID, body: SafetyReviewIn, admin: User = Depends(admin_only),
                        db: AsyncSession = Depends(get_db)):
    if body.status not in ("in_review", "reviewed", "handed_off"):
        raise HTTPException(422, "Choose in review, reviewed or handed off")
    _check_reason(body.outcome, svc.SAFETY_OUTCOMES, required=body.status != "in_review")
    Ev = svc._model("safety", "SafetyEvent")
    ev = await db.get(Ev, event_id) if Ev is not None else None
    if ev is None:
        raise HTTPException(404, "We couldn't find that safety event")
    r = await db.scalar(select(SafetyEventReview).where(SafetyEventReview.event_id == ev.id))
    if r is None:
        r = SafetyEventReview(event_id=ev.id)
        db.add(r)
    r.status, r.outcome, r.reviewer_id, r.reviewed_at = body.status, body.outcome, admin.id, utcnow()
    meta = {"status": body.status, "tier": ev.tier}
    if body.outcome:
        meta["outcome"] = body.outcome
    await _audit(db, admin, "admin.safety.reviewed", "safety_event", ev.id, meta)
    await db.commit()
    return {"id": str(ev.id), "status": r.status, "outcome": r.outcome, "reviewed_at": svc.iso(r.reviewed_at),
            "reviewer": admin.full_name or admin.first_name}


# ── audit viewer ─────────────────────────────────────────────────────────────


@router.get("/audit")
async def list_audit(
    action: str | None = None, actor: str | None = None,
    since: date | None = None, until: date | None = None,
    page: int = Query(1, ge=1), size: int = Query(50, ge=1, le=200),
    admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db),
):
    where = []
    if action:
        where.append(AuditEntry.action.like(f"{action.strip()}%"))
    if actor:
        a = actor.strip()
        try:
            where.append(AuditEntry.actor_id == uuid.UUID(a))
        except ValueError:
            ids = select(User.id).where(func.lower(User.email).like(f"%{a.lower()}%"))
            where.append(or_(AuditEntry.actor_id.in_(ids), AuditEntry.actor_role == a.lower()))
    if since:
        where.append(AuditEntry.at >= datetime.combine(since, time.min, tzinfo=timezone.utc))
    if until:
        where.append(AuditEntry.at < datetime.combine(until + timedelta(days=1), time.min, tzinfo=timezone.utc))
    total = await svc.count(db, AuditEntry, *where)
    rows = (await db.execute(select(AuditEntry).where(*where).order_by(AuditEntry.id.desc())
                             .offset((page - 1) * size).limit(size))).scalars().all()
    actors = {r.actor_id for r in rows if r.actor_id}
    people = {}
    if actors:
        people = {u.id: u for u in (await db.execute(select(User).where(User.id.in_(actors)))).scalars().all()}
    items = []
    for r in rows:
        u = people.get(r.actor_id)
        items.append({
            "id": r.id, "at": svc.iso(r.at),
            "actor_id": str(r.actor_id) if r.actor_id else None,
            "actor": (u.full_name or u.first_name) if u else ("System" if r.actor_id is None else "Removed account"),
            "actor_email": svc.mask_email(u.email) if u else None,
            "actor_role": r.actor_role,
            "action": r.action, "target_type": r.target_type, "target_id": r.target_id,
            "meta": svc.clean_meta(r.meta), "hash": r.hash, "prev_hash": r.prev_hash,
        })
    await db.commit()  # reading the audit log is itself not audited, to keep the chain readable
    return _page(total, page, size, items)


@router.get("/audit/verify")
async def audit_verify(admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    intact, checked = await verify_chain(db)
    await _audit(db, admin, "admin.audit.verified", meta={"intact": intact, "checked": checked})
    await db.commit()
    return {"intact": intact, "checked": checked, "at": svc.iso(utcnow())}


# ── analytics ────────────────────────────────────────────────────────────────


@router.get("/analytics")
async def analytics(weeks: int = Query(8, ge=1, le=26), admin: User = Depends(admin_only),
                    db: AsyncSession = Depends(get_db)):
    out = await svc.analytics(db, weeks)
    await _audit(db, admin, "admin.analytics.viewed", meta={"weeks": weeks})
    await db.commit()
    return out


# ── privacy operations ───────────────────────────────────────────────────────


def _privacy(name: str):
    try:
        return getattr(importlib.import_module("app.modules.privacy.service"), name)
    except (ModuleNotFoundError, AttributeError, ImportError):
        return None


@router.get("/privacy")
async def privacy_ops(admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    days = _privacy("DELETION_DAYS") or svc.DELETION_DAYS_DEFAULT
    requested_at = _privacy("deletion_requested_at")
    deletions = []
    for u in (await db.execute(select(User).where(User.status == AccountStatus.pending_deletion)
                               .order_by(User.updated_at))).scalars().all():
        at = await requested_at(db, u) if requested_at else u.updated_at
        deletions.append({"id": str(u.id), "ref": f"U-{u.id.hex[:6].upper()}", "status": "pending_deletion",
                          "requested_at": svc.iso(at),
                          "delete_on": svc.iso(at + timedelta(days=days)) if at else None})
    exports, export_counts = [], {}
    Exp = svc._model("privacy", "DataExport")
    if Exp is not None:
        export_counts = {s: int(n) for s, n in (await db.execute(
            select(Exp.status, func.count()).group_by(Exp.status))).all()}
        for e in (await db.execute(select(Exp).where(Exp.status.in_(["preparing", "ready", "failed"]))
                                   .order_by(Exp.created_at.desc()).limit(50))).scalars().all():
            exports.append({"id": str(e.id), "ref": f"EX-{e.id.hex[:6].upper()}", "status": e.status,
                            "requested_at": svc.iso(e.created_at), "ready_at": svc.iso(e.ready_at),
                            "expires_at": svc.iso(e.expires_at)})
    await _audit(db, admin, "admin.privacy.viewed")
    await db.commit()
    return {"deletions": deletions, "exports": exports, "export_counts": export_counts,
            "deletion_window_days": days, "purge_available": _privacy("purge_due") is not None}


@router.post("/privacy/purge")
async def privacy_purge(body: PurgeIn, admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    purge_due = _privacy("purge_due")
    if purge_due is None:
        raise HTTPException(501, "The purge job isn't available yet")
    await _audit(db, admin, "admin.privacy.purge", meta={"dry_run": body.dry_run})
    if body.dry_run:
        out = await purge_due(db, dry_run=True)
        await db.commit()
        return out
    return await purge_due(db)  # commits, together with the audit entry above


# ── settings: feature flags ──────────────────────────────────────────────────


@router.get("/settings/flags")
async def get_flags(admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    state = await svc.flags(db)
    return [{"key": key, "label": label, "enabled": state[key]} for key, label in svc.FLAGS.items()]


@router.put("/settings/flags/{key}")
async def put_flag(key: str, body: FlagIn, admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    if key not in svc.FLAGS:
        raise HTTPException(404, "Unknown setting")
    await svc.set_flag(db, key, body.enabled, admin.id)
    await _audit(db, admin, "admin.flag.changed", "setting", key, {"enabled": body.enabled})
    await db.commit()
    return await get_flags(admin, db)
