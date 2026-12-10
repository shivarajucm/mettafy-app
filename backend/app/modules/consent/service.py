import uuid

from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession

from .models import ConsentRecord, Purpose

DEFAULTS = {p: False for p in Purpose} | {Purpose.account: True, Purpose.reminders: True}


async def current_consents(db: AsyncSession, user_id: uuid.UUID) -> dict[Purpose, bool]:
    rows = (
        await db.execute(
            select(ConsentRecord).where(ConsentRecord.user_id == user_id).order_by(ConsentRecord.created_at)
        )
    ).scalars().all()
    state = dict(DEFAULTS)
    for r in rows:
        state[r.purpose] = r.granted
    return state


async def has_consent(db: AsyncSession, user_id: uuid.UUID, purpose: Purpose) -> bool:
    return (await current_consents(db, user_id))[purpose]
