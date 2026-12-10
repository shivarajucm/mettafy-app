"""Engagement that respects the person: deterministic, explained, never
guilt-based. No streaks, nothing that can be lost.

* Welcome path: six first steps over the first week, done in any order.
* Milestones: total effort (practices, check-ins, minutes, variety,
  programmes finished). Reached once, celebrated once.
* Weekly recap: the last week in a few plain lines.
* Companion follow-up: picks up the last conversation by its title.
* Check-in reflection: today against the person's usual, plus one practice.
* Programmes: multi-day, at the person's pace (programmes.py).
* Your sky: total moments (practices + check-ins); it only grows.
* Pattern taking shape: days of check-ins towards a usual range (trends consent).
* Note to tomorrow-you: a short note the person reads the next day.
* Company: how many people practised in the last hour, only when it is
  a real count of at least COMPANY_MIN (never small, never invented).

Text is server-side and translated (app/locales, `engage.*` keys)."""

import uuid
from datetime import date, datetime, timedelta, timezone

from sqlalchemy import func, select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.db import utcnow
from app.core.i18n import language_for, t
from app.modules.identity.models import User

from . import programmes as P
from .models import Enrolment, Milestone

DEFAULT_OFFSET_MIN = 330  # India, the launch market
WELCOME_DAYS = 7
COMPANION_FOLLOWUP_DAYS = 10
COMPANY_MIN = 20  # never show a small number of people
COMPANY_WINDOW = timedelta(minutes=60)
NOTE_KEY = "note_to_tomorrow"
SKY_STEPS = (10, 25, 50, 100, 150, 200, 300, 400, 500)
SKY_STEP_AFTER = 250  # past the last step, every 250


# ── Local time ──────────────────────────────────────────────────────────────
def offset_of(user: User) -> timedelta:
    """The person's UTC offset, sent by the app (`profile.utc_offset_minutes`)."""
    raw = (user.profile or {}).get("utc_offset_minutes", DEFAULT_OFFSET_MIN)
    try:
        minutes = max(-12 * 60, min(14 * 60, int(raw)))
    except (TypeError, ValueError):
        minutes = DEFAULT_OFFSET_MIN
    return timedelta(minutes=minutes)


def local_now(user: User, at: datetime | None = None) -> datetime:
    return (at or utcnow()).astimezone(timezone(offset_of(user)))


def local_today(user: User, at: datetime | None = None) -> date:
    return local_now(user, at).date()


# ── Facts about the person (read from other modules) ────────────────────────
async def facts(db: AsyncSession, user: User) -> dict:
    from app.modules.assessment.models import AssessmentResult
    from app.modules.checkins.models import CheckIn
    from app.modules.companion.models import Conversation, Message
    from app.modules.wellness.models import PracticeSession

    uid = user.id
    counted = (PracticeSession.user_id == uid) & PracticeSession.count_it.is_(True)
    practices, seconds, variety = (await db.execute(
        select(func.count(), func.coalesce(func.sum(PracticeSession.seconds), 0),
               func.count(func.distinct(PracticeSession.activity_slug))).where(counted)
    )).one()
    breathing = await db.scalar(select(func.count()).where(
        counted, PracticeSession.activity_slug.in_(("breathing-reset", "slow-breathing", "longer-exhale",
                                                    "one-minute-reset"))))
    sleep = await db.scalar(select(func.count()).where(
        counted, PracticeSession.activity_slug.in_(("wind-down", "wind-down-checklist", "body-scan-sleep",
                                                    "sleep-story", "steady-bedtime", "sleep-basics"))))
    checkins = await db.scalar(select(func.count()).where(CheckIn.user_id == uid))
    wellbeing = await db.scalar(select(func.count()).where(AssessmentResult.user_id == uid,
                                                           AssessmentResult.instrument_id == "wellbeing"))
    talked = await db.scalar(select(func.count()).select_from(Message).join(
        Conversation, Conversation.id == Message.conversation_id).where(
        Conversation.user_id == uid, Message.role == "user"))
    finished = (await db.execute(select(Enrolment.programme).where(
        Enrolment.user_id == uid, Enrolment.status == "finished"))).scalars().all()
    return {"practices": practices, "minutes": int(seconds) // 60, "variety": variety, "breathing": breathing,
            "sleep": sleep, "checkins": checkins, "wellbeing": wellbeing, "talked": talked,
            "finished": list(finished)}


