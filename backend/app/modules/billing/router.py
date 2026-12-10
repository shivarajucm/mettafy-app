"""/billing: Mettafy Pro (prepaid monthly or yearly), payment orders for
Pro and for consultations (Razorpay test mode, or demo when no keys are
set), receipts, and the admin's prices and rates. Crisis help is never
paid for and never behind Pro."""

import json
from datetime import datetime, timedelta

from fastapi import APIRouter, Depends, HTTPException, Query, Request
from sqlalchemy import func, or_, select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.audit import audit
from app.core.db import get_db, utcnow
from app.core.deps import admin_only, consumer_only, current_user
from app.modules.identity.models import User

from . import service as svc
from .models import Order, Subscription
from .schemas import CheckoutIn, DemoIn, JobsRunIn, SettingsIn, VerifyIn

router = APIRouter(prefix="/billing", tags=["billing"])

K_MIN = 20


async def _own_order(db: AsyncSession, user: User, order_id: str) -> Order:
    o = await db.scalar(select(Order).where(Order.provider_order_id == order_id))
    if o is None or o.user_id != user.id:
        raise HTTPException(404, "We couldn't find that payment")
    return o


@router.get("/plans")
async def plans(_: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    items = svc.plans_json(await svc.get_plans(db))
    rates = await svc.get_settings(db)
    await db.commit()
    return {
        "name": svc.PLAN_NAME,
        "currency": "INR",
        "plans": [p for p in items if p["active"]],
        "perks": svc.PERKS,
        "free_perks": svc.FREE_PERKS,
        "consultation_discount_rate": rates.pro_discount_bps / 10_000,
        "auto_renew": False,
        "safety_note": svc.SAFETY_NOTE,
        "payment_mode": svc.payment_mode(),
        "demo_label": svc.DEMO_LABEL if svc.payment_mode() == "demo" else None,
    }


@router.get("/me")
async def me(user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    out = await svc.me(db, user)
    await db.commit()  # keeps a lazy expiry
    return out


@router.get("/quote")
async def quote(fee_inr: int, start: datetime | None = None, user: User = Depends(current_user),
                db: AsyncSession = Depends(get_db)):
    """What this member would pay now for a consultation listed at
    `fee_inr`. With the session's `start`: whether Pro ends before it."""
    if fee_inr < 0 or fee_inr > 100_000:
        raise HTTPException(422, "That fee isn't valid")
    q = await svc.price_consultation(db, user.id, fee_inr, start)
    out = {"list_fee_inr": q["list_fee"], "pro_saving_inr": q["discount"], "you_pay_inr": q["member_pays"],
           "pro": q["pro"]}
    if q.get("pro_ends_before_session"):
        out |= {"pro_ends_before_session": True, "pro_period_end": q["pro_period_end"]}
    if not q["pro"]:
        out["save_with_pro_inr"] = await svc.save_with_pro(db, fee_inr)
    await db.commit()
    return out


@router.post("/checkout")
async def checkout(body: CheckoutIn, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    plan = (await svc.get_plans(db))[body.plan]
    if not plan.active:
        raise HTTPException(409, "That plan isn't available right now")
    desc = f"{svc.PLAN_NAME} — {'1 month' if body.plan == 'monthly' else '12 months'}"
    _, out = await svc.order_for(db, user, "subscription", body.plan, plan.price_paise, desc)
    await db.commit()
    return out


@router.post("/verify")
async def verify(body: VerifyIn, user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    """Razorpay Checkout's handler result. The signature proves the payment
    came from Razorpay for this order."""
    o = await _own_order(db, user, body.order_id)
    if o.provider != "razorpay":
        raise HTTPException(409, "This payment doesn't need checking")
    if not svc.signature_ok(o.provider_order_id, body.payment_id, body.signature):
        await audit(db, "billing.verify.rejected", actor_id=user.id, actor_role=user.role.value,
                    target_type="billing_order", target_id=o.receipt)
        await db.commit()
        raise HTTPException(400, "We couldn't confirm that payment. If money left your account, "
                                 "it will be returned automatically.")
    await svc.mark_paid(db, o, body.payment_id, user)
    await db.commit()
    return {"order": svc.order_json(o), "billing": await svc.me(db, user)}


@router.post("/webhook")
async def webhook(request: Request, db: AsyncSession = Depends(get_db)):
    """Razorpay webhooks. No sign-in: the X-Razorpay-Signature header is
    checked against the raw body with the webhook secret."""
    raw = await request.body()
    if not svc.webhook_signature_ok(raw, request.headers.get("X-Razorpay-Signature")):
        raise HTTPException(400, "Signature check failed")
    try:
        event = json.loads(raw)
    except ValueError:
        raise HTTPException(400, "Not a valid event") from None
    result = await svc.handle_webhook(db, event)
    await db.commit()
    return {"status": result}


@router.post("/demo/{order_id}")
async def demo(order_id: str, body: DemoIn, user: User = Depends(current_user),
               db: AsyncSession = Depends(get_db)):
    """Demo gateway (no keys set): choose what the 'bank' answers."""
    o = await _own_order(db, user, order_id)
    await svc.demo_outcome(db, o, body.outcome, user)
    await db.commit()
    return {"order": svc.order_json(o), "billing": await svc.me(db, user)}


@router.post("/orders/{order_id}/check")
async def check(order_id: str, user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    o = await _own_order(db, user, order_id)
    await svc.refresh(db, o, user)
    await db.commit()
    return {"order": svc.order_json(o), "billing": await svc.me(db, user)}


@router.post("/cancel")
async def cancel(user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    """No renewal. Pro stays until the end of the paid period."""
    s = await svc.expire_if_due(db, await svc.subscription(db, user.id))
    if s is None or s.status != "active":
        raise HTTPException(409, "There's no active Pro plan to cancel")
    s.status, s.cancel_at_period_end = "cancelled", True
    await audit(db, "billing.subscription.cancelled", actor_id=user.id, actor_role=user.role.value,
                target_type="subscription", target_id=s.id, meta={"plan": s.plan})
    await db.commit()
    return await svc.me(db, user)


@router.get("/orders")
async def orders(user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    """Your receipts. Abandoned checkouts are left out."""
    rows = (await db.execute(
        select(Order).where(Order.user_id == user.id, Order.status != "created").order_by(Order.created_at.desc())
    )).scalars().all()
    return {"items": [svc.order_json(o) for o in rows]}


# ── admin ───────────────────────────────────────────────────────────────────


async def _settings_json(db: AsyncSession) -> dict:
    plans = await svc.get_plans(db)
    rates = await svc.get_settings(db)
    return {
        "plans": svc.plans_json(plans),
        "platform_fee_rate": rates.platform_fee_bps / 10_000,
        "pro_discount_rate": rates.pro_discount_bps / 10_000,
        "payment_mode": svc.payment_mode(),
        "example": svc.quote(1500, rates.platform_fee_bps, rates.pro_discount_bps, True),
    }


@router.get("/admin/settings")
async def admin_settings(_: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    out = await _settings_json(db)
    await db.commit()
    return out


@router.put("/admin/settings")
async def put_admin_settings(body: SettingsIn, admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    plans = await svc.get_plans(db)
    rates = await svc.get_settings(db)
    platform = round(body.platform_fee_rate * 10_000) if body.platform_fee_rate is not None else rates.platform_fee_bps
    discount = round(body.pro_discount_rate * 10_000) if body.pro_discount_rate is not None else rates.pro_discount_bps
    if discount > platform:
        raise HTTPException(422, "The Pro discount can't be more than the platform fee — professionals must "
                                 "always earn their full share.")
    monthly = body.monthly_inr * 100 if body.monthly_inr is not None else plans["monthly"].price_paise
    yearly = body.yearly_inr * 100 if body.yearly_inr is not None else plans["yearly"].price_paise
    if yearly > monthly * 12:
        raise HTTPException(422, "The yearly price should not be more than 12 monthly payments.")
    changes: dict = {}
    for key, old, new in (("platform_fee_bps", rates.platform_fee_bps, platform),
                          ("pro_discount_bps", rates.pro_discount_bps, discount)):
        if old != new:
            setattr(rates, key, new)
            changes[key] = {"from": old, "to": new}
    for code, paise, active in (("monthly", monthly, body.monthly_active), ("yearly", yearly, body.yearly_active)):
        p = plans[code]
        if p.price_paise != paise:
            changes[f"{code}_price_paise"] = {"from": p.price_paise, "to": paise}
            p.price_paise = paise
        if active is not None and p.active != active:
            changes[f"{code}_active"] = {"from": p.active, "to": active}
            p.active = active
    if changes:
        await audit(db, "admin.billing.settings_changed", actor_id=admin.id, actor_role="admin",
                    target_type="setting", target_id="billing", meta=changes)
    await db.commit()
    return await _settings_json(db)


def _k(n: int) -> dict:
    if n < K_MIN:
        return {"value": None, "suppressed": True, "display": "fewer than 20"}
    return {"value": n, "suppressed": False, "display": f"{n:,}"}


@router.get("/admin/summary")
async def admin_summary(admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    """Aggregated only: no names, and any group under 20 people is shown as
    "fewer than 20"."""
    at = utcnow()
    live = (Subscription.status.in_(("active", "cancelled")), Subscription.current_period_end > at)
    active = await db.scalar(select(func.count()).select_from(Subscription).where(*live)) or 0
    by_plan = dict((await db.execute(
        select(Subscription.plan, func.count()).where(*live).group_by(Subscription.plan))).all())
    ending = await db.scalar(select(func.count()).select_from(Subscription).where(
        *live, Subscription.cancel_at_period_end.is_(True))) or 0
    ending_7 = await db.scalar(select(func.count()).select_from(Subscription).where(
        *live, Subscription.current_period_end <= at + timedelta(days=7))) or 0
    # Periods that ended in the last 30 days and weren't renewed (expired
    # already, or not yet marked).
    expired_30 = await db.scalar(select(func.count()).select_from(Subscription).where(
        Subscription.status.in_(("active", "cancelled", "expired")),
        Subscription.current_period_end <= at, Subscription.current_period_end > at - timedelta(days=30))) or 0

    async def total(purpose: str, status: str) -> int:
        return int(await db.scalar(select(func.coalesce(func.sum(Order.amount_paise), 0)).where(
            Order.purpose == purpose, Order.status == status)) or 0)

    subs_paid = await total("subscription", "paid")
    cons_paid = await total("consultation", "paid")
    refunded = int(await db.scalar(select(func.coalesce(func.sum(Order.amount_paise), 0)).where(
        Order.status == "refunded")) or 0)
    await audit(db, "admin.billing.summary_viewed", actor_id=admin.id, actor_role="admin")
    await db.commit()
    return {
        "active_pro": _k(active),
        "by_plan": {code: _k(int(by_plan.get(code, 0))) for code in ("monthly", "yearly")},
        "ending_at_period_end": _k(ending),
        "ending_7_days": _k(ending_7),
        "expired_last_30_days": _k(expired_30),
        "revenue": {
            "subscriptions_inr": subs_paid // 100,
            "consultations_collected_inr": cons_paid // 100,
            "refunded_inr": refunded // 100,
            "currency": "INR",
        },
        "payment_mode": svc.payment_mode(),
        "notice": "Aggregated only. Any group of fewer than 20 people is shown as \"fewer than 20\".",
    }


ORDER_STATUSES = ("created", "pending", "paid", "failed", "refunded")


def _admin_order(o: Order, email: str | None) -> dict:
    from app.modules.admin.service import mask_email

    return {**svc.order_json(o), "payment_id": o.provider_payment_id, "refund_id": o.provider_refund_id,
            "user_id": str(o.user_id), "member": mask_email(email) if email else None}


async def _admin_orders(db: AsyncSession, *, status: str | None, purpose: str | None, q: str | None,
                        limit: int, refunds: bool = False) -> dict:
    stmt = select(Order, User.email).join(User, User.id == Order.user_id, isouter=True)
    if refunds:
        stmt = stmt.where(Order.status == "refunded").order_by(Order.refunded_at.desc().nulls_last(),
                                                               Order.created_at.desc())
    else:
        # Abandoned checkouts only when asked for.
        stmt = stmt.where(Order.status == status) if status else stmt.where(Order.status != "created")
        stmt = stmt.order_by(Order.created_at.desc())
    if purpose:
        stmt = stmt.where(Order.purpose == purpose)
    if q and q.strip():
        term = q.strip().lower()
        like = f"%{term}%"
        stmt = stmt.where(or_(func.lower(Order.receipt) == term, Order.provider_order_id == q.strip(),
                              Order.provider_payment_id == q.strip(), Order.provider_refund_id == q.strip(),
                              func.lower(User.email).like(like)))
    rows = (await db.execute(stmt.limit(limit))).all()
    counts = dict((await db.execute(select(Order.status, func.count()).group_by(Order.status))).all())
    return {"items": [_admin_order(o, email) for o, email in rows],
            "counts": {k: int(counts.get(k, 0)) for k in ORDER_STATUSES},
            "payment_mode": svc.payment_mode()}


@router.get("/admin/orders")
async def admin_orders(status: str | None = Query(None, pattern="^(created|pending|paid|failed|refunded)$"),
                       purpose: str | None = Query(None, pattern="^(subscription|consultation)$"),
                       q: str | None = Query(None, max_length=320), limit: int = Query(100, ge=1, le=500),
                       admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    """Payment orders, newest first: amounts, statuses and gateway ids only.
    Members appear by masked email and account id; `q` matches a receipt,
    a Razorpay id or an email."""
    out = await _admin_orders(db, status=status, purpose=purpose, q=q, limit=limit)
    await audit(db, "admin.billing.orders_viewed", actor_id=admin.id, actor_role="admin",
                meta={"status": status, "purpose": purpose, "searched": bool(q and q.strip())})
    await db.commit()
    return out


@router.get("/admin/refunds")
async def admin_refunds(q: str | None = Query(None, max_length=320), limit: int = Query(100, ge=1, le=500),
                        admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    """Refunded orders, most recent refund first."""
    out = await _admin_orders(db, status=None, purpose=None, q=q, limit=limit, refunds=True)
    await audit(db, "admin.billing.refunds_viewed", actor_id=admin.id, actor_role="admin",
                meta={"searched": bool(q and q.strip())})
    await db.commit()
    return out


@router.post("/admin/jobs/run")
async def run_jobs(body: JobsRunIn | None = None, admin: User = Depends(admin_only),
                   db: AsyncSession = Depends(get_db)):
    """Runs the hourly jobs now (Pro expiry, renewal reminders, privacy
    purge). Counts only; skipped when a run is already in progress."""
    from app import jobs

    dry_run = bool(body and body.dry_run)
    out = await jobs.run_once(dry_run=dry_run)
    await audit(db, "admin.jobs.run", actor_id=admin.id, actor_role="admin", target_type="jobs",
                target_id="hourly", meta={"dry_run": dry_run, "skipped": out.get("skipped", False),
                                          "errors": out.get("errors", [])})
    await db.commit()
    return out
