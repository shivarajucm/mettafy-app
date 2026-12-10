"""Four weeks of check-ins for Maya: a dip most Thursdays (late meetings),
steadier evenings and weekends, and a gentle upward drift. A few days are
skipped, as real people do."""

import random
from datetime import datetime, time, timedelta, timezone

from sqlalchemy.ext.asyncio import AsyncSession

from app.core.db import utcnow

from .models import CheckIn

ORDER = 20

_NOTES = {
    3: "Late meeting again. Didn't get to wind down properly.",
    5: "Slow morning, nice walk in the evening.",
    6: "Lunch with Priya. Felt lighter.",
}


async def seed(db: AsyncSession, ctx: dict) -> None:
    maya = ctx.get("maya")
    if maya is None:
        return
    rnd = random.Random(42)
    today = utcnow().date()
    for back in range(27, -1, -1):
        day = today - timedelta(days=back)
        wd = day.weekday()  # 0 Mon … 6 Sun
        # Skip a day here and there (never today, so Home shows a saved mood).
        if back and back in (2, 5, 9, 16, 20, 24):
            continue
        drift = (27 - back) / 27 * 0.6  # a little better as the month goes on
        base = {0: 3.2, 1: 3.4, 2: 3.6, 3: 2.1, 4: 3.5, 5: 4.0, 6: 4.2}[wd] + drift
        mood = max(1, min(5, round(base + rnd.uniform(-0.4, 0.4))))
        thursday = wd == 3
        sleep = 1 if thursday else (rnd.choice([2, 3]) if wd in (5, 6) else rnd.choice([0, 1, 1, 2]))
        stress = 2 if thursday else (0 if wd in (5, 6) else rnd.choice([0, 1, 1]))
        energy = 0 if thursday else rnd.choice([1, 1, 2])
        # Mostly evening check-ins.
        at = datetime.combine(day, time(19 + rnd.randint(0, 2), rnd.choice([5, 20, 40, 50])), tzinfo=timezone.utc)
        note = _NOTES.get(wd, "") if rnd.random() < 0.35 else ""
        db.add(CheckIn(user_id=maya.id, day=day, mood=mood, energy=energy, sleep=sleep, stress=stress,
                       note=note, created_at=at, updated_at=at))
    await db.flush()