# ── Welcome path ────────────────────────────────────────────────────────────
WELCOME_STEPS = (
    # key, done when, route
    ("checkin", lambda f: f["checkins"] > 0, "/check-in"),
    ("breathe", lambda f: f["breathing"] > 0, "/breathe/breathing-reset"),
    ("wellbeing", lambda f: f["wellbeing"] > 0, "/assess/wellbeing"),
    ("wind_down", lambda f: f["sleep"] > 0, "/explore/sleep"),
    ("companion", lambda f: f["talked"] > 0, "/companion"),
    ("explore", lambda f: f["variety"] >= 3, "/explore/library"),
)


def welcome(user: User, f: dict, today: date, lang: str) -> dict | None:
    """First-week path, for people who joined in the last week."""
    joined = local_today(user, user.created_at)
    day = (today - joined).days + 1
    if day > WELCOME_DAYS:
        return None
    steps = [{"key": k, "title": t(f"engage.welcome.{k}.title", lang), "detail": t(f"engage.welcome.{k}.detail", lang),
              "done": bool(done(f)), "route": route} for k, done, route in WELCOME_STEPS]
    left = [s for s in steps if not s["done"]]
    if not left:
        return None
    return {"day": day, "of_days": WELCOME_DAYS, "done": len(steps) - len(left), "total": len(steps),
            "title": t("engage.welcome.title", lang), "next": left[0], "steps": steps,
            "note": t("engage.welcome.note", lang)}


# ── Milestones ──────────────────────────────────────────────────────────────
MILESTONES = {
    "practices": (1, 5, 10, 25, 50, 100, 250),
    "checkins": (1, 7, 30, 100, 365),
    "minutes": (60, 300, 1000, 3000),
    "variety": (5, 10, 20),
}


def reached(f: dict) -> list[str]:
    keys = [f"{family}:{n}" for family, steps in MILESTONES.items() for n in steps if f[family] >= n]
    keys += [f"programme:{p}" for p in f["finished"]]
    return keys


def milestone_text(key: str, lang: str) -> dict:
    family, _, n = key.partition(":")
    if family == "programme":
        p = P.get(n)
        return {"key": key, "title": t("engage.milestone.programme.title", lang),
                "body": t("engage.milestone.programme.body", lang, title=p.title if p else n)}
    kind = f"{family}.first" if n == "1" else family
    return {"key": key, "title": t(f"engage.milestone.{kind}.title", lang, n=n),
            "body": t(f"engage.milestone.{kind}.body", lang, n=n)}


async def update_milestones(db: AsyncSession, user: User, f: dict, today: date) -> list[Milestone]:
    """Records newly reached milestones. A brand-new account's existing
    history is recorded quietly (seen), so only new effort is celebrated."""
    have = {m.key: m for m in (await db.execute(select(Milestone).where(Milestone.user_id == user.id))).scalars()}
    first_run = not have
    new = []
    if first_run:  # marks that later visits celebrate new effort
        m = Milestone(user_id=user.id, key="start:0", reached_on=today, seen_at=utcnow())
        db.add(m)
        new.append(m)
    for key in reached(f):
        if key in have:
            continue
        # First visit: earlier history is recorded quietly; a truly first
        # practice or check-in is still celebrated.
        family = key.partition(":")[0]
        quiet = first_run and not (key.endswith(":1") and f.get(family) == 1)
        m = Milestone(user_id=user.id, key=key, reached_on=today, seen_at=utcnow() if quiet else None)
        db.add(m)
        new.append(m)
    if new:
        await db.flush()
    return [m for m in [*have.values(), *new] if m.seen_at is None]


