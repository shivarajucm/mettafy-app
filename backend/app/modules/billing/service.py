"""Billing logic other modules may call:

    is_pro(db, user_id) -> bool
    entitlements(db, user_id) -> dict
    price_consultation(db, user_id, list_fee_inr) -> dict
    on_order_event(purpose, handler)     handler(db, order, event, actor)

Payments go through Razorpay (test mode) when keys are set, otherwise a demo
gateway where nothing is charged. Crisis help, safety resources, check-ins,
existing appointments and data export/deletion are never behind Pro."""

import calendar
import hashlib
import hmac
import logging
import math
import secrets
import uuid
from collections.abc import Awaitable, Callable
from datetime import datetime, timedelta, timezone

import httpx
from fastapi import HTTPException
from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.audit import audit
from app.core.config import settings
from app.core.db import utcnow
from app.modules.identity.models import User

from .models import BillingSettings, Order, Plan, Reminder, Subscription

log = logging.getLogger("mettafy.billing")

RAZORPAY_API = "https://api.razorpay.com/v1"
PLAN_NAME = "Mettafy Pro"
DEFAULT_PRICES = {"monthly": 29_900, "yearly": 249_900}  # paise
PLAN_MONTHS = {"monthly": 1, "yearly": 12}
DEFAULT_PLATFORM_BPS = 2000
DEFAULT_DISCOUNT_BPS = 1500
DEMO_LABEL = "Demo payment — no money moves"

PERKS = [
    "In-depth assessments: the full picture and the in-depth version of each guided check",
    "Guided programmes for sleep, a calmer mind and stress (day 1 of each is free)",
    "The full practice library: longer yoga flows, sleep stories and deeper meditations",
    "15% off every consultation with a professional",
    "Long-term insights: the 3-month view and quarterly report",
]
FREE_PERKS = [
    "Daily check-ins and mood tracking",
    "Weekly and monthly insights and reports",
    "Mood and worry checks, and the standard guided assessments",
    "Breathing, grounding and the shorter yoga, meditation and sleep sessions",
    "Booking professionals at their listed fee",
    "Help now, crisis lines and grounding exercises",
    "Export or delete your data at any time",
]
SAFETY_NOTE = "Crisis help is always free — on any plan, signed in or not."
UPGRADE_INSIGHTS = "The 3-month view and quarterly report come with Mettafy Pro. Week and month stay free."

PRO_RANGES = ("quarter",)


# ── gateway mode ─────────────────────────────────────────────────────────────


def payment_mode() -> str:
    """razorpay | demo | misconfigured (a live key outside production, or a
    half-filled key pair)."""
    kid, secret = settings.razorpay_key_id.strip(), settings.razorpay_key_secret.strip()
    if not kid and not secret:
        return "demo"
    if not kid or not secret:
        return "misconfigured"
    if kid.startswith("rzp_live_") and settings.env != "production":
        return "misconfigured"
    return "razorpay"


if payment_mode() == "misconfigured":
    log.error("Razorpay is not started: a live key (rzp_live_) needs ENV=production, and both "
              "RAZORPAY_KEY_ID and RAZORPAY_KEY_SECRET must be set. Payments are switched off.")


def _require_mode() -> str:
    mode = payment_mode()
    if mode == "misconfigured":
        raise HTTPException(503, "Payments aren't set up correctly right now. Nothing has been charged.")
    return mode


def _auth() -> tuple[str, str]:
    return settings.razorpay_key_id.strip(), settings.razorpay_key_secret.strip()


def _http() -> httpx.AsyncClient:
    """The client for Razorpay's REST API (tests swap in a mock transport)."""
    return httpx.AsyncClient(timeout=15)


async def _razorpay(method: str, path: str, json: dict | None = None) -> dict:
    try:
        async with _http() as c:
            r = await c.request(method, f"{RAZORPAY_API}{path}", json=json, auth=_auth())
    except httpx.HTTPError:
        raise HTTPException(502, "We couldn't reach the payment provider. Nothing has been charged.") from None
    if r.status_code >= 400:
        log.warning("razorpay %s %s -> %s", method, path, r.status_code)
        raise HTTPException(502, "The payment provider didn't accept that request. Nothing has been charged.")
    return r.json()


# ── settings and plans ───────────────────────────────────────────────────────


async def get_settings(db: AsyncSession) -> BillingSettings:
    s = await db.scalar(select(BillingSettings).limit(1))
    if s is None:
        s = BillingSettings(platform_fee_bps=DEFAULT_PLATFORM_BPS, pro_discount_bps=DEFAULT_DISCOUNT_BPS)
        db.add(s)
        await db.flush()
    return s


