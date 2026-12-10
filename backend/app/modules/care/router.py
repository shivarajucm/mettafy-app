"""/care: the member side of human care — find a verified professional,
book, pay (through billing orders: Razorpay or demo), share per appointment, join, cancel or move,
give feedback, read the clinician's care plan, and message."""

from datetime import date, datetime, timedelta

from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession

from app.ai.safety import crisis_resources, screen
from app.core.audit import audit
from app.core.db import get_db
from app.core.deps import consumer_only, current_user
from app.modules.identity.models import Role, User
from app.modules.safety.service import record_safety_event

from . import service as svc
from .service import billing
from .models import (
    Appointment,
    CarePlan,
    CarePlanTask,
    Feedback,
    Message,
    ProfessionalProfile,
    Relationship,
)
from .schemas import BookIn, FeedbackIn, MessageIn, NoteIn, PaymentIn, RescheduleIn, SharingIn

router = APIRouter(prefix="/care", tags=["care"])


async def _safety(db: AsyncSession, user: User, text: str, source: str) -> dict | None:
    r = screen(text)
    if r.tier == 1:
        await record_safety_event(db, user_id=user.id, source=source, tier=1, trigger="keyword_screen")
        return {"tier": 1, "resources": crisis_resources()}
    if r.tier == 2:
        await record_safety_event(db, user_id=user.id, source=source, tier=2, trigger="keyword_screen")
    return None


async def _verified(db: AsyncSession) -> list[tuple[ProfessionalProfile, User]]:
    rows = (
        await db.execute(
            select(ProfessionalProfile, User)
            .join(User, User.id == ProfessionalProfile.user_id)
            .where(ProfessionalProfile.verified.is_(True), User.role == Role.professional)
            .order_by(ProfessionalProfile.created_at)
        )
    ).all()
    return [(p, u) for p, u in rows]


async def _pro_by_slug(db: AsyncSession, slug: str) -> tuple[ProfessionalProfile, User]:
    row = (
        await db.execute(
            select(ProfessionalProfile, User)
            .join(User, User.id == ProfessionalProfile.user_id)
            .where(ProfessionalProfile.slug == slug, ProfessionalProfile.verified.is_(True))
        )
    ).first()
    if row is None:
        raise HTTPException(404, "We couldn't find that professional")
    return row[0], row[1]


def _today_ist() -> date:
    return svc.ist(svc.now()).date()


def _when_flags(slots: list[svc.Slot]) -> dict:
    today = _today_ist()
    week = today + timedelta(days=7)
    open_ = [s for s in slots if not s.taken]
    local = [svc.ist(s.start) for s in open_]
    return {
        "today": any(d.date() == today for d in local),
        "this_week": any(d.date() < week for d in local),
        "evenings": any(d.date() < week and d.hour >= 17 for d in local),
        "weekends": any(d.date() < week and d.weekday() >= 5 for d in local),
    }


def _next_slot(slots: list[svc.Slot]) -> str | None:
    for s in slots:
        if not s.taken or s.mine:
            return svc.iso(s.start)
    return None


async def _pro_card(db, p, u, viewer: User, *, with_slots: bool) -> dict:
    days = p.window_weeks * 7
    slots = await svc.compute_slots(db, p, start_day=_today_ist(), days=days, viewer_id=viewer.id)
    out = svc.profile_json(p, u) | {
        "next_slot": _next_slot(slots),
        "open": _when_flags(slots),
    }
    if with_slots:
        out["slots"] = [svc.slot_json(s) for s in slots]
    return out


@router.get("/professionals")
async def list_professionals(
    q: str = "",
    kind: str | None = None,
    mode: str | None = None,
    language: str | None = None,
    fee_max: int | None = None,
    gender: str | None = None,
    when: str | None = None,
    slots: bool = True,
    user: User = Depends(current_user),
    db: AsyncSession = Depends(get_db),
):
    """Verified professionals only. Filters are optional; scope of practice
    is part of every card."""
    out = []
    words = q.lower().split()
    modes = set(mode.split(",")) if mode else set()
    langs = set(language.split(",")) if language else set()
    whens = set(when.split(",")) if when else set()
    for p, u in await _verified(db):
        hay = " ".join([u.full_name, svc.KIND_LABEL.get(p.kind, ""), p.credentials, p.city,
                        *(p.languages or []), *(p.focus or [])]).lower()
        if words and not all(w in hay for w in words):
            continue
        if kind and p.kind != kind:
            continue
        if modes and not modes & set(p.modes or []):
            continue
        if langs and not langs & set(p.languages or []):
            continue
        if fee_max is not None and p.fee_inr > fee_max:
            continue
        if gender and p.gender != gender:
            continue
        card = await _pro_card(db, p, u, user, with_slots=slots)
        if whens and not all(card["open"].get(w, False) for w in whens):
            continue
        out.append(card)
    return out


