"""Gentle reminders, run by the background jobs (app/jobs.py).

Rules (all must hold):
* the `reminders` consent is on and notifications aren't paused;
* the slot is on, its time has come today (local time, within SLOT_WINDOW),
  and it isn't quiet hours;
* at most DAILY_CAP nudges a day, and one of each kind;
* nothing for QUIET_AFTER_CRISIS after a safety event;
* each nudge only when it still helps: no plan reminder once the day's
  plan is done, no check-in reminder once checked in.

Wording never mentions missed days or losing anything. Notifications are
in-app for now; push delivery reads the same rows later."""

from datetime import datetime, time, timedelta

from sqlalchemy import func, select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.i18n import language_for, t
from app.modules.consent.models import Purpose
from app.modules.consent.service import has_consent
from app.modules.identity.models import Role, User

from . import programmes as P
from . import service as S
from .models import NudgeSent

DAILY_CAP = 2
SLOT_WINDOW = timedelta(hours=2)  # a slot missed by more than this waits for tomorrow
QUIET_AFTER_CRISIS = timedelta(hours=48)
WELCOME_BACK_AFTER = 7  # days without opening anything
WELCOME_BACK_EVERY = 30  # at most once in this many days


def _hm(s: str) -> time:
    h, m = s.split(":")
    return time(int(h), int(m))


def in_quiet_hours(now: time, start: str, end: str) -> bool:
    a, b = _hm(start), _hm(end)
    return (a <= now or now < b) if a > b else (a <= now < b)


def prefs_of(user: User) -> dict:
    from app.modules.privacy.schemas import NotificationPrefs

    raw = (user.profile or {}).get("notifications") or {}
    try:
        return NotificationPrefs.model_validate(raw).model_dump()
    except Exception:  # a bad stored value never stops reminders working with defaults
        return NotificationPrefs().model_dump()


def due_slot(prefs: dict, local: datetime) -> str | None:
    """The slot whose time has just come (within SLOT_WINDOW), if any."""
    q = prefs["quiet_hours"]
    if q["on"] and in_quiet_hours(local.time(), q["start"], q["end"]):
        return None
    for key, slot in prefs["slots"].items():
        if not slot["on"]:
            continue
        at = local.replace(hour=_hm(slot["time"]).hour, minute=_hm(slot["time"]).minute, second=0, microsecond=0)
        if timedelta(0) <= local - at <= SLOT_WINDOW:
            return key
    return None


async def _state(db: AsyncSession, user: User, day) -> dict:
    from app.modules.checkins.models import CheckIn
    from app.modules.wellness.models import PracticeSession, Routine, RoutineItem

    checked_in = await db.scalar(select(func.count()).where(CheckIn.user_id == user.id, CheckIn.day == day))
    routine = (await db.execute(select(Routine).where(Routine.user_id == user.id, Routine.day == day))).scalar_one_or_none()
    left = None
    if routine is not None:
        left = await db.scalar(select(func.count()).where(RoutineItem.routine_id == routine.id,
                                                          RoutineItem.done.is_(False)))
    practised = await db.scalar(select(func.count()).where(PracticeSession.user_id == user.id,
                                                           PracticeSession.day == day,
                                                           PracticeSession.count_it.is_(True)))
    last_active = max(filter(None, [
        await db.scalar(select(func.max(CheckIn.day)).where(CheckIn.user_id == user.id)),
        await db.scalar(select(func.max(PracticeSession.day)).where(PracticeSession.user_id == user.id)),
    ]), default=None)
    return {"checked_in": bool(checked_in), "plan_left": left, "practised": practised, "last_active": last_active}


def choose(slot: str, st: dict, *, day, joined, weekday: int, programme: dict | None,
           recap_ready: bool, insights_on: bool, recent: set[str]) -> str | None:
    """Which nudge (if any) this slot should carry. Pure, for testing."""
    inactive = st["last_active"] is None or (day - st["last_active"]).days >= WELCOME_BACK_AFTER
    if inactive and (day - joined).days >= WELCOME_BACK_AFTER:
        return None if "welcome_back" in recent else "welcome_back"
    if slot == "morning":
        if programme is not None:
            return "programme"
        if st["plan_left"] != 0 and not st["practised"]:
            return "morning"
    if slot == "midday" and not st["practised"]:
        return "midday"
    if slot == "evening":
        if weekday == 6 and recap_ready and insights_on:
            return "recap"
        if not st["checked_in"]:
            return "checkin"
    if slot == "wind_down" and st["plan_left"] != 0:
        return "wind_down"
    return None


ROUTES = {"morning": "/explore/routine", "midday": "/breathe/one-minute-reset", "checkin": "/check-in",
          "wind_down": "/explore/sleep", "recap": "/home", "welcome_back": "/home", "programme": "/explore/programmes"}
KINDS = {"recap": "insight", "programme": "routine"}


async def run(db: AsyncSession, at: datetime, *, dry_run: bool = False) -> dict:
    from app.modules.notifications.service import notify
    from app.modules.safety.models import SafetyEvent

    sent: dict[str, int] = {}
    users = (await db.execute(select(User).where(User.role == Role.consumer, User.onboarded.is_(True)))).scalars().all()
    for user in users:
        prefs = prefs_of(user)
        if prefs["pause_all"]:
            continue
        local = S.local_now(user, at)
        slot = due_slot(prefs, local)
        if slot is None:
            continue
        day = local.date()
        today_keys = set((await db.execute(select(NudgeSent.key).where(
            NudgeSent.user_id == user.id, NudgeSent.day == day))).scalars())
        if len(today_keys) >= DAILY_CAP:
            continue
        if not await has_consent(db, user.id, Purpose.reminders):
            continue
        crisis = await db.scalar(select(func.count()).where(SafetyEvent.user_id == user.id,
                                                            SafetyEvent.created_at >= at - QUIET_AFTER_CRISIS))
        if crisis:
            continue
        recent = set((await db.execute(select(NudgeSent.key).where(
            NudgeSent.user_id == user.id, NudgeSent.day > day - timedelta(days=WELCOME_BACK_EVERY)))).scalars())
        st = await _state(db, user, day)
        lang = language_for(user)
        e = await S.active_enrolment(db, user.id)
        p = P.get(e.programme) if e else None
        card = (S.today_card(p, e, day, lang, pro=await S.is_pro(db, user.id))
                if p and P.offered(p) else None)
        recap_ready = False
        if slot == "evening" and day.weekday() == 6:
            recap_ready = await S.recap(db, user, day, lang, trends=False) is not None
        key = choose(slot, st, day=day, joined=S.local_today(user, user.created_at), weekday=day.weekday(),
                     programme=card, recap_ready=recap_ready, insights_on=prefs["topics"].get("insights", True),
                     recent=recent)
        if key is None or key in today_keys:
            continue
        sent[key] = sent.get(key, 0) + 1
        if dry_run:
            continue
        values = {"n": card["day"], "total": card["of_days"], "title": card["title"]} if key == "programme" else {}
        await notify(db, user.id, kind=KINDS.get(key, "routine"), title=t(f"engage.nudge.{key}.title", lang, **values),
                     body=t(f"engage.nudge.{key}.body", lang, **values), route=ROUTES[key])
        db.add(NudgeSent(user_id=user.id, key=key, day=day))
        await db.commit()
    return sent
