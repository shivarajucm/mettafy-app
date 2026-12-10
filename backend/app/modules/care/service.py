"""Care logic other modules may call (the professional workspace uses the
access checks, slot computation and care-plan helpers from here).

Times: availability is kept as IST wall-clock minutes; appointment starts
are stored as UTC timestamps and returned with the IST offset."""

import secrets
import uuid
from dataclasses import dataclass
from datetime import date, datetime, time, timedelta, timezone

from fastapi import HTTPException
from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.db import utcnow
from app.modules.consent.models import Purpose
from app.modules.consent.service import has_consent
from app.modules.identity.models import User

try:  # billing is optional: without it, care charges the listed fee
    from app.modules.billing import service as billing
except ModuleNotFoundError:  # pragma: no cover
    billing = None

from .models import (
    Appointment,
    AvailabilityException,
    AvailabilityRule,
    CarePlan,
    CarePlanGoal,
    CarePlanTask,
    ProfessionalProfile,
    Relationship,
    SharingGrant,
)

IST = timezone(timedelta(hours=5, minutes=30), "IST")

KINDS = ("psychiatrist", "clinical_psychologist", "counselling_psychologist", "counsellor")
CLINICIAN_KINDS = ("psychiatrist", "clinical_psychologist")
MODES = ("video", "audio", "in_person", "chat")
CATEGORIES = ("screening_results", "trends", "ai_summary", "check_ins")
SESSION_TYPES = {"initial": 60, "follow_up": 50, "review": 20, "brief": 30}

KIND_LABEL = {
    "psychiatrist": "Psychiatrist",
    "clinical_psychologist": "Clinical psychologist",
    "counselling_psychologist": "Counselling psychologist",
    "counsellor": "Counsellor",
}
# Blueprint §10.4: scope is stated plainly; a counsellor is never a clinician.
SCOPE = {
    "psychiatrist": "Can assess, diagnose and prescribe medication.",
    "clinical_psychologist": "Assessment and psychotherapy. Does not prescribe.",
    "counselling_psychologist": "Talking therapy for life stress and relationships. Does not prescribe.",
    "counsellor": "Supportive counselling. Not a clinician: does not diagnose or prescribe.",
}

FREE_CANCEL = timedelta(hours=24)
JOIN_EARLY = timedelta(minutes=10)
HOLD = timedelta(minutes=10)
GRANT_DAYS = 60
ACTIVE_STATUSES = ("upcoming", "completed", "no_show")


def now() -> datetime:
    """The clock (tests may patch this)."""
    return utcnow()


def is_clinician(kind: str) -> bool:
    return kind in CLINICIAN_KINDS


def ist(dt: datetime) -> datetime:
    return dt.astimezone(IST)


def iso(dt: datetime | None) -> str | None:
    return ist(dt).isoformat() if dt else None


def mode_minutes(p: ProfessionalProfile, mode: str) -> int:
    return 30 if mode in ("audio", "chat") else p.session_minutes


def fee_for(p: ProfessionalProfile, mode: str) -> int:
    return int((p.fees or {}).get(mode, p.fee_inr))


# ── Appointments that hold time ────────────────────────────────────────────


def holds_time(a: Appointment, at: datetime) -> bool:
    if a.status in ACTIVE_STATUSES:
        return a.status != "no_show"
    if a.status == "pending_payment":
        return a.payment_state == "pending" or (a.hold_expires_at is not None and a.hold_expires_at > at)
    return False


def display_status(a: Appointment, at: datetime) -> str:
    end = a.start + timedelta(minutes=a.minutes)
    if a.status == "upcoming" and a.start - JOIN_EARLY <= at < end:
        return "live" if at >= a.start else "upcoming"
    if a.status == "upcoming" and at >= end:
        return "completed"
    return a.status


# ── Slots ──────────────────────────────────────────────────────────────────


@dataclass
class Slot:
    start: datetime
    taken: bool = False
    mine: bool = False


