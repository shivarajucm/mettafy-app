"""Billing (blueprint §18.2): Mettafy Pro plans, prepaid subscription
periods, and payment orders for Pro and for consultations. Card data never
reaches Mettafy: the gateway (Razorpay) holds it; we keep only its order
and payment ids."""

import uuid
from datetime import datetime

from sqlalchemy import Boolean, DateTime, ForeignKey, Integer, String, UniqueConstraint
from sqlalchemy.dialects.postgresql import UUID
from sqlalchemy.orm import Mapped, mapped_column

from app.core.db import Base, IdMixin


def _user_fk(**kw):
    return mapped_column(UUID(as_uuid=True), ForeignKey("users.id", ondelete="CASCADE"), index=True, **kw)


class Plan(IdMixin, Base):
    """Mettafy Pro prices. Admin-editable; amounts in paise."""

    __tablename__ = "billing_plans"

    code: Mapped[str] = mapped_column(String(20), unique=True, index=True)  # monthly | yearly
    price_paise: Mapped[int] = mapped_column(Integer)
    active: Mapped[bool] = mapped_column(Boolean, default=True)


class BillingSettings(IdMixin, Base):
    """One row. Rates in basis points (2000 = 20%)."""

    __tablename__ = "billing_settings"

    platform_fee_bps: Mapped[int] = mapped_column(Integer, default=2000)
    pro_discount_bps: Mapped[int] = mapped_column(Integer, default=1500)


class Subscription(IdMixin, Base):
    """A prepaid Pro period. No auto-renew in this version."""

    __tablename__ = "billing_subscriptions"

    user_id: Mapped[uuid.UUID] = _user_fk(unique=True)
    plan: Mapped[str] = mapped_column(String(20))  # monthly | yearly
    status: Mapped[str] = mapped_column(String(20), default="active", index=True)  # active | cancelled | expired
    current_period_start: Mapped[datetime] = mapped_column(DateTime(timezone=True))
    current_period_end: Mapped[datetime] = mapped_column(DateTime(timezone=True), index=True)
    cancel_at_period_end: Mapped[bool] = mapped_column(Boolean, default=False)


class Order(IdMixin, Base):
    """One attempt to pay. No card data, ever."""

    __tablename__ = "billing_orders"

    user_id: Mapped[uuid.UUID] = _user_fk()
    purpose: Mapped[str] = mapped_column(String(20))  # subscription | consultation
    reference: Mapped[str] = mapped_column(String(40), index=True)  # plan code or appointment code
    amount_paise: Mapped[int] = mapped_column(Integer)
    currency: Mapped[str] = mapped_column(String(3), default="INR")
    provider: Mapped[str] = mapped_column(String(20))  # razorpay | demo
    provider_order_id: Mapped[str] = mapped_column(String(60), unique=True, index=True)
    provider_payment_id: Mapped[str | None] = mapped_column(String(60), index=True)
    provider_refund_id: Mapped[str | None] = mapped_column(String(60))
    status: Mapped[str] = mapped_column(String(20), default="created", index=True)  # created|pending|paid|failed|refunded
    receipt: Mapped[str] = mapped_column(String(40), unique=True)
    paid_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))
    refunded_at: Mapped[datetime | None] = mapped_column(DateTime(timezone=True))


class Reminder(IdMixin, Base):
    """A renewal reminder already sent: one per subscription period and kind
    (ends_7d | ends_1d | ended), so the hourly job never sends it twice."""

    __tablename__ = "billing_reminders"
    __table_args__ = (UniqueConstraint("subscription_id", "kind", "period_end", name="uq_billing_reminder"),)

    subscription_id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), ForeignKey("billing_subscriptions.id", ondelete="CASCADE"), index=True)
    user_id: Mapped[uuid.UUID] = _user_fk()
    kind: Mapped[str] = mapped_column(String(20))
    period_end: Mapped[datetime] = mapped_column(DateTime(timezone=True))
    sent_at: Mapped[datetime] = mapped_column(DateTime(timezone=True))
