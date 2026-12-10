"""Demo billing: default prices and rates; Maya is on Mettafy Pro (yearly,
renewed two months ago) so her bookings show the Pro saving; Sam (new@)
stays on Free."""

import secrets

from sqlalchemy.ext.asyncio import AsyncSession

from app.core.db import utcnow

from . import service as svc
from .models import Order, Subscription

ORDER = 40


async def seed(db: AsyncSession, ctx: dict) -> None:
    plans = await svc.get_plans(db)
    await svc.get_settings(db)
    maya = ctx.get("maya")
    if maya is None:
        return
    start = svc.add_months(utcnow(), -2)
    db.add(Subscription(user_id=maya.id, plan="yearly", status="active", current_period_start=start,
                        current_period_end=svc.add_months(start, 12), cancel_at_period_end=False))
    db.add(Order(user_id=maya.id, purpose="subscription", reference="yearly",
                 amount_paise=plans["yearly"].price_paise, currency="INR", provider="demo",
                 provider_order_id=f"demo_{secrets.token_hex(8)}",
                 provider_payment_id=f"demo_pay_{secrets.token_hex(6)}", status="paid",
                 receipt=f"mf-{secrets.token_hex(6)}", paid_at=start, created_at=start))
    await db.flush()

    await price_seeded_appointments(db)


async def price_seeded_appointments(db: AsyncSession) -> int:
    """Demo appointments were created before plans existed: give each one the
    breakdown a real booking stores (Maya's show her Pro saving)."""
    try:
        from app.modules.care.models import Appointment
    except ImportError:
        return 0
    from sqlalchemy import select

    rows = (await db.execute(select(Appointment).where(Appointment.pricing.is_(None)))).scalars().all()
    for a in rows:
        a.pricing = await svc.price_consultation(db, a.client_id, a.fee_inr)
    await db.flush()
    return len(rows)