async def _blocking(db: AsyncSession, pro_id: uuid.UUID, a: datetime, b: datetime) -> list[Appointment]:
    rows = (
        await db.execute(
            select(Appointment).where(
                Appointment.professional_id == pro_id,
                Appointment.start < b,
                Appointment.start > a - timedelta(hours=4),
                Appointment.status.in_(("pending_payment", "upcoming", "completed")),
            )
        )
    ).scalars().all()
    at = now()
    return [r for r in rows if holds_time(r, at)]


async def compute_slots(
    db: AsyncSession,
    p: ProfessionalProfile,
    *,
    start_day: date,
    days: int,
    viewer_id: uuid.UUID | None = None,
    ignore: uuid.UUID | None = None,
) -> list[Slot]:
    """Bookable times from the weekly rules minus exceptions, minimum
    notice and the booking window; `taken` when another appointment (plus
    buffer) overlaps; `mine` when the viewer holds it."""
    rules = (
        await db.execute(select(AvailabilityRule).where(AvailabilityRule.professional_id == p.user_id))
    ).scalars().all()
    end_day = start_day + timedelta(days=days)
    excs = (
        await db.execute(
            select(AvailabilityException).where(
                AvailabilityException.professional_id == p.user_id,
                AvailabilityException.day >= start_day,
                AvailabilityException.day < end_day,
            )
        )
    ).scalars().all()
    t0 = datetime.combine(start_day, time(), IST)
    booked = [
        b for b in await _blocking(db, p.user_id, t0, t0 + timedelta(days=days)) if b.id != ignore
    ]
    at = now()
    earliest = at + timedelta(hours=p.notice_hours)
    latest = at + timedelta(weeks=p.window_weeks)
    length = timedelta(minutes=p.session_minutes)
    buf = timedelta(minutes=p.buffer_minutes)
    out: list[Slot] = []
    for i in range(days):
        d = start_day + timedelta(days=i)
        day_exc = [e for e in excs if e.day == d]
        if any(e.start_min is None for e in day_exc):
            continue
        for r in sorted((r for r in rules if r.weekday == d.weekday()), key=lambda r: r.start_min):
            m = r.start_min
            while m + p.session_minutes <= r.end_min:
                s = datetime.combine(d, time(), IST) + timedelta(minutes=m)
                e = s + length
                m += p.session_minutes + p.buffer_minutes
                if s < earliest or s > latest:
                    continue
                sm = (s - datetime.combine(d, time(), IST)).seconds // 60
                if any(x.start_min < sm + p.session_minutes and sm < x.end_min for x in day_exc):
                    continue
                hit = [
                    b for b in booked
                    if b.start < e + buf and s < b.start + timedelta(minutes=b.minutes) + buf
                ]
                out.append(Slot(
                    start=s,
                    taken=bool(hit),
                    mine=viewer_id is not None and any(b.client_id == viewer_id for b in hit),
                ))
    return out


def slot_json(s: Slot) -> dict:
    return {"start": iso(s.start), "taken": s.taken, "mine": s.mine}


# ── Codes ──────────────────────────────────────────────────────────────────


async def new_code(db: AsyncSession) -> str:
    while True:
        code = f"apt-{secrets.randbelow(9000) + 1000}"
        if not await db.scalar(select(Appointment.id).where(Appointment.code == code)):
            return code


async def appointment_by_code(db: AsyncSession, code: str) -> Appointment | None:
    return await db.scalar(select(Appointment).where(Appointment.code == code))


def short_time(dt: datetime) -> str:
    """"6:20 pm" in IST (portable: no %-I, which Windows lacks)."""
    return ist(dt).strftime("%I:%M %p").lstrip("0").lower()


async def joinable(db: AsyncSession, code: str, user: User) -> Appointment:
    """The appointment, if [user] is its member or professional and it can be
    joined now: upcoming, from JOIN_EARLY before the start until the end."""
    a = await appointment_by_code(db, code)
    if a is None or user.id not in (a.client_id, a.professional_id):
        raise HTTPException(404, "We couldn't find that appointment")
    at = now()
    if a.status != "upcoming":
        raise HTTPException(409, "This appointment can't be joined")
    if at < a.start - JOIN_EARLY:
        raise HTTPException(409, f"Join opens 10 minutes before the start, at {short_time(a.start - JOIN_EARLY)}.")
    if at >= a.start + timedelta(minutes=a.minutes):
        raise HTTPException(409, "This consultation has ended.")
    return a