def _rank(key: str) -> tuple[int, int]:
    family, _, n = key.partition(":")
    return (1 if family == "programme" else 0, int(n) if n.isdigit() else 0)


async def mark_seen(db: AsyncSession, user_id: uuid.UUID, key: str) -> None:
    """Seeing a milestone also settles smaller unseen ones of the same kind."""
    family = key.partition(":")[0]
    for m in (await db.execute(select(Milestone).where(Milestone.user_id == user_id,
                                                       Milestone.seen_at.is_(None)))).scalars():
        if m.key == key or (m.key.partition(":")[0] == family and _rank(m.key) <= _rank(key)):
            m.seen_at = utcnow()


# ── Weekly recap ────────────────────────────────────────────────────────────
def recap_week(today: date) -> tuple[date, date] | None:
    """The week to recap: Monday–Sunday ending on the latest Sunday, shown
    from that Sunday to Tuesday."""
    end = today - timedelta(days=(today.weekday() + 1) % 7)  # latest Sunday (today if Sunday)
    if (today - end).days > 2:
        return None
    return end - timedelta(days=6), end


async def recap(db: AsyncSession, user: User, today: date, lang: str, *, trends: bool) -> dict | None:
    from app.modules.checkins.service import in_range
    from app.modules.insights import engine as E
    from app.modules.wellness.service import practice_minutes

    week = recap_week(today)
    if week is None:
        return None
    start, end = week
    prev_start = start - timedelta(days=7)
    rows = await in_range(db, user.id, prev_start, end)
    practice = await practice_minutes(db, user.id, start, end)
    this = [r for r in rows if r.day >= start]
    before = [r for r in rows if r.day < start]
    minutes = sum(practice.values())
    practice_days = sum(1 for v in practice.values() if v > 0)
    if not this and not minutes:
        return None
    lines = [t("engage.recap.activity", lang, checkins=len(this), days=practice_days, minutes=minutes)]
    if trends:
        def avg(xs):
            xs = [x for x in xs if x is not None]
            return sum(xs) / len(xs) if len(xs) >= 3 else None
        m_now, m_before = avg([r.mood for r in this]), avg([r.mood for r in before])
        if m_now is not None and m_before is not None:
            key = "up" if m_now - m_before >= 0.5 else "down" if m_before - m_now >= 0.5 else "steady"
            lines.append(t(f"engage.recap.mood_{key}", lang))
        s_now = avg([E.sleep_hours(r.sleep) for r in this])
        s_before = avg([E.sleep_hours(r.sleep) for r in before])
        if s_now is not None and s_before is not None and abs(s_now - s_before) >= 0.5:
            lines.append(t("engage.recap.sleep_more" if s_now > s_before else "engage.recap.sleep_less", lang))
    return {"week_start": start.isoformat(), "week_end": end.isoformat(), "title": t("engage.recap.title", lang),
            "lines": lines, "checkins": len(this), "practice_days": practice_days, "minutes": minutes,
            "note": t("engage.recap.note", lang), "route": "/insights"}


# ── Companion follow-up ─────────────────────────────────────────────────────
async def companion_prompt(db: AsyncSession, user: User, lang: str) -> dict | None:
    """Picks up the person's last conversation (not private, last 10 days)."""
    from app.modules.companion.models import Conversation

    c = (await db.execute(
        select(Conversation).where(Conversation.user_id == user.id, Conversation.private.is_(False),
                                   Conversation.updated_at >= utcnow() - timedelta(days=COMPANION_FOLLOWUP_DAYS))
        .order_by(Conversation.updated_at.desc()).limit(1)
    )).scalar_one_or_none()
    if c is None or not c.title or c.title == t("companion.title.conversation", lang):
        return None
    return {"conversation_id": str(c.id), "topic": c.title,
            "text": t("engage.companion.follow_up", lang, topic=c.title), "route": "/companion"}


