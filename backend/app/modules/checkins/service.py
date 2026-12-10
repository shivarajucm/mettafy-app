"""Check-in logic other modules may call (home, insights)."""

import uuid
from datetime import date, timedelta

from sqlalchemy import func, select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.db import utcnow

from .models import CheckIn

# Sleep answer → hours, for averages ("Poorly", "Lightly", "Okay", "Well").
# A rough mapping for the overview, not a measurement.
SLEEP_HOURS = {0: 5.0, 1: 6.0, 2: 7.0, 3: 7.75}


def sleep_hours(option: int | None) -> float | None:
    return SLEEP_HOURS.get(option) if option is not None else None


def today_for(day: date | None) -> date:
    """The person's local day as sent by the app, else the server's UTC day."""
    return day or utcnow().date()


def check_day(day: date) -> None:
    from fastapi import HTTPException

    today = utcnow().date()
    # A day ahead is allowed for time zones east of UTC.
    if day > today + timedelta(days=1):
        raise HTTPException(422, "A check-in can't be saved for a future day")
    if day < today - timedelta(days=30):
        raise HTTPException(422, "Check-ins can only be added for the last 30 days")


async def for_day(db: AsyncSession, user_id: uuid.UUID, day: date) -> CheckIn | None:
    return await db.scalar(select(CheckIn).where(CheckIn.user_id == user_id, CheckIn.day == day))


async def in_range(db: AsyncSession, user_id: uuid.UUID, start: date, end: date) -> list[CheckIn]:
    rows = await db.execute(
        select(CheckIn)
        .where(CheckIn.user_id == user_id, CheckIn.day >= start, CheckIn.day <= end)
        .order_by(CheckIn.day)
    )
    return list(rows.scalars().all())


async def stats(db: AsyncSession, user_id: uuid.UUID) -> tuple[int, date | None]:
    """(total check-ins, last check-in day)."""
    row = (
        await db.execute(
            select(func.count(CheckIn.id), func.max(CheckIn.day)).where(CheckIn.user_id == user_id)
        )
    ).one()
    return int(row[0]), row[1]