async def get_plans(db: AsyncSession) -> dict[str, Plan]:
    rows = {p.code: p for p in (await db.execute(select(Plan))).scalars().all()}
    for code, paise in DEFAULT_PRICES.items():
        if code not in rows:
            rows[code] = Plan(code=code, price_paise=paise, active=True)
            db.add(rows[code])
    await db.flush()
    return rows


def plans_json(plans: dict[str, Plan]) -> list[dict]:
    monthly = plans["monthly"].price_paise
    out = []
    for code in ("monthly", "yearly"):
        p = plans[code]
        item = {
            "code": code,
            "name": f"{PLAN_NAME} — {'monthly' if code == 'monthly' else 'yearly'}",
            "period": "month" if code == "monthly" else "year",
            "price_paise": p.price_paise,
            "price_inr": p.price_paise // 100,
            "active": p.active,
        }
        if code == "yearly":
            full = monthly * 12
            saving = max(0, full - p.price_paise)
            item |= {
                "monthly_equivalent_inr": round(p.price_paise / 12 / 100),
                "saving_inr": saving // 100,
                "saving_percent": round(saving * 100 / full) if full else 0,
            }
        out.append(item)
    return out


# ── subscriptions ────────────────────────────────────────────────────────────


def add_months(dt: datetime, months: int) -> datetime:
    m = dt.month - 1 + months
    y, m = dt.year + m // 12, m % 12 + 1
    return dt.replace(year=y, month=m, day=min(dt.day, calendar.monthrange(y, m)[1]))


async def subscription(db: AsyncSession, user_id: uuid.UUID) -> Subscription | None:
    return await db.scalar(select(Subscription).where(Subscription.user_id == user_id))


def _live(s: Subscription | None, at: datetime | None = None) -> bool:
    return bool(s and s.status in ("active", "cancelled") and s.current_period_end > (at or utcnow()))


async def expire_if_due(db: AsyncSession, s: Subscription | None, *, at: datetime | None = None,
                        source: str = "lazy") -> Subscription | None:
    """Expiry on read (lazy) or by the hourly job: the caller commits."""
    if s and s.status in ("active", "cancelled") and s.current_period_end <= (at or utcnow()):
        s.status = "expired"
        meta = {"plan": s.plan} if source == "lazy" else {"plan": s.plan, "source": source}
        await audit(db, "billing.subscription.expired", actor_id=s.user_id,
                    actor_role=None if source == "lazy" else "system", target_type="subscription",
                    target_id=s.id, meta=meta)
    return s


async def is_pro(db: AsyncSession, user_id: uuid.UUID) -> bool:
    return _live(await subscription(db, user_id))


async def entitlements(db: AsyncSession, user_id: uuid.UUID) -> dict:
    pro = await is_pro(db, user_id)
    rates = await get_settings(db)
    return {
        "pro": pro,
        "consultation_discount_rate": rates.pro_discount_bps / 10_000 if pro else 0.0,
        "long_term_insights": pro,
        "insight_ranges": ["week", "month", "quarter"] if pro else ["week", "month"],
        "report_periods": ["week", "month", "quarter"] if pro else ["week", "month"],
        "in_depth_assessments": pro,
        "programmes": "all" if pro else "first_day",
        "premium_library": pro,
        # Never gated, on any plan.
        "crisis_support": True,
        "check_ins": True,
        "data_export_and_deletion": True,
    }


async def can_use_range(db: AsyncSession, user_id: uuid.UUID, rng: str) -> bool:
    return rng not in PRO_RANGES or await is_pro(db, user_id)


async def activate(db: AsyncSession, user_id: uuid.UUID, plan: str, *, actor_role: str | None = "consumer",
                   order: Order | None = None) -> Subscription:
    """Prepaid period: from now, or from the current period end when renewing
    early. No auto-renew."""
    at = utcnow()
    s = await subscription(db, user_id)
    months = PLAN_MONTHS[plan]
    if s is not None and _live(s, at):
        s.current_period_end = add_months(s.current_period_end, months)
        action = "billing.subscription.extended"
    else:
        if s is None:
            s = Subscription(user_id=user_id, current_period_start=at, current_period_end=at)
            db.add(s)
        s.current_period_start = at
        s.current_period_end = add_months(at, months)
        action = "billing.subscription.started"
    s.plan, s.status, s.cancel_at_period_end = plan, "active", False
    await db.flush()
    await audit(db, action, actor_id=user_id, actor_role=actor_role, target_type="subscription",
                target_id=s.id, meta={"plan": plan, "order": order.receipt if order else None,
                                      "period_end": s.current_period_end.isoformat()})
    return s