# ── Check-in reflection ─────────────────────────────────────────────────────
SUGGEST_FOR = {"stress": "breathing-reset", "sleep": "wind-down", "mood": "easy-walk", "steady": "mindful-pause"}


async def reflection(db: AsyncSession, user: User, day: date, lang: str, *, trends: bool) -> dict:
    """What today's check-in says next to the person's usual (28-day range),
    and one practice that fits. Without the trends consent: a thank-you and
    a practice, no comparison."""
    from app.modules.insights import engine as E
    from app.modules.insights.service import baselines, load

    data, _ = await load(db, user.id, day)
    today = data.days.get(day)
    total = len(data.days)
    lines: list[str] = []
    focus = "steady"
    if today is not None and trends:
        b = baselines(data, day - timedelta(days=1))
        if not b["mood"].ready:
            lines.append(t("engage.reflect.building", lang, n=max(0, E.BASELINE_MIN_DAYS - total)))
        else:
            if today.mood is not None and b["mood"].low is not None and today.mood < b["mood"].low:
                lines.append(t("engage.reflect.mood_low", lang))
                focus = "mood"
            elif today.mood is not None and b["mood"].high is not None and today.mood > b["mood"].high:
                lines.append(t("engage.reflect.mood_high", lang))
            else:
                lines.append(t("engage.reflect.mood_usual", lang))
            if today.sleep is not None and b["sleep"].ready and today.sleep < b["sleep"].low:
                lines.append(t("engage.reflect.sleep_low", lang))
                focus = "sleep" if focus == "steady" else focus
            if today.stress is not None and b["stress"].ready and today.stress > b["stress"].high:
                lines.append(t("engage.reflect.stress_high", lang))
                focus = "stress"
    elif today is not None:
        # No comparison without the consent; today's answers can still guide one practice.
        if today.stress is not None and today.stress >= 5:
            focus = "stress"
        elif today.sleep is not None and today.sleep <= 5:
            focus = "sleep"
        elif today.mood is not None and today.mood <= 2:
            focus = "mood"
    if total <= 1:
        lines.insert(0, t("engage.reflect.first", lang))
    slug = SUGGEST_FOR[focus]
    return {"title": t("engage.reflect.title", lang), "lines": lines,
            "suggestion": {"slug": slug, "title": activity_title(slug, lang),
                           "reason": t(f"engage.reflect.why_{focus}", lang)},
            "compared": trends and today is not None}


def activity_title(slug: str, lang: str) -> str:
    """Translated name where the server has one, else the catalogue title."""
    try:
        return t(f"activity.{slug}", lang)
    except KeyError:
        from app.modules.wellness.catalog import ACTIVITIES

        return next((a["title"] for a in ACTIVITIES if a["slug"] == slug), slug)


# ── Programmes ──────────────────────────────────────────────────────────────
async def active_enrolment(db: AsyncSession, user_id: uuid.UUID) -> Enrolment | None:
    return (await db.execute(select(Enrolment).where(Enrolment.user_id == user_id,
                                                     Enrolment.status == "active"))).scalar_one_or_none()


# Programmes are part of Mettafy Pro; the first day is open to everyone as a
# preview. Locked days keep their titles (so people can see what the
# programme covers) but not their content.
FREE_DAYS = 1


async def is_pro(db: AsyncSession, user_id) -> bool:
    from app.modules.billing import service as billing

    return await billing.is_pro(db, user_id)


def day_locked(n: int, pro: bool) -> bool:
    return not pro and n > FREE_DAYS