@router.get("/professionals/{slug}")
async def get_professional(slug: str, user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    p, u = await _pro_by_slug(db, slug)
    return await _pro_card(db, p, u, user, with_slots=True)


@router.get("/professionals/{slug}/slots")
async def get_slots(
    slug: str,
    start: date | None = None,
    days: int = 7,
    user: User = Depends(current_user),
    db: AsyncSession = Depends(get_db),
):
    p, _ = await _pro_by_slug(db, slug)
    slots = await svc.compute_slots(
        db, p, start_day=start or _today_ist(), days=max(1, min(days, 60)), viewer_id=user.id
    )
    return [svc.slot_json(s) for s in slots]


# ── Appointments ───────────────────────────────────────────────────────────


async def _appointment_json(db: AsyncSession, a: Appointment, viewer: User) -> dict:
    p = await svc.profile_of(db, a.professional_id)
    u = await db.get(User, a.professional_id)
    g = await svc.grant_for(db, a.id)
    fb = await db.scalar(select(Feedback.id).where(Feedback.appointment_id == a.id))
    at = svc.now()
    core = svc.appointment_core(a, at)
    core.pop("payout_inr", None)  # the professional's share is theirs to see
    return core | {
        "pricing": await svc.pricing_json(db, a),
        "professional": svc.profile_json(p, u) if p and u else None,
        "professional_user_id": str(a.professional_id),
        "note": a.note,
        "share": {
            "categories": g.categories if g else [],
            "status": g.status if g else "none",
            "expires_at": svc.iso(g.expires_at) if g else None,
        },
        "feedback_given": fb is not None,
        "can_feedback": fb is None and core["status"] == "completed",
    }


async def _own(db: AsyncSession, code: str, user: User) -> Appointment:
    a = await svc.appointment_by_code(db, code)
    if a is None or a.client_id != user.id:
        raise HTTPException(404, "We couldn't find that appointment")
    return a


@router.get("/appointments")
async def my_appointments(user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    rows = (
        await db.execute(select(Appointment).where(Appointment.client_id == user.id).order_by(Appointment.start))
    ).scalars().all()
    at = svc.now()
    out = []
    for a in rows:
        # An abandoned checkout (hold lapsed, nothing paid) is not shown.
        if a.status == "pending_payment" and not svc.holds_time(a, at) and a.payment_state != "failed":
            continue
        out.append(await _appointment_json(db, a, user))
    return out


@router.get("/appointments/{code}")
async def get_appointment(code: str, user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    return await _appointment_json(db, await _own(db, code, user), user)


@router.post("/appointments", status_code=201)
async def book(body: BookIn, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    """Holds the slot for 10 minutes while payment completes. 409 when
    someone else got there first."""
    p, _ = await _pro_by_slug(db, body.professional)
    # Serialise bookings for this professional.
    await db.execute(select(ProfessionalProfile.id).where(ProfessionalProfile.id == p.id).with_for_update())
    if body.mode not in (p.modes or []):
        raise HTTPException(422, "This professional doesn't offer that kind of consultation")
    start = body.start if body.start.tzinfo else body.start.replace(tzinfo=svc.IST)
    day = svc.ist(start).date()
    slots = await svc.compute_slots(db, p, start_day=day, days=1, viewer_id=user.id)
    match = [s for s in slots if s.start == start]
    if not match:
        raise HTTPException(400, "That time isn't open for booking. Choose another time.")
    if match[0].taken:
        raise HTTPException(409, "That time was just booked by someone else. Choose another time.")
    safety = await _safety(db, user, body.note, "care") if body.note.strip() else None
    fee = svc.fee_for(p, body.mode)
    a = Appointment(
        code=await svc.new_code(db),
        client_id=user.id,
        professional_id=p.user_id,
        start=start,
        minutes=svc.mode_minutes(p, body.mode),
        mode=body.mode,
        session_type="follow_up" if await svc.relationship(db, p.user_id, user.id) else "initial",
        fee_inr=fee,
        pricing=await svc.price(db, user.id, fee, start),
        status="pending_payment",
        payment_state="unpaid",
        hold_expires_at=svc.now() + svc.HOLD,
        note=body.note.strip(),
    )
    db.add(a)
    await db.flush()
    await svc.ensure_relationship(db, p.user_id, user.id, body.note.strip())
    if body.share:
        await svc.set_grant(db, a, body.share)
        await audit(db, "care.share.granted", actor_id=user.id, actor_role="consumer",
                    target_type="appointment", target_id=a.code, meta={"categories": sorted(body.share)})
    await audit(db, "care.appointment.booked", actor_id=user.id, actor_role="consumer",
                target_type="appointment", target_id=a.code)
    await db.commit()
    out = await _appointment_json(db, a, user)
    if safety:
        out["safety"] = safety
    return out


async def _payable(db: AsyncSession, code: str, user: User) -> Appointment:
    """The member's appointment, still waiting for payment, with its hold
    renewed if the slot is still free."""
    a = await _own(db, code, user)
    if a.status != "pending_payment":
        raise HTTPException(409, "This appointment doesn't need payment")
    at = svc.now()
    if at >= a.start:
        # Too late to pay: the session time has started. If an earlier
        # payment is still in flight and clears later, it is refunded.
        await svc.cancel_unpaid_late(db, a, actor_id=user.id, actor_role=user.role.value)
        await db.commit()
        raise HTTPException(409, "The time for this session has passed, so it can't be paid for now. "
                                 "Nothing more will be taken, and anything already taken is refunded. "
                                 "Choose another time.")
    if a.payment_state != "pending" and a.hold_expires_at and a.hold_expires_at < at:
        # Hold lapsed: only continue if the slot is still free.
        p = await svc.profile_of(db, a.professional_id)
        slots = await svc.compute_slots(db, p, start_day=svc.ist(a.start).date(), days=1, ignore=a.id)
        if not any(s.start == a.start and not s.taken for s in slots):
            a.status = "cancelled"
            a.cancelled_at = at
            await db.commit()
            raise HTTPException(409, "That time was booked by someone else while payment was open. Choose another time.")
        a.hold_expires_at = at + svc.HOLD
    return a


async def _order(db: AsyncSession, a: Appointment, user: User):
    await svc.reprice_for_payment(db, a)
    return await billing.order_for(db, user, "consultation", a.code, svc.member_pays(a) * 100,
                                   f"Consultation {a.code}")


@router.post("/appointments/{code}/checkout")
async def checkout(code: str, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    """Opens a payment order for what the member pays (after any Pro
    saving). Razorpay Checkout uses it; the result goes to /billing/verify."""
    if billing is None:
        raise HTTPException(409, "Use the payment step to pay for this appointment")
    a = await _payable(db, code, user)
    _, out = await _order(db, a, user)
    await db.commit()
    return out | {"appointment": a.code}


@router.post("/appointments/{code}/payment")
async def pay(code: str, body: PaymentIn, user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    """Demo payment: records the chosen answer through a demo billing
    order. With Razorpay keys set, pay through /checkout instead. No card
    data is ever sent to or kept by Mettafy."""
    if billing is not None and billing.payment_mode() != "demo":
        raise HTTPException(409, "Pay through the secure checkout. Demo payments are switched off.")
    a = await _payable(db, code, user)
    if billing is not None:
        order, _ = await _order(db, a, user)
        await billing.demo_outcome(db, order, body.outcome, user)
    else:
        if body.outcome == "success":
            a.status, a.payment_state = "upcoming", "paid"
        elif body.outcome == "pending":
            a.payment_state = "pending"
        else:
            a.payment_state = "failed"
        await audit(db, f"care.payment.{body.outcome}", actor_id=user.id, actor_role=user.role.value,
                    target_type="appointment", target_id=a.code)
    await db.commit()
    return await _appointment_json(db, a, user)


@router.post("/appointments/{code}/payment/check")
async def check_payment(code: str, user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    """Asks the gateway again (demo: a pending payment goes through)."""
    a = await _own(db, code, user)
    if a.status == "pending_payment" and a.payment_state in ("pending", "unpaid", "failed"):
        if billing is not None:
            order = await billing.open_order(db, user.id, "consultation", a.code)
            if order is not None:
                await billing.refresh(db, order, user)
        elif a.payment_state == "pending" and svc.now() >= a.start:
            await svc.cancel_unpaid_late(db, a, actor_id=user.id, actor_role=user.role.value)
            a.payment_state = "refunded"
        elif a.payment_state == "pending":
            a.status, a.payment_state = "upcoming", "paid"
            await audit(db, "care.payment.success", actor_id=user.id, actor_role=user.role.value,
                        target_type="appointment", target_id=a.code)
        await db.commit()
    return await _appointment_json(db, a, user)


@router.post("/appointments/{code}/cancel")
async def cancel(code: str, user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    a = await _own(db, code, user)
    at = svc.now()
    if a.status == "cancelled":
        raise HTTPException(409, "This appointment is already cancelled")
    if a.status in ("completed", "no_show") or a.start + timedelta(minutes=a.minutes) <= at:
        raise HTTPException(409, "This consultation has already happened")
    free = a.start - at >= svc.FREE_CANCEL
    refund = free and a.payment_state == "paid"
    a.status, a.cancelled_at, a.cancelled_by = "cancelled", at, "client"
    if refund:
        if billing is not None:
            # Razorpay: the refunds API. If it fails, nothing is cancelled yet.
            await billing.refund_reference(db, "consultation", a.code, user)
        a.payment_state = "refunded"
    g = await svc.grant_for(db, a.id)
    if g and g.status != "ended":
        g.status, g.changed_at = "ended", at
    await audit(db, "care.appointment.cancelled", actor_id=user.id, actor_role=user.role.value,
                target_type="appointment", target_id=a.code, meta={"refund": refund})
    await db.commit()
    return await _appointment_json(db, a, user) | {"refund": refund}


@router.post("/appointments/{code}/reschedule")
async def reschedule(code: str, body: RescheduleIn, user: User = Depends(current_user),
                     db: AsyncSession = Depends(get_db)):
    a = await _own(db, code, user)
    at = svc.now()
    if a.status not in ("upcoming", "pending_payment"):
        raise HTTPException(409, "Only upcoming appointments can be moved")
    if a.start <= at:
        raise HTTPException(409, "This consultation has already started")
    late = a.start - at < svc.FREE_CANCEL
    if late and (a.late_reschedules or 0) >= 1:
        raise HTTPException(409, "This was already moved once inside 24 hours, so it can't be moved again. "
                                 "You can still cancel.")
    p = await svc.profile_of(db, a.professional_id)
    await db.execute(select(ProfessionalProfile.id).where(ProfessionalProfile.id == p.id).with_for_update())
    mode = body.mode or a.mode
    if mode not in (p.modes or []):
        raise HTTPException(422, "This professional doesn't offer that kind of consultation")
    start = body.start if body.start.tzinfo else body.start.replace(tzinfo=svc.IST)
    slots = await svc.compute_slots(db, p, start_day=svc.ist(start).date(), days=1, ignore=a.id)
    match = [s for s in slots if s.start == start]
    if not match:
        raise HTTPException(400, "That time isn't open for booking. Choose another time.")
    if match[0].taken:
        raise HTTPException(409, "That time was just booked by someone else. Choose another time.")
    a.start, a.mode, a.minutes = start, mode, svc.mode_minutes(p, mode)
    if late:
        a.late_reschedules = (a.late_reschedules or 0) + 1
    g = await svc.grant_for(db, a.id)
    if g and g.status == "active":
        g.expires_at = start + timedelta(days=svc.GRANT_DAYS)
    await audit(db, "care.appointment.rescheduled", actor_id=user.id, actor_role=user.role.value,
                target_type="appointment", target_id=a.code)
    await db.commit()
    return await _appointment_json(db, a, user)


@router.get("/appointments/{code}/join")
async def join(code: str, user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    """Member or professional. Opens 10 minutes before the start. The call
    itself runs through /care/appointments/{code}/call/* (app/modules/calls)."""
    a = await svc.joinable(db, code, user)
    end = a.start + timedelta(minutes=a.minutes)
    await audit(db, "care.consultation.joined", actor_id=user.id, actor_role=user.role.value,
                target_type="appointment", target_id=a.code)
    await db.commit()
    return {"room": f"mettafy-{a.code}", "mode": a.mode, "starts_at": svc.iso(a.start), "ends_at": svc.iso(end)}


@router.put("/appointments/{code}/note")
async def set_note(code: str, body: NoteIn, user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    a = await _own(db, code, user)
    safety = await _safety(db, user, body.text, "care") if body.text.strip() else None
    a.note = body.text.strip()
    await db.commit()
    out = await _appointment_json(db, a, user)
    if safety:
        out["safety"] = safety
    return out


@router.put("/appointments/{code}/sharing")
async def set_sharing(code: str, body: SharingIn, user: User = Depends(current_user),
                      db: AsyncSession = Depends(get_db)):
    """Choose, pause or end what this professional can see. Revocable at
    any time; their own notes stay theirs."""
    a = await _own(db, code, user)
    if a.status == "cancelled" and body.status == "active" and body.categories:
        raise HTTPException(409, "This appointment is cancelled, so nothing is shared")
    g = await svc.set_grant(db, a, body.categories, body.status)
    action = {"active": "care.share.granted", "paused": "care.share.paused", "ended": "care.share.ended"}[
        g.status if g else "ended"]
    await audit(db, action, actor_id=user.id, actor_role=user.role.value, target_type="appointment",
                target_id=a.code, meta={"categories": sorted(body.categories)})
    await db.commit()
    return await _appointment_json(db, a, user)


@router.post("/appointments/{code}/feedback", status_code=201)
async def feedback(code: str, body: FeedbackIn, user: User = Depends(current_user),
                   db: AsyncSession = Depends(get_db)):
    a = await _own(db, code, user)
    if svc.display_status(a, svc.now()) != "completed":
        raise HTTPException(409, "Feedback opens after the consultation")
    if await db.scalar(select(Feedback.id).where(Feedback.appointment_id == a.id)):
        raise HTTPException(409, "Thanks, you've already shared feedback for this consultation")
    safety = await _safety(db, user, body.comment, "care") if body.comment.strip() else None
    db.add(Feedback(appointment_id=a.id, client_id=user.id, rating=body.rating,
                    comment=body.comment.strip(), concern=body.concern))
    await audit(db, "care.feedback.concern" if body.concern else "care.feedback.given", actor_id=user.id,
                actor_role=user.role.value, target_type="appointment", target_id=a.code,
                meta={"rating": body.rating})
    await db.commit()
    out = {"ok": True, "concern_logged": body.concern}
    if safety:
        out["safety"] = safety
    return out


# ── Care plan (read-only for the member, except their own tasks) ───────────


@router.get("/plan")
async def my_plan(user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    plans = await svc.plans_for_client(db, user.id)
    if not plans:
        return None
    plan = plans[0]
    p = await svc.profile_of(db, plan.professional_id)
    u = await db.get(User, plan.professional_id)
    return await svc.plan_json(db, plan, for_client=True) | {
        "author": svc.profile_json(p, u) if p and u else None
    }


@router.post("/plan/tasks/{task_id}/toggle")
async def toggle_task(task_id: str, user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    t = await db.get(CarePlanTask, _uuid(task_id))
    plan = await db.get(CarePlan, t.plan_id) if t else None
    if t is None or plan is None or plan.client_id != user.id or not plan.shared or not t.visible_to_client:
        raise HTTPException(404, "We couldn't find that task")
    if t.owner != "client":
        raise HTTPException(403, "Only your own tasks can be ticked. This one belongs to your clinician.")
    t.done = not t.done
    await db.commit()
    return {"id": str(t.id), "done": t.done}


def _uuid(s: str):
    import uuid as _u
    try:
        return _u.UUID(s)
    except ValueError:
        raise HTTPException(404, "Not found") from None


# ── Messages ───────────────────────────────────────────────────────────────


def message_json(m: Message) -> dict:
    return {
        "id": str(m.id), "from_professional": m.from_professional, "text": m.body,
        "at": svc.iso(m.created_at), "read": m.read_at is not None,
    }


@router.get("/messages")
async def my_threads(user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    rels = (await db.execute(select(Relationship).where(Relationship.client_id == user.id))).scalars().all()
    out = []
    for r in rels:
        p = await svc.profile_of(db, r.professional_id)
        u = await db.get(User, r.professional_id)
        msgs = (
            await db.execute(select(Message).where(Message.relationship_id == r.id).order_by(Message.created_at))
        ).scalars().all()
        out.append({"professional": svc.profile_json(p, u) if p and u else None,
                    "messages": [message_json(m) for m in msgs]})
    return out


@router.post("/messages/{slug}", status_code=201)
async def send_message(slug: str, body: MessageIn, user: User = Depends(current_user),
                       db: AsyncSession = Depends(get_db)):
    p, _ = await _pro_by_slug(db, slug)
    rel = await svc.relationship(db, p.user_id, user.id)
    if rel is None:
        raise HTTPException(403, "You can message a professional after booking with them")
    safety = await _safety(db, user, body.text, "care")
    m = Message(relationship_id=rel.id, sender_id=user.id, from_professional=False, body=body.text.strip())
    db.add(m)
    # Mark the professional's messages as read.
    for x in (await db.execute(select(Message).where(Message.relationship_id == rel.id,
                                                     Message.from_professional.is_(True),
                                                     Message.read_at.is_(None)))).scalars().all():
        x.read_at = svc.now()
    await audit(db, "care.message.sent", actor_id=user.id, actor_role=user.role.value,
                target_type="care_relationship", target_id=rel.id)
    await db.commit()
    out = message_json(m)
    if safety:
        out["safety"] = safety
    return out


__all__ = ["router", "message_json", "datetime"]