async def ensure_relationship(
    db: AsyncSession, pro_id: uuid.UUID, client_id: uuid.UUID, reason: str = ""
) -> Relationship:
    rel = await db.scalar(
        select(Relationship).where(Relationship.professional_id == pro_id, Relationship.client_id == client_id)
    )
    if rel is None:
        rel = Relationship(professional_id=pro_id, client_id=client_id, reason=reason)
        db.add(rel)
        await db.flush()
    elif reason and not rel.reason:
        rel.reason = reason
    return rel


async def relationship(db: AsyncSession, pro_id: uuid.UUID, client_id: uuid.UUID) -> Relationship | None:
    return await db.scalar(
        select(Relationship).where(Relationship.professional_id == pro_id, Relationship.client_id == client_id)
    )


# ── Sharing grants (RBAC + ABAC, blueprint §11.3) ──────────────────────────


@dataclass
class Access:
    state: str  # active | expiring | paused | ended | none
    categories: list[str]
    expires_at: datetime | None = None
    granted_at: datetime | None = None
    changed_at: datetime | None = None
    consent: bool = True

    @property
    def can_see(self) -> bool:
        return self.state in ("active", "expiring")


async def access_for(db: AsyncSession, pro_id: uuid.UUID, client_id: uuid.UUID) -> Access:
    """What the professional may see of this client right now: the union
    of active, unexpired grants — and only while the member still consents
    to clinical sharing."""
    grants = (
        await db.execute(
            select(SharingGrant)
            .where(SharingGrant.professional_id == pro_id, SharingGrant.client_id == client_id)
            .order_by(SharingGrant.created_at)
        )
    ).scalars().all()
    if not grants:
        return Access("none", [])
    at = now()
    live = [g for g in grants if g.status == "active" and (g.expires_at is None or g.expires_at > at)]
    first = min(g.created_at for g in grants)
    changed = max((g.changed_at or g.created_at) for g in grants)
    if live:
        consent = await has_consent(db, client_id, Purpose.clinical_sharing)
        if not consent:
            return Access("paused", [], None, first, changed, consent=False)
        cats = sorted({c for g in live for c in g.categories}, key=CATEGORIES.index)
        exp = max((g.expires_at for g in live if g.expires_at), default=None)
        state = "expiring" if exp and exp - at < timedelta(days=7) else "active"
        return Access(state, cats, exp, first, changed)
    if any(g.status == "paused" for g in grants):
        return Access("paused", [], None, first, changed)
    return Access("ended", [], None, first, changed)


async def set_grant(
    db: AsyncSession, a: Appointment, categories: list[str], status: str = "active"
) -> SharingGrant | None:
    cats = [c for c in CATEGORIES if c in set(categories)]
    bad = set(categories) - set(CATEGORIES)
    if bad:
        raise HTTPException(422, "Choose from screening results, trends, AI summary or check-ins")
    if status not in ("active", "paused", "ended"):
        raise HTTPException(422, "Sharing can be active, paused or ended")
    g = await db.scalar(select(SharingGrant).where(SharingGrant.appointment_id == a.id))
    if status == "active" and cats and not await has_consent(db, a.client_id, Purpose.clinical_sharing):
        raise HTTPException(
            403, "Turn on sharing with professionals in your privacy settings first. You can stop it at any time."
        )
    if g is None:
        if not cats:
            return None
        g = SharingGrant(
            appointment_id=a.id, client_id=a.client_id, professional_id=a.professional_id,
            categories=cats, status=status,
            expires_at=a.start + timedelta(days=GRANT_DAYS),
        )
        db.add(g)
    else:
        g.categories = cats
        g.status = status if cats or status != "active" else "ended"
        g.changed_at = now()
        if g.status == "active" and (g.expires_at is None or g.expires_at < now()):
            g.expires_at = max(a.start, now()) + timedelta(days=GRANT_DAYS)
    await db.flush()
    return g


