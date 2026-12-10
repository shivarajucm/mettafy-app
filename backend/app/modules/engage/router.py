"""/engage: Home extras (welcome path, milestone, weekly recap, companion
follow-up, programme day, sky, pattern, note to tomorrow-you, company),
check-in reflection and programmes."""

from datetime import date
from typing import Annotated

from fastapi import APIRouter, Depends, HTTPException, Query
from pydantic import BaseModel, Field, StringConstraints
from sqlalchemy.ext.asyncio import AsyncSession

from app.ai.safety import crisis_resources, screen
from app.core.db import get_db
from app.core.deps import consumer_only
from app.core.i18n import language_for
from app.modules.identity.models import User

from . import programmes as P
from . import service as S

router = APIRouter(prefix="/engage", tags=["engage"])


def _day(day: date | None, user: User) -> date:
    return day or S.local_today(user)


@router.get("/home")
async def home(day: date | None = None, utc_offset: int | None = Query(None, ge=-720, le=840),
               user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    """Everything optional Home can show; each part is null when it doesn't
    apply. `utc_offset` (minutes) keeps reminder times in the person's
    local time; it is stored when it changes."""
    if utc_offset is not None and (user.profile or {}).get("utc_offset_minutes") != utc_offset:
        user.profile = {**(user.profile or {}), "utc_offset_minutes": utc_offset}
    return await S.home(db, user, _day(day, user))


class Seen(BaseModel):
    key: str = Field(max_length=60)


@router.post("/milestones/seen", status_code=204)
async def milestone_seen(body: Seen, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    await S.mark_seen(db, user.id, body.key)
    await db.commit()


class NoteIn(BaseModel):
    text: Annotated[str, StringConstraints(strip_whitespace=True, min_length=1, max_length=280)]
    day: date | None = None  # the person's local today


@router.post("/note")
async def save_note(body: NoteIn, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    """A note to tomorrow-you, shown on Home the next day. Screened for
    safety before storage, like check-in notes; the note is still saved."""
    from app.modules.safety.service import record_safety_event

    tier = screen(body.text).tier
    safety = None
    if tier == 1:
        await record_safety_event(db, user_id=user.id, source="note", tier=1, trigger="keyword_screen")
        safety = {"tier": 1, "resources": crisis_resources()}
    elif tier == 2:
        safety = {"tier": 2, "resources": crisis_resources()}
    for_day = S.save_note(user, body.text, _day(body.day, user))
    await db.commit()
    return {"for_day": for_day, "safety": safety}


@router.delete("/note", status_code=204)
async def delete_note(user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    S.delete_note(user)
    await db.commit()


@router.get("/reflection")
async def reflection(day: date | None = None, user: User = Depends(consumer_only),
                     db: AsyncSession = Depends(get_db)):
    """After a check-in: how today sits next to the person's usual, and one practice."""
    from app.modules.consent.models import Purpose
    from app.modules.consent.service import has_consent

    trends = await has_consent(db, user.id, Purpose.trends)
    return await S.reflection(db, user, _day(day, user), language_for(user), trends=trends)


PRO_PROGRAMME = ("The rest of this programme comes with Mettafy Pro. Day 1 is free, and what you did there "
                 "stays with you.")


@router.get("/programmes")
async def programmes(day: date | None = None, user: User = Depends(consumer_only),
                     db: AsyncSession = Depends(get_db)):
    e = await S.active_enrolment(db, user.id)
    why = await S.recommendations(db, user, _day(day, user))
    pro = await S.is_pro(db, user.id)
    items = [S.programme_out(p, e if e and e.programme == p.id else None, recommended=why.get(p.id),
                             include_days=False, pro=pro) for p in P.ALL if P.offered(p)]
    items.sort(key=lambda x: (x["enrolment"] is None, {"check": 0, "goal": 1}.get(x["recommended_because"], 2)))
    return {"items": items, "active": e.programme if e else None}


def _offered_or_404(programme_id: str) -> P.Programme:
    p = P.get(programme_id)
    if p is None or not P.offered(p):
        raise HTTPException(404, "No such programme")
    return p


async def _latest(db: AsyncSession, user: User, programme_id: str):
    from sqlalchemy import select

    from .models import Enrolment

    return (await db.execute(select(Enrolment).where(Enrolment.user_id == user.id,
                                                     Enrolment.programme == programme_id)
                             .order_by(Enrolment.created_at.desc()).limit(1))).scalar_one_or_none()


@router.get("/programmes/{programme_id}")
async def programme(programme_id: str, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    p = _offered_or_404(programme_id)
    e = await _latest(db, user, p.id)
    return S.programme_out(p, e if e and e.status != "left" else None, pro=await S.is_pro(db, user.id))


@router.post("/programmes/{programme_id}/start")
async def start(programme_id: str, day: date | None = None, user: User = Depends(consumer_only),
                db: AsyncSession = Depends(get_db)):
    """Starts (or restarts) a programme. Another active one is paused out:
    one at a time keeps it light."""
    from .models import Enrolment

    p = _offered_or_404(programme_id)
    current = await S.active_enrolment(db, user.id)
    if current is not None:
        if current.programme == p.id:
            return S.programme_out(p, current, pro=await S.is_pro(db, user.id))
        current.status = "left"
        await db.flush()
    e = Enrolment(user_id=user.id, programme=p.id, version=p.version, started_on=_day(day, user), done=[])
    db.add(e)
    await db.commit()
    return S.programme_out(p, e, pro=await S.is_pro(db, user.id))


class DayDone(BaseModel):
    day: int = Field(ge=1, le=60)
    on: date | None = None


@router.post("/programmes/{programme_id}/days")
async def day_done(programme_id: str, body: DayDone, user: User = Depends(consumer_only),
                   db: AsyncSession = Depends(get_db)):
    p = _offered_or_404(programme_id)
    e = await S.active_enrolment(db, user.id)
    if e is None or e.programme != p.id:
        raise HTTPException(409, "Start the programme first")
    if body.day > p.length:
        raise HTTPException(422, "No such day")
    pro = await S.is_pro(db, user.id)
    if S.day_locked(body.day, pro):
        raise HTTPException(402, PRO_PROGRAMME)
    try:
        await S.complete_day(db, user, e, body.day, _day(body.on, user))
    except ValueError as err:
        raise HTTPException(409, str(err)) from err
    await db.commit()
    return S.programme_out(p, e, pro=pro)


@router.post("/programmes/{programme_id}/leave")
async def leave(programme_id: str, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    """Stops a programme. Starting it again begins at day 1 (the app says so)."""
    p = _offered_or_404(programme_id)
    e = await S.active_enrolment(db, user.id)
    if e is not None and e.programme == p.id:
        e.status = "left"
        await db.commit()
    return S.programme_out(p, None, pro=await S.is_pro(db, user.id))