def subscription_json(s: Subscription | None) -> dict | None:
    if s is None:
        return None
    return {
        "plan": s.plan,
        "status": s.status,
        "current_period_start": s.current_period_start.isoformat(),
        "current_period_end": s.current_period_end.isoformat(),
        "cancel_at_period_end": s.cancel_at_period_end,
        "auto_renew": False,
    }


async def me(db: AsyncSession, user: User) -> dict:
    s = await expire_if_due(db, await subscription(db, user.id))
    pro = _live(s)
    return {
        "plan": "pro" if pro else "free",
        "name": PLAN_NAME if pro else "Free",
        "subscription": subscription_json(s),
        "period_end": s.current_period_end.isoformat() if pro else None,
        "entitlements": await entitlements(db, user.id),
        "payment_mode": payment_mode(),
        "demo_label": DEMO_LABEL if payment_mode() == "demo" else None,
        "safety_note": SAFETY_NOTE,
    }


# ── consultation pricing ─────────────────────────────────────────────────────


def quote(list_fee_inr: int, platform_bps: int, discount_bps: int, pro: bool) -> dict:
    """Whole rupees, rounded in the member's favour. The professional's
    payout ignores the discount: Mettafy funds it from its platform fee."""
    list_fee = max(0, int(list_fee_inr))
    platform_fee = math.floor(list_fee * platform_bps / 10_000 + 0.5)
    discount = min(math.ceil(list_fee * discount_bps / 10_000), platform_fee) if pro else 0
    return {
        "list_fee": list_fee,
        "discount": discount,
        "member_pays": list_fee - discount,
        "platform_fee": platform_fee,
        "professional_payout": list_fee - platform_fee,
        "mettafy_net": platform_fee - discount,
        "pro": pro,
        "platform_fee_rate": platform_bps / 10_000,
        "discount_rate": discount_bps / 10_000 if pro else 0.0,
    }


async def price_consultation(db: AsyncSession, user_id: uuid.UUID, list_fee_inr: int,
                             session_start: datetime | None = None) -> dict:
    """The price if paid now. With `session_start`: when Pro ends before the
    session, says so (`pro_ends_before_session`, `pro_period_end`) — the
    discount still applies, because it follows the plan at payment time."""
    rates = await get_settings(db)
    s = await subscription(db, user_id)
    pro = _live(s)
    out = quote(list_fee_inr, rates.platform_fee_bps, rates.pro_discount_bps, pro)
    out |= pro_end_note(s, session_start) if pro else {}
    return out


def pro_end_note(s: Subscription | None, session_start: datetime | None) -> dict:
    """{pro_ends_before_session, pro_period_end} when a live Pro period ends
    before the session starts; {} otherwise."""
    if session_start is not None and session_start.tzinfo is None:
        session_start = session_start.replace(tzinfo=timezone.utc)
    if s is None or session_start is None or not _live(s) or s.current_period_end >= session_start:
        return {}
    return {"pro_ends_before_session": True, "pro_period_end": s.current_period_end.isoformat()}


async def save_with_pro(db: AsyncSession, list_fee_inr: int) -> int:
    rates = await get_settings(db)
    return quote(list_fee_inr, rates.platform_fee_bps, rates.pro_discount_bps, True)["discount"]


# ── orders ──────────────────────────────────────────────────────────────────

Handler = Callable[[AsyncSession, Order, str, User | None], Awaitable[None]]
_handlers: dict[str, Handler] = {}


def on_order_event(purpose: str, handler: Handler) -> None:
    """Another module (care) reacts to its orders: event is
    paid | pending | failed | refunded."""
    _handlers[purpose] = handler


async def _dispatch(db: AsyncSession, order: Order, event: str, actor: User | None) -> None:
    if order.purpose == "subscription" and event == "paid":
        await activate(db, order.user_id, order.reference, order=order,
                       actor_role=actor.role.value if actor else None)
    h = _handlers.get(order.purpose)
    if h is not None:
        await h(db, order, event, actor)