async def grant_for(db: AsyncSession, appointment_id: uuid.UUID) -> SharingGrant | None:
    return await db.scalar(select(SharingGrant).where(SharingGrant.appointment_id == appointment_id))


# ── Care plans ─────────────────────────────────────────────────────────────


async def plan_parts(db: AsyncSession, plan: CarePlan) -> tuple[list[CarePlanGoal], list[CarePlanTask]]:
    goals = (
        await db.execute(
            select(CarePlanGoal).where(CarePlanGoal.plan_id == plan.id).order_by(CarePlanGoal.position, CarePlanGoal.created_at)
        )
    ).scalars().all()
    tasks = (
        await db.execute(
            select(CarePlanTask).where(CarePlanTask.plan_id == plan.id).order_by(CarePlanTask.position, CarePlanTask.created_at)
        )
    ).scalars().all()
    return list(goals), list(tasks)


async def plan_json(db: AsyncSession, plan: CarePlan, *, for_client: bool) -> dict:
    goals, tasks = await plan_parts(db, plan)
    if for_client:
        tasks = [t for t in tasks if t.visible_to_client]
    return {
        "id": str(plan.id),
        "client_id": str(plan.client_id),
        "professional_id": str(plan.professional_id),
        "title": plan.title,
        "summary": plan.summary,
        "focus": plan.focus or [],
        "between_sessions": plan.between_sessions or [],
        "shared": plan.shared,
        "review_on": plan.review_on.isoformat() if plan.review_on else None,
        "review_label": plan.review_label,
        "updated_at": iso(plan.updated_at),
        "provenance": "clinician_diagnosis",
        "goals": [
            {"id": str(g.id), "title": g.title, "measure": g.measure, "progress": g.progress} for g in goals
        ],
        "tasks": [
            {
                "id": str(t.id), "title": t.title, "owner": t.owner, "due": t.due_label, "done": t.done,
                "visible_to_client": t.visible_to_client, "route": t.route,
            }
            for t in tasks
        ],
    }


async def plans_for_client(db: AsyncSession, client_id: uuid.UUID) -> list[CarePlan]:
    return list(
        (
            await db.execute(
                select(CarePlan)
                .where(CarePlan.client_id == client_id, CarePlan.shared.is_(True))
                .order_by(CarePlan.updated_at.desc())
            )
        ).scalars().all()
    )


async def plan_for(db: AsyncSession, pro_id: uuid.UUID, client_id: uuid.UUID) -> CarePlan | None:
    return await db.scalar(
        select(CarePlan).where(CarePlan.professional_id == pro_id, CarePlan.client_id == client_id)
    )


# ── Profiles ───────────────────────────────────────────────────────────────


async def profile_of(db: AsyncSession, user_id: uuid.UUID) -> ProfessionalProfile | None:
    return await db.scalar(select(ProfessionalProfile).where(ProfessionalProfile.user_id == user_id))


def profile_json(p: ProfessionalProfile, u: User) -> dict:
    return {
        "id": p.slug,
        "user_id": str(p.user_id),
        "professional_user_id": str(p.user_id),
        "name": u.full_name,
        "initials": "".join(w[0] for w in u.full_name.replace("Dr. ", "").split()[:2]).upper() or u.initials,
        "kind": p.kind,
        "kind_label": KIND_LABEL.get(p.kind, p.kind),
        "is_clinician": is_clinician(p.kind),
        "scope": SCOPE.get(p.kind, ""),
        "credentials": p.credentials,
        "registration": p.registration,
        "verified": p.verified,
        "verified_on": p.verified_on.isoformat() if p.verified_on else None,
        "languages": p.languages or [],
        "modes": p.modes or [],
        "fees": {m: fee_for(p, m) for m in (p.modes or [])},
        "fee_inr": p.fee_inr,
        "bio": p.bio,
        "city": p.city,
        "gender": p.gender,
        "focus": p.focus or [],
        "experience_years": p.experience_years,
        "session_minutes": p.session_minutes,
        "mode_minutes": {m: mode_minutes(p, m) for m in (p.modes or [])},
        "rating": p.rating,
        "reviews": p.reviews,
    }


