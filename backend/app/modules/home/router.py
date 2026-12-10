"""/home/summary: the signed-in member's Home at a glance."""

from datetime import date, timedelta

from fastapi import APIRouter, Depends
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.db import get_db
from app.core.deps import consumer_only
from app.modules.checkins.schemas import CheckInOut
from app.modules.checkins.service import for_day, in_range, stats, today_for
from app.modules.identity.models import User

from .service import Assessment, Signals, appointment_hint, assessment_hint, choose_lead, practice_week, week_overview

router = APIRouter(prefix="/home", tags=["home"])


@router.get("/summary")
async def summary(
    day: date | None = None,
    appointment_soon: bool | None = None,
    assessment: Assessment | None = None,
    user: User = Depends(consumer_only),
    db: AsyncSession = Depends(get_db),
):
    """`day` is the person's local date. `appointment_soon` and `assessment`
    are optional hints from the app until the care and assessment modules
    provide them; server-side answers take precedence when available."""
    today = today_for(day)
    count, last = await stats(db, user.id)
    appt = await appointment_hint(db, user.id)
    assess = await assessment_hint(db, user.id)
    signals = Signals(
        today=today,
        joined=user.created_at.date(),
        checkins=count,
        last_checkin=last,
        appointment_soon=bool(appt if appt is not None else appointment_soon),
        assessment=assess or assessment or Assessment.none,
    )
    lead, rule = choose_lead(signals)
    rows = await in_range(db, user.id, today - timedelta(days=6), today)
    todays = await for_day(db, user.id, today)
    return {
        "first_name": user.first_name,
        "today": today,
        "lead": lead.value,
        "rule": rule,
        "signals": {
            "joined": signals.joined,
            "checkins": count,
            "last_checkin": last,
            "appointment_soon": signals.appointment_soon,
            "assessment": signals.assessment.value,
            "appointment_source": "server" if appt is not None else ("hint" if appointment_soon is not None else "none"),
            "assessment_source": "server" if assess is not None else ("hint" if assessment is not None else "none"),
        },
        "week": week_overview(today, rows, await practice_week(db, user.id, today)),
        "today_mood": todays.mood if todays else None,
        "today_checkin": CheckInOut.of(todays) if todays else None,
    }