async def _set(db: AsyncSession, order: Order, status: str, actor: User | None, **meta) -> bool:
    """Moves an order to a new state, idempotently. A paid order only moves
    to refunded; a refunded one never moves."""
    if order.status == status:
        return False
    if order.status == "refunded" or (order.status == "paid" and status != "refunded"):
        return False
    order.status = status
    if status == "paid":
        order.paid_at = utcnow()
    if status == "refunded":
        order.refunded_at = utcnow()
    await audit(db, f"billing.order.{status}", actor_id=actor.id if actor else order.user_id,
                actor_role=actor.role.value if actor else "system", target_type="billing_order",
                target_id=order.receipt,
                meta={"purpose": order.purpose, "reference": order.reference, "provider": order.provider,
                      "amount_paise": order.amount_paise, **meta})
    await _dispatch(db, order, status, actor)
    return True


async def mark_paid(db, order: Order, payment_id: str | None, actor: User | None = None) -> bool:
    if payment_id and not order.provider_payment_id:
        order.provider_payment_id = payment_id
    return await _set(db, order, "paid", actor)


async def mark_failed(db, order: Order, actor: User | None = None) -> bool:
    return await _set(db, order, "failed", actor)


async def mark_pending(db, order: Order, actor: User | None = None) -> bool:
    return await _set(db, order, "pending", actor)


async def create_order(db: AsyncSession, user: User, purpose: str, reference: str, amount_paise: int,
                       description: str) -> tuple[Order, dict]:
    mode = _require_mode()
    receipt = f"mf-{secrets.token_hex(6)}"
    if mode == "razorpay":
        r = await _razorpay("POST", "/orders", {
            "amount": amount_paise, "currency": "INR", "receipt": receipt,
            "notes": {"purpose": purpose, "reference": reference},
        })
        provider_order_id = r["id"]
    else:
        provider_order_id = f"demo_{secrets.token_hex(8)}"
    order = Order(user_id=user.id, purpose=purpose, reference=reference, amount_paise=amount_paise,
                  currency="INR", provider=mode, provider_order_id=provider_order_id, status="created",
                  receipt=receipt)
    db.add(order)
    await db.flush()
    await audit(db, "billing.order.created", actor_id=user.id, actor_role=user.role.value,
                target_type="billing_order", target_id=receipt,
                meta={"purpose": purpose, "reference": reference, "provider": mode, "amount_paise": amount_paise})
    return order, checkout_json(order, user, description)


async def open_order(db: AsyncSession, user_id: uuid.UUID, purpose: str, reference: str) -> Order | None:
    """The latest unfinished order for this thing, in the current gateway."""
    return await db.scalar(
        select(Order).where(Order.user_id == user_id, Order.purpose == purpose, Order.reference == reference,
                            Order.status.in_(("created", "pending", "failed")),
                            Order.provider == payment_mode())
        .order_by(Order.created_at.desc()).limit(1)
    )


async def paid_order(db: AsyncSession, purpose: str, reference: str) -> Order | None:
    return await db.scalar(
        select(Order).where(Order.purpose == purpose, Order.reference == reference, Order.status == "paid")
        .order_by(Order.created_at.desc()).limit(1)
    )


async def order_for(db: AsyncSession, user: User, purpose: str, reference: str, amount_paise: int,
                    description: str) -> tuple[Order, dict]:
    """Reuses an unfinished order for the same amount, or makes a new one."""
    o = await open_order(db, user.id, purpose, reference)
    if o is not None and o.amount_paise == amount_paise and o.status in ("created", "pending"):
        return o, checkout_json(o, user, description)
    return await create_order(db, user, purpose, reference, amount_paise, description)


def checkout_json(o: Order, user: User, description: str) -> dict:
    demo = o.provider == "demo"
    return {
        "provider": o.provider,
        "order_id": o.provider_order_id,
        "receipt": o.receipt,
        "key_id": None if demo else settings.razorpay_key_id.strip(),
        "amount": o.amount_paise,
        "currency": o.currency,
        "name": "Mettafy",
        "description": description,
        "prefill": {"email": user.email, "name": user.full_name or user.first_name},
        "demo": demo,
        "demo_label": DEMO_LABEL if demo else None,
    }


def describe(o: Order) -> str:
    if o.purpose == "subscription":
        return f"{PLAN_NAME} — {'1 month' if o.reference == 'monthly' else '12 months'}"
    return f"Consultation {o.reference}"