async def users_by_id(db: AsyncSession, ids) -> dict[uuid.UUID, User]:
    ids = list({i for i in ids if i})
    if not ids:
        return {}
    rows = (await db.execute(select(User).where(User.id.in_(ids)))).scalars().all()
    return {u.id: u for u in rows}


async def appointments_between(
    db: AsyncSession, pro_id: uuid.UUID, client_id: uuid.UUID | None = None
) -> list[Appointment]:
    q = select(Appointment).where(Appointment.professional_id == pro_id)
    if client_id:
        q = q.where(Appointment.client_id == client_id)
    return list((await db.execute(q.order_by(Appointment.start))).scalars().all())


def appointment_core(a: Appointment, at: datetime) -> dict:
    end = a.start + timedelta(minutes=a.minutes)
    return {
        "id": a.code,
        "start": iso(a.start),
        "end": iso(end),
        "minutes": a.minutes,
        "mode": a.mode,
        "session_type": a.session_type,
        "fee_inr": a.fee_inr,
        # The professional's share: the listed fee less the platform fee. A
        # member's Pro discount never reduces it. Removed from member JSON.
        "payout_inr": (a.pricing or {}).get("professional_payout", a.fee_inr),
        "status": display_status(a, at),
        "payment_state": a.payment_state,
        "hold_expires_at": iso(a.hold_expires_at),
        "join_opens_at": iso(a.start - JOIN_EARLY),
        "join_open": a.status == "upcoming" and a.start - JOIN_EARLY <= at < end,
        "free_cancel_until": iso(a.start - FREE_CANCEL),
        "within_free_window": a.start - at >= FREE_CANCEL,
    }


async def next_appointment(db: AsyncSession, user_id: uuid.UUID) -> dict | None:
    """The member's next booked consultation that hasn't ended (paid, or
    payment pending), or None. For Home and reminders:
    {id, start, end, mode, status, professional_name, professional_user_id,
    join_opens_at, join_open, within_7_days}."""
    at = now()
    rows = (
        await db.execute(
            select(Appointment)
            .where(Appointment.client_id == user_id,
                   Appointment.status.in_(("upcoming", "pending_payment")),
                   Appointment.start > at - timedelta(hours=4))
            .order_by(Appointment.start)
        )
    ).scalars().all()
    for a in rows:
        if a.start + timedelta(minutes=a.minutes) <= at:
            continue
        if a.status == "pending_payment" and not holds_time(a, at):
            continue
        u = await db.get(User, a.professional_id)
        core = appointment_core(a, at)
        core.pop("payout_inr", None)
        return core | {
            "professional_name": u.full_name if u else "",
            "professional_user_id": str(a.professional_id),
            "within_7_days": a.start - at <= timedelta(days=7),
        }
    return None


# ── Pricing and payment (through billing orders) ────────────────────────────


def member_pays(a: Appointment) -> int:
    return int((a.pricing or {}).get("member_pays", a.fee_inr))


async def price(db: AsyncSession, user_id: uuid.UUID, list_fee: int, start: datetime | None = None) -> dict | None:
    return await billing.price_consultation(db, user_id, list_fee, start) if billing else None


async def reprice_for_payment(db: AsyncSession, a: Appointment) -> bool:
    """The Pro discount follows the plan at payment time: when the member's
    plan changed since booking (Pro ended, or Pro started), price again
    before an order is made. True when the price changed."""
    if not billing or a.pricing is None:
        return False
    fresh = await billing.price_consultation(db, a.client_id, a.fee_inr, a.start)
    if bool(fresh.get("pro")) == bool(a.pricing.get("pro")):
        return False
    from app.core.audit import audit

    before = member_pays(a)
    a.pricing = fresh
    await audit(db, "care.appointment.repriced", actor_id=a.client_id, actor_role="consumer",
                target_type="appointment", target_id=a.code,
                meta={"pro": bool(fresh.get("pro")), "from_inr": before, "to_inr": member_pays(a)})
    return True