def programme_out(p: P.Programme, e: Enrolment | None = None, *, recommended: str | None = None,
                  include_days: bool = True, pro: bool = True) -> dict:
    done = {d["day"] for d in (e.done if e else [])}
    next_day = next((n for n in range(1, p.length + 1) if n not in done), None)
    out = {"id": p.id, "title": p.title, "summary": p.summary, "goal": p.goal, "area": p.area,
           "days": p.length, "minutes_a_day": p.minutes_a_day, "version": p.version,
           "review_status": p.review_status, "recommended_because": recommended,
           "pro": True, "free_days": FREE_DAYS, "locked": not pro,
           "enrolment": None if e is None else {"status": e.status, "started_on": e.started_on.isoformat(),
                                                "done": len(done), "next_day": next_day,
                                                "waiting_for_pro": next_day is not None
                                                and day_locked(next_day, pro)}}
    if include_days:
        out["day_list"] = []
        for n, d in enumerate(p.days, start=1):
            lock = day_locked(n, pro)
            out["day_list"].append({
                "day": n, "title": d.title, "done": n in done, "locked": lock,
                "intro": None if lock else d.intro, "activity": None if lock else d.activity,
                "reflect": None if lock else d.reflect,
                "open": not lock and (n in done or n == next_day)})
    return out


def today_card(p: P.Programme, e: Enrolment, today: date, lang: str, *, pro: bool = True) -> dict | None:
    """Home card for the next programme day; quiet once today's day is done."""
    done = e.done or []
    if any(d.get("on") == today.isoformat() for d in done):
        return None
    n = next((n for n in range(1, p.length + 1) if n not in {d["day"] for d in done}), None)
    if n is None or day_locked(n, pro):  # Home stays free of upgrade prompts
        return None
    d = p.days[n - 1]
    return {"programme": p.id, "programme_title": p.title, "day": n, "of_days": p.length, "title": d.title,
            "intro": d.intro, "activity": d.activity, "label": t("engage.programme.day", lang, n=n, total=p.length)}


def tomorrow_card(p: P.Programme, e: Enrolment, today: date, lang: str, *, pro: bool = True) -> dict | None:
    """After today's programme day is done: a quiet look at the next one.
    It waits for the person; nothing is lost if they don't come."""
    done = e.done or []
    if not any(d.get("on") == today.isoformat() for d in done):
        return None
    n = next((n for n in range(1, p.length + 1) if n not in {d["day"] for d in done}), None)
    if n is None or day_locked(n, pro):  # Home stays free of upgrade prompts
        return None
    d = p.days[n - 1]
    return {"programme": p.id, "programme_title": p.title, "day": n, "of_days": p.length, "title": d.title,
            "intro": d.intro, "activity": d.activity, "label": t("engage.programme.day", lang, n=n, total=p.length)}


async def complete_day(db: AsyncSession, user: User, e: Enrolment, n: int, today: date) -> Enrolment:
    p = P.get(e.programme)
    done = list(e.done or [])
    if n in {d["day"] for d in done}:
        return e
    expected = next(k for k in range(1, p.length + 1) if k not in {d["day"] for d in done})
    if n != expected:
        raise ValueError("Days open one after another")
    done.append({"day": n, "on": today.isoformat()})
    e.done = done
    if len(done) == p.length:
        e.status, e.finished_on = "finished", today
    return e


def recommend(goals: list[str], from_checks: dict[str, str]) -> dict[str, str]:
    """programme id → why it is suggested: "check" (an area stood out in a
    recent check) before "goal" (a goal the person chose)."""
    out: dict[str, str] = {}
    for p in P.ALL:
        if p.goal in from_checks:
            out[p.id] = "check"
        elif p.goal in goals:
            out[p.id] = "goal"
    return out


async def recommendations(db: AsyncSession, user: User, today: date) -> dict[str, str]:
    from app.modules.wellness.recommender import normalise_goals
    from app.modules.wellness.service import _screening_goals

    return recommend(normalise_goals((user.profile or {}).get("goals")), await _screening_goals(db, user, today))