def order_json(o: Order) -> dict:
    return {
        "id": o.receipt,
        "order_id": o.provider_order_id,
        "purpose": o.purpose,
        "reference": o.reference,
        "description": describe(o),
        "amount_paise": o.amount_paise,
        "amount_inr": o.amount_paise / 100,
        "currency": o.currency,
        "provider": o.provider,
        "status": o.status,
        "created_at": o.created_at.isoformat() if o.created_at else None,
        "paid_at": o.paid_at.isoformat() if o.paid_at else None,
        "refunded_at": o.refunded_at.isoformat() if o.refunded_at else None,
    }


def signature_ok(order_id: str, payment_id: str, signature: str) -> bool:
    secret = settings.razorpay_key_secret.strip()
    if not secret or not signature:
        return False
    expect = hmac.new(secret.encode(), f"{order_id}|{payment_id}".encode(), hashlib.sha256).hexdigest()
    return hmac.compare_digest(expect, signature)


def webhook_signature_ok(raw: bytes, signature: str | None) -> bool:
    secret = settings.razorpay_webhook_secret.strip()
    if not secret or not signature:
        return False
    expect = hmac.new(secret.encode(), raw, hashlib.sha256).hexdigest()
    return hmac.compare_digest(expect, signature)


async def demo_outcome(db: AsyncSession, order: Order, outcome: str, actor: User) -> None:
    if order.provider != "demo" or payment_mode() != "demo":
        raise HTTPException(409, "Demo payments are switched off. Use the secure checkout.")
    if outcome == "success":
        await mark_paid(db, order, f"demo_pay_{secrets.token_hex(6)}", actor)
    elif outcome == "pending":
        await mark_pending(db, order, actor)
    else:
        await mark_failed(db, order, actor)


async def refresh(db: AsyncSession, order: Order, actor: User | None) -> None:
    """Asks the gateway again. Demo: a pending payment goes through."""
    if order.status in ("paid", "refunded"):
        return
    if order.provider == "demo":
        if order.status == "pending":
            await mark_paid(db, order, f"demo_pay_{secrets.token_hex(6)}", actor)
        return
    if payment_mode() != "razorpay":
        return
    r = await _razorpay("GET", f"/orders/{order.provider_order_id}/payments")
    items = r.get("items", [])
    captured = next((p for p in items if p.get("status") == "captured"), None)
    if captured:
        await mark_paid(db, order, captured.get("id"), actor)
    elif any(p.get("status") == "authorized" for p in items):
        await mark_pending(db, order, actor)


async def refund(db: AsyncSession, order: Order, actor: User | None) -> bool:
    """Full refund of a paid order. Razorpay: the refunds API (test mode)."""
    if order.status != "paid":
        return False
    if order.provider == "razorpay":
        if not order.provider_payment_id:
            raise HTTPException(502, "We couldn't start your refund just now. Please try again in a minute.")
        r = await _razorpay("POST", f"/payments/{order.provider_payment_id}/refund",
                            {"amount": order.amount_paise, "notes": {"receipt": order.receipt}})
        order.provider_refund_id = r.get("id")
    return await _set(db, order, "refunded", actor)


async def refund_reference(db: AsyncSession, purpose: str, reference: str, actor: User | None) -> bool:
    o = await paid_order(db, purpose, reference)
    return await refund(db, o, actor) if o else False


async def handle_webhook(db: AsyncSession, event: dict) -> str:
    """payment.captured / payment.failed / refund.processed, idempotently."""
    kind = event.get("event", "")
    payload = event.get("payload") or {}
    if kind in ("payment.captured", "payment.failed"):
        p = (payload.get("payment") or {}).get("entity") or {}
        order = await db.scalar(select(Order).where(Order.provider_order_id == p.get("order_id")))
        if order is None:
            return "ignored"
        if kind == "payment.captured":
            return "ok" if await mark_paid(db, order, p.get("id")) else "duplicate"
        if order.provider_payment_id and order.provider_payment_id != p.get("id") and order.status == "paid":
            return "duplicate"
        return "ok" if await mark_failed(db, order) else "duplicate"
    if kind == "refund.processed":
        r = (payload.get("refund") or {}).get("entity") or {}
        order = await db.scalar(select(Order).where(Order.provider_payment_id == r.get("payment_id")))
        if order is None:
            return "ignored"
        if not order.provider_refund_id:
            order.provider_refund_id = r.get("id")
        return "ok" if await _set(db, order, "refunded", None) else "duplicate"
    return "ignored"


# ── renewal reminders and expiry (run by app.jobs every hour) ──────────────

IST = timezone(timedelta(hours=5, minutes=30), "IST")
REMIND_DAYS = 7
ENDED_LOOKBACK = timedelta(days=3)  # a first run never reaches back further
REMINDER_KINDS = ("ends_7d", "ends_1d", "ended")


