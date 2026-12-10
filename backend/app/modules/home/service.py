"""Home summary: which lead card applies and the week overview. Plain,
deterministic rules (BACKEND.md "Deterministic first")."""

import enum
from dataclasses import dataclass
from datetime import date, timedelta

from app.modules.checkins.models import CheckIn
from app.modules.checkins.service import sleep_hours

NEW_USER_DAYS = 7  # a fresh account with no check-ins is "new" for a week
INACTIVE_DAYS = 7  # no check-in for this long → "no recent activity"


class Lead(str, enum.Enum):
    """Matches the app's `HomeLead` names."""

    newUser = "newUser"
    returning = "returning"
    incomplete = "incomplete"
    completed = "completed"
    appointment = "appointment"
    inactive = "inactive"
    review = "review"


class Assessment(str, enum.Enum):
    none = "none"
    in_progress = "in_progress"
    completed = "completed"
    review = "review"  # a recent screening suggests talking to a professional


@dataclass(frozen=True)
class Signals:
    today: date
    joined: date
    checkins: int
    last_checkin: date | None
    appointment_soon: bool = False
    assessment: Assessment = Assessment.none


def choose_lead(s: Signals) -> tuple[Lead, str]:
    """(lead, rule). First match wins; the order is what the person most
    needs next: human-care suggestions, then a booked session, then an
    unfinished or new screening result, then routine engagement."""
    if s.assessment == Assessment.review:
        return Lead.review, "assessment_review"
    if s.appointment_soon:
        return Lead.appointment, "appointment_within_7_days"
    if s.assessment == Assessment.in_progress:
        return Lead.incomplete, "assessment_in_progress"
    if s.assessment == Assessment.completed:
        return Lead.completed, "assessment_completed_recently"
    age = (s.today - s.joined).days
    if s.checkins == 0:
        if age < NEW_USER_DAYS:
            return Lead.newUser, "joined_recently_no_checkins"
        return Lead.inactive, "no_checkins_since_joining"
    if s.last_checkin is not None and (s.today - s.last_checkin).days >= INACTIVE_DAYS:
        return Lead.inactive, "no_checkin_for_7_days"
    return Lead.returning, "recent_checkins"


def hours_label(h: float | None) -> str | None:
    if h is None:
        return None
    total = round(h * 60)
    return f"{total // 60} h {total % 60:02d} m"


def week_overview(today: date, rows: list[CheckIn], practice: dict[date, int] | None = None) -> dict:
    """The 7 days ending today, oldest first."""
    days = [today - timedelta(days=i) for i in range(6, -1, -1)]
    by_day = {c.day: c for c in rows}
    sleeps = [sleep_hours(c.sleep) for c in rows if c.sleep is not None]
    avg = round(sum(sleeps) / len(sleeps), 2) if sleeps else None
    return {
        "start": days[0],
        "end": today,
        "days": 7,
        "check_ins": sum(1 for d in days if d in by_day),
        "practice_minutes": sum((practice or {}).get(d, 0) for d in days),
        "practice": [{"day": d, "minutes": (practice or {}).get(d, 0)} for d in days],
        "average_sleep_hours": avg,
        "average_sleep": hours_label(avg),
        "mood": [{"day": d, "mood": by_day[d].mood if d in by_day else None} for d in days],
        "sleep_hours": [
            {"day": d, "hours": sleep_hours(by_day[d].sleep) if d in by_day else None} for d in days
        ],
    }


async def practice_week(db, user_id, today: date) -> dict[date, int]:
    """Minutes practised per day for the 7 days ending today (wellness)."""
    try:
        from app.modules.wellness.service import practice_minutes
    except ImportError:
        return {}
    return await practice_minutes(db, user_id, today - timedelta(days=6), today)


async def appointment_hint(db, user_id) -> bool | None:
    """True when the person has a session in the next 7 days (care)."""
    try:
        from app.modules.care.service import next_appointment
    except ImportError:
        return None
    nxt = await next_appointment(db, user_id)
    return bool(nxt and nxt.get("within_7_days"))


REVIEW_DAYS = 14  # a result suggesting a conversation stays on Home this long
COMPLETED_DAYS = 3  # "your result is ready" shows for a few days


async def assessment_hint(db, user_id) -> Assessment | None:
    """Latest screening state, through the assessment module's service.
    Order: a recent result that suggests talking to someone → a check in
    progress → a fresh result → nothing."""
    try:
        from app.modules.assessment import service as assess
    except ImportError:  # module not installed
        return None
    from app.core.db import utcnow

    now = utcnow()
    results = await assess.results_for(db, user_id)
    recent = [r for r in results if (now - r.created_at).days < REVIEW_DAYS]
    if any(r.review_recommended for r in recent):
        return Assessment.review
    if await assess.open_sessions(db, user_id):
        return Assessment.in_progress
    if any((now - r.created_at).days < COMPLETED_DAYS for r in recent):
        return Assessment.completed
    return Assessment.none