# ── Your sky, pattern, note, company ───────────────────────────────────────
def sky_next(moments: int) -> int:
    """The next constellation strictly above `moments`."""
    for n in SKY_STEPS:
        if n > moments:
            return n
    last = SKY_STEPS[-1]
    return last + ((moments - last) // SKY_STEP_AFTER + 1) * SKY_STEP_AFTER


def sky(f: dict) -> dict:
    """Total effort only: practices that counted plus check-ins. Never goes down."""
    moments = int(f["practices"]) + int(f["checkins"])
    return {"moments": moments, "next": sky_next(moments)}


async def pattern(db: AsyncSession, user: User, *, trends: bool) -> dict | None:
    """Days of check-ins towards the person's usual range (needs `trends`)."""
    if not trends:
        return None
    from app.modules.checkins.models import CheckIn
    from app.modules.insights.engine import BASELINE_MIN_DAYS

    days = await db.scalar(select(func.count(func.distinct(CheckIn.day))).where(CheckIn.user_id == user.id)) or 0
    return {"days": min(days, BASELINE_MIN_DAYS), "needed": BASELINE_MIN_DAYS, "ready": days >= BASELINE_MIN_DAYS}


def note(user: User, today: date) -> dict:
    """The note to tomorrow-you: readable on the day it was written for."""
    n = (user.profile or {}).get(NOTE_KEY) or {}
    for_day = n.get("for_day")
    read = None
    if for_day == today.isoformat() and n.get("text"):
        read = {"text": n["text"], "written_at": n.get("written_at")}
    return {"read": read, "saved_for_tomorrow": for_day == (today + timedelta(days=1)).isoformat()}


def save_note(user: User, text: str, day: date) -> str:
    """Stores the note for the day after `day`; returns that day (ISO)."""
    for_day = (day + timedelta(days=1)).isoformat()
    user.profile = {**(user.profile or {}),
                    NOTE_KEY: {"text": text, "for_day": for_day, "written_at": utcnow().isoformat()}}
    return for_day


def delete_note(user: User) -> None:
    user.profile = {k: v for k, v in (user.profile or {}).items() if k != NOTE_KEY}


async def company(db: AsyncSession) -> dict | None:
    """People who started a practice in the last hour; null below COMPANY_MIN."""
    from app.modules.wellness.models import PracticeSession

    count = await db.scalar(select(func.count(func.distinct(PracticeSession.user_id))).where(
        PracticeSession.started_at >= utcnow() - COMPANY_WINDOW)) or 0
    return {"count": count} if count >= COMPANY_MIN else None


# ── Home bundle ─────────────────────────────────────────────────────────────
async def home(db: AsyncSession, user: User, today: date | None = None) -> dict:
    from app.modules.consent.models import Purpose
    from app.modules.consent.service import has_consent

    lang = language_for(user)
    today = today or local_today(user)
    f = await facts(db, user)
    trends = await has_consent(db, user.id, Purpose.trends)
    unseen = await update_milestones(db, user, f, today)
    top = max(unseen, key=lambda m: _rank(m.key), default=None)
    e = await active_enrolment(db, user.id)
    p = P.get(e.programme) if e else None
    pro = await is_pro(db, user.id) if p else True
    out = {
        "welcome": welcome(user, f, today, lang),
        "milestone": milestone_text(top.key, lang) if top else None,
        "recap": await recap(db, user, today, lang, trends=trends),
        "companion": await companion_prompt(db, user, lang),
        "programme": today_card(p, e, today, lang, pro=pro) if p and P.offered(p) else None,
        "tomorrow": tomorrow_card(p, e, today, lang, pro=pro) if p and P.offered(p) else None,
        "sky": sky(f),
        "pattern": await pattern(db, user, trends=trends),
        "note": note(user, today),
        "company": await company(db),
    }
    await db.commit()
    return out
