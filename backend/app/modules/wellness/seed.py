"""Demo data: the published catalogue, and four weeks of Maya's practice
consistent with the app (≈42 minutes this week, Thursday dip, today's
morning stretch and breathing reset done)."""

from datetime import datetime, time, timedelta, timezone

from sqlalchemy.ext.asyncio import AsyncSession

from app.core.db import utcnow

from .catalog import ACTIVITIES, REVIEW_DUE, REVIEWED_AT, REVIEWED_BY
from .models import (
    Activity,
    Feedback,
    PracticeSession,
    Rating,
    ReviewStatus,
    Routine,
    RoutineItem,
    SavedActivity,
    SleepEntry,
    SleepRating,
    Slot,
    WindDownPlan,
)
from .router import DEFAULT_WIND_DOWN_STEPS

ORDER = 30

# Days back from today → sessions (slug, minutes, completed, counted).
# This week totals 8 + 11 + 3 + 0 + 12 + 0 + 8 = 42 minutes.
THIS_WEEK = {
    6: [("morning-stretch", 8, True, True)],
    5: [("breathing-reset", 3, True, True), ("morning-stretch", 8, True, True)],
    4: [("five-senses", 3, True, True)],
    3: [("longer-exhale", 1, False, False)],  # stopped early, not counted; felt uncomfortable
    2: [("body-scan-sleep", 12, True, True)],
    1: [],
    0: [("morning-stretch", 5, False, True), ("breathing-reset", 3, True, True)],
}
EARLIER = [  # weeks 2–4, oldest last; one list per day, newest first
    [[("wind-down", 10, True, True)], [], [("chair-yoga", 6, True, True)], [("breathing-reset", 3, True, True)],
     [("body-scan-sleep", 12, True, True)], [], [("morning-stretch", 8, True, True)]],
    [[("loving-kindness", 4, False, True)], [("five-senses", 3, True, True)], [], [("easy-walk", 10, True, True)],
     [("breathing-reset", 3, True, True)], [("body-scan-sleep", 12, True, True)], []],
    [[], [("one-minute-reset", 1, True, True)], [("morning-stretch", 8, True, True)], [], [],
     [("breathing-reset", 3, True, True)], [("wind-down", 10, True, True)]],
]
FEEDBACK = [  # (days back, slug, rating)
    (24, "wind-down", Rating.helpful),
    (16, "body-scan-sleep", Rating.helpful),
    (14, "loving-kindness", Rating.not_helpful),
    (11, "breathing-reset", Rating.helpful),
    (4, "five-senses", Rating.helpful),
    (3, "longer-exhale", Rating.uncomfortable),
    (2, "body-scan-sleep", Rating.helpful),
]
# Nights before each of the last 7 days (oldest first): hours slept.
SLEEP_WEEK = [6.2, 6.7, 5.6, 6.5, 7.0, 7.6, 7.2]
TODAY_PLAN = [
    (Slot.morning, "morning-stretch", True),
    (Slot.midday, "breathing-reset", True),
    (Slot.afternoon, "easy-walk", False),
    (Slot.evening, "body-scan-sleep", False),
    (Slot.before_sleep, "wind-down-checklist", False),
]


def _rating(hours: float) -> SleepRating:
    return SleepRating.restless if hours < 6 else SleepRating.rested if hours >= 7.5 else SleepRating.okay


async def seed(db: AsyncSession, ctx: dict) -> None:
    by_slug = {}
    for spec in ACTIVITIES:
        a = Activity(**spec, review_status=ReviewStatus.published, reviewed_by=REVIEWED_BY,
                     reviewed_at=REVIEWED_AT, review_date=REVIEW_DUE, version=1)
        db.add(a)
        by_slug[a.slug] = a
    await db.flush()

    maya = ctx.get("maya")
    if maya is None:
        return
    today = utcnow().date()

    def at(day, hour):
        return datetime.combine(day, time(hour, 15), tzinfo=timezone.utc)

    sessions: dict[tuple[int, str], PracticeSession] = {}

    def add_sessions(back: int, items: list) -> None:
        day = today - timedelta(days=back)
        for n, (slug, minutes, completed, counted) in enumerate(items):
            start = at(day, 7 + n * 5)
            s = PracticeSession(user_id=maya.id, activity_slug=slug, day=day, started_at=start,
                                ended_at=start + timedelta(minutes=minutes), seconds=minutes * 60,
                                completed=completed, count_it=counted)
            db.add(s)
            sessions[(back, slug)] = s

    for back, items in THIS_WEEK.items():
        add_sessions(back, items)
    for w, week in enumerate(EARLIER):
        for d, items in enumerate(week):
            add_sessions(7 * (w + 1) + d, items)
    await db.flush()

    for back, slug, rating in FEEDBACK:
        s = sessions.get((back, slug))
        db.add(Feedback(user_id=maya.id, activity_slug=slug, session_id=s.id if s else None, rating=rating,
                        created_at=at(today - timedelta(days=back), 20)))

    for slug in ("body-scan-sleep", "gentle-evening-flow"):
        db.add(SavedActivity(user_id=maya.id, activity_slug=slug))

    db.add(WindDownPlan(user_id=maya.id, start="22:15", lights_out="22:45", minutes=20,
                        steps=list(DEFAULT_WIND_DOWN_STEPS), enabled=True, checks=[True, False, False],
                        checks_day=today))

    for i, hours in enumerate(SLEEP_WEEK):
        night = today - timedelta(days=7 - i)
        db.add(SleepEntry(user_id=maya.id, night=night, rating=_rating(hours), hours=hours))
    for back in range(8, 15):
        hours = [6.4, 6.9, 5.9, 6.6, 7.1, 6.8, 6.3][back - 8]
        db.add(SleepEntry(user_id=maya.id, night=today - timedelta(days=back), rating=_rating(hours), hours=hours))

    routine = Routine(user_id=maya.id, day=today)
    db.add(routine)
    await db.flush()
    for slot, slug, done in TODAY_PLAN:
        db.add(RoutineItem(routine_id=routine.id, user_id=maya.id, slot=slot, activity_slug=slug,
                           reason=by_slug[slug].reason, done=done, done_at=at(today, 8) if done else None))
    await db.flush()
