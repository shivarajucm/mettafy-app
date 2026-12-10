"""/checkins: the daily check-in (mood needed; energy, sleep, stress and a
private note optional). One per local day; saving again updates it."""

from datetime import date, timedelta

from fastapi import APIRouter, Depends, HTTPException, Query, Response
from sqlalchemy import delete
from sqlalchemy.ext.asyncio import AsyncSession

from app.ai.safety import crisis_resources, screen
from app.core.audit import audit
from app.core.db import get_db
from app.core.deps import consumer_only
from app.modules.identity.models import User
from app.modules.safety.service import record_safety_event

from .models import CheckIn
from .schemas import CheckInIn, CheckInOut, CheckInRange
from .service import check_day, for_day, in_range, today_for

router = APIRouter(prefix="/checkins", tags=["checkins"])


async def _save(db: AsyncSession, user: User, body: CheckInIn, day: date) -> tuple[CheckIn, dict | None, bool]:
    check_day(day)
    note = body.note.strip()
    existing = await for_day(db, user.id, day)
    note_changed = existing is None or (existing.note or "") != note

    # Safety screen before storage (blueprint §10). The note is still saved.
    tier = screen(note).tier if note else 0
    safety = None
    if tier == 1:
        if note_changed:  # re-saving the same words doesn't raise a second event
            await record_safety_event(db, user_id=user.id, source="check_in", tier=1, trigger="keyword_screen")
        safety = {"tier": 1, "resources": crisis_resources()}
    elif tier == 2:
        safety = {"tier": 2, "resources": crisis_resources()}

    created = existing is None
    c = existing or CheckIn(user_id=user.id, day=day)
    c.mood, c.energy, c.sleep, c.stress = body.mood, body.energy, body.sleep, body.stress
    c.note, c.safety_tier = note, tier
    if created:
        db.add(c)
    await db.commit()
    await db.refresh(c)
    return c, safety, created


@router.get("/today", response_model=CheckInOut | None)
async def get_today(day: date | None = None, user: User = Depends(consumer_only),
                    db: AsyncSession = Depends(get_db)):
    """Today's check-in, or null. Pass `day` (the person's local date)."""
    c = await for_day(db, user.id, today_for(day))
    return CheckInOut.of(c) if c else None


@router.get("", response_model=CheckInRange)
async def list_range(days: int = Query(7, ge=1, le=366), until: date | None = None,
                     user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    """Check-ins for the `days` days ending on `until` (default today), oldest first."""
    end = today_for(until)
    start = end - timedelta(days=days - 1)
    rows = await in_range(db, user.id, start, end)
    return CheckInRange(start=start, end=end, days=days, items=[CheckInOut.of(c) for c in rows])


@router.post("", response_model=CheckInOut)
async def save(body: CheckInIn, response: Response, user: User = Depends(consumer_only),
               db: AsyncSession = Depends(get_db)):
    """Saves the check-in for `body.day` (default today): 201 when new, 200 when updated."""
    c, safety, created = await _save(db, user, body, today_for(body.day))
    response.status_code = 201 if created else 200
    return CheckInOut.of(c, safety)


@router.put("/{day}", response_model=CheckInOut)
async def save_day(day: date, body: CheckInIn, user: User = Depends(consumer_only),
                   db: AsyncSession = Depends(get_db)):
    """Creates or replaces the check-in for a given local day."""
    c, safety, _ = await _save(db, user, body, day)
    return CheckInOut.of(c, safety)


@router.delete("/{day}", status_code=204)
async def delete_day(day: date, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    """Deletes the person's check-in for one day."""
    r = await db.execute(delete(CheckIn).where(CheckIn.user_id == user.id, CheckIn.day == day))
    if r.rowcount == 0:
        raise HTTPException(404, "There's no check-in for that day")
    await audit(db, "checkins.deleted", actor_id=user.id, actor_role=user.role.value, meta={"count": 1})
    await db.commit()
    return Response(status_code=204)


@router.delete("", status_code=204)
async def delete_all(user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    """Deletes every check-in the person has made."""
    r = await db.execute(delete(CheckIn).where(CheckIn.user_id == user.id))
    await audit(db, "checkins.deleted", actor_id=user.id, actor_role=user.role.value,
                meta={"count": r.rowcount or 0})
    await db.commit()
    return Response(status_code=204)