def _pct(bps: int) -> str:
    return f"{bps // 100}" if bps % 100 == 0 else f"{bps / 100:g}"


def _day(dt: datetime) -> str:
    d = dt.astimezone(IST)
    return f"{d.day} {d.strftime('%b')}"


def renew_route(plan: str) -> str:
    return f"/settings/subscription?plan={'yearly' if plan == 'yearly' else 'monthly'}"


def reminder_text(kind: str, s: Subscription, discount_bps: int) -> tuple[str, str]:
    """Calm, no pressure: what happens, and what is kept."""
    pct = _pct(discount_bps)
    chose = s.cancel_at_period_end or s.status == "cancelled"
    if kind == "ended":
        return ("Your Pro plan has ended",
                "You're on Free — nothing you've saved is lost. You can renew whenever you like.")
    when = "tomorrow" if kind == "ends_1d" else f"on {_day(s.current_period_end)}"
    if chose:
        return (f"Your Pro plan ends {when}, as you chose",
                f"If you change your mind, renewing keeps {pct}% off consultations. Nothing you've saved is lost "
                "either way.")
    return (f"Your Pro plan ends {when}",
            f"Renew to keep {pct}% off consultations. It doesn't renew by itself.")


def _due_kind(s: Subscription, at: datetime) -> str | None:
    if s.status not in ("active", "cancelled", "expired"):
        return None
    left = s.current_period_end - at
    if s.status == "expired" or left <= timedelta(0):
        return "ended" if left > -ENDED_LOOKBACK else None
    if left <= timedelta(days=1):
        return "ends_1d"
    if left <= timedelta(days=REMIND_DAYS):
        return "ends_7d"
    return None


async def expire_due(db: AsyncSession, at: datetime | None = None, *, dry_run: bool = False) -> int:
    """Expires every Pro period that has ended (audited). Caller commits."""
    at = at or utcnow()
    rows = (await db.execute(select(Subscription).where(
        Subscription.status.in_(("active", "cancelled")), Subscription.current_period_end <= at)
        .with_for_update(skip_locked=True))).scalars().all()
    if not dry_run:
        for s in rows:
            await expire_if_due(db, s, at=at, source="job")
    return len(rows)


async def send_reminders(db: AsyncSession, at: datetime | None = None, *, dry_run: bool = False) -> dict:
    """One in-app reminder per subscription period and kind. A period that
    was renewed early has a new end, so its old reminders never fire.
    Caller commits."""
    from sqlalchemy.dialects.postgresql import insert

    try:
        from app.modules.notifications.service import notify
    except ImportError:  # notifications module removed: nothing to send
        return {k: 0 for k in REMINDER_KINDS}

    at = at or utcnow()
    rates = await get_settings(db)
    rows = (await db.execute(select(Subscription).where(
        Subscription.current_period_end > at - ENDED_LOOKBACK,
        Subscription.current_period_end <= at + timedelta(days=REMIND_DAYS)))).scalars().all()
    sent = {k: 0 for k in REMINDER_KINDS}
    for s in rows:
        kind = _due_kind(s, at)
        if kind is None:
            continue
        if dry_run:
            exists = await db.scalar(select(Reminder.id).where(
                Reminder.subscription_id == s.id, Reminder.kind == kind,
                Reminder.period_end == s.current_period_end))
            sent[kind] += exists is None
            continue
        new_id = await db.scalar(insert(Reminder).values(
            id=uuid.uuid4(), created_at=at, updated_at=at, subscription_id=s.id, user_id=s.user_id, kind=kind,
            period_end=s.current_period_end, sent_at=at,
        ).on_conflict_do_nothing(constraint="uq_billing_reminder").returning(Reminder.id))
        if new_id is None:
            continue  # already sent for this period
        title, body = reminder_text(kind, s, rates.pro_discount_bps)
        await notify(db, s.user_id, kind="system", title=title, body=body, route=renew_route(s.plan))
        sent[kind] += 1
    return sent


async def run_billing_job(db: AsyncSession, at: datetime | None = None, *, dry_run: bool = False) -> dict:
    """Expire, then remind. Commits (unless dry_run)."""
    at = at or utcnow()
    expired = await expire_due(db, at, dry_run=dry_run)
    if not dry_run:
        await db.flush()
    reminders = await send_reminders(db, at, dry_run=dry_run)
    if dry_run:
        await db.rollback()
    else:
        await db.commit()
    return {"expired": expired, "reminders": reminders}