async def pricing_json(db: AsyncSession, a: Appointment) -> dict:
    """What the member sees: list fee, Pro saving, what they pay."""
    p = a.pricing or {}
    out = {
        "list_fee_inr": int(p.get("list_fee", a.fee_inr)),
        "pro_saving_inr": int(p.get("discount", 0)),
        "you_pay_inr": member_pays(a),
        "pro": bool(p.get("pro", False)),
    }
    if billing and not out["pro"] and a.status == "pending_payment":
        out["save_with_pro_inr"] = await billing.save_with_pro(db, out["list_fee_inr"])
    if billing and out["pro"] and a.status == "pending_payment":
        # Pro ends before the session: the discount applies because payment
        # happens now (it's priced again if payment comes after Pro ends).
        out |= billing.pro_end_note(await billing.subscription(db, a.client_id), a.start)
    return out


LATE_TITLE = "Your booking was cancelled and refunded"


async def cancel_unpaid_late(db: AsyncSession, a: Appointment, *, actor_id, actor_role: str) -> None:
    """Cancels a booking whose payment didn't finish before its start time,
    and tells the member. Any money that arrives is refunded (the caller, or
    the "paid after cancelled" path of the billing event)."""
    from app.core.audit import audit

    a.status, a.cancelled_at, a.cancelled_by = "cancelled", now(), "system"
    await audit(db, "care.appointment.payment_too_late", actor_id=actor_id, actor_role=actor_role,
                target_type="appointment", target_id=a.code)
    try:
        from app.modules.notifications.service import notify
    except ImportError:
        return
    await notify(
        db, a.client_id, kind="care", title=LATE_TITLE,
        body=(f"Your payment for {ist(a.start).strftime('%d %b')}, {short_time(a.start)} didn't finish "
              "before the session time, so the booking was cancelled. Any amount taken is refunded in "
              "full, usually within 5 to 7 working days. You can book another time."),
        route=f"/appointments/{a.code}",
    )


async def _on_billing_event(db: AsyncSession, order, event: str, actor: User | None) -> None:
    """A consultation order changed state: move the appointment with it."""
    from app.core.audit import audit

    a = await appointment_by_code(db, order.reference)
    if a is None:
        return
    role = actor.role.value if actor else "system"
    actor_id = actor.id if actor else a.client_id
    if event == "paid":
        if a.status == "pending_payment" and now() >= a.start:
            # The payment cleared only after the session time began (a UPI
            # payment left pending, say): the member never had the session,
            # so cancel and give the money back.
            await cancel_unpaid_late(db, a, actor_id=actor_id, actor_role=role)
            a.payment_state = "paid"
            await billing.refund(db, order, actor)
        elif a.status == "pending_payment":
            a.status, a.payment_state = "upcoming", "paid"
            await audit(db, "care.payment.success", actor_id=actor_id, actor_role=role,
                        target_type="appointment", target_id=a.code)
        elif a.status == "cancelled":
            # Paid after the booking lapsed: give the money back.
            a.payment_state = "paid"
            await billing.refund(db, order, actor)
    elif event == "pending" and a.status == "pending_payment":
        a.payment_state = "pending"
        await audit(db, "care.payment.pending", actor_id=actor_id, actor_role=role,
                    target_type="appointment", target_id=a.code)
    elif event == "failed" and a.status == "pending_payment":
        a.payment_state = "failed"
        await audit(db, "care.payment.failed", actor_id=actor_id, actor_role=role,
                    target_type="appointment", target_id=a.code)
    elif event == "refunded" and a.payment_state != "refunded":
        a.payment_state = "refunded"


if billing:
    billing.on_order_event("consultation", _on_billing_event)


__all__ = [
    "IST", "CATEGORIES", "Access", "access_for", "compute_slots", "is_clinician", "plan_for", "plan_json",
    "relationship", "ensure_relationship", "next_appointment",
]
