"""/wellness: the reviewed practice library, today's routine, practice
sessions and feedback, saved sessions, wind-down and sleep (blueprint §5).

Every recommendation explains itself, skipping never costs anything (no
streaks), and "uncomfortable" / "made me feel worse" stop a practice being
suggested again."""

import uuid
from datetime import date, timedelta

from fastapi import APIRouter, BackgroundTasks, Depends, HTTPException, Query
from sqlalchemy import delete, select
from sqlalchemy.ext.asyncio import AsyncSession

from app.ai.safety import crisis_resources, screen
from app.core import media
from app.core.db import get_db, utcnow
from app.core.deps import consumer_only, current_user
from app.modules.identity.models import User
from app.modules.safety.service import record_safety_event

from . import recommender as rec
from . import service as svc
from .models import (
    Feedback,
    PracticeSession,
    Rating,
    RoutineItem,
    SavedActivity,
    SleepEntry,
    Slot,
    WindDownPlan,
)
from .schemas import (
    ChecksIn,
    FeedbackIn,
    ItemAction,
    MinimumIn,
    SessionComplete,
    SessionMood,
    SessionStart,
    SleepIn,
    SlotIn,
    SwapIn,
    WindDownIn,
)

router = APIRouter(prefix="/wellness", tags=["wellness"])

PRO_PRACTICE = ("This session is part of Mettafy Pro. Breathing, grounding and the shorter sessions stay free.")
DEFAULT_WIND_DOWN_STEPS = ["Dim the lights", "Set the phone to Do Not Disturb", "Body scan for sleep · 12 min"]


# ── library ────────────────────────────────────────────────────────────────
@router.get("/banners")
async def banners(_: User = Depends(current_user)):
    """Wide images for the practice screens; null where none is added yet
    (the app keeps its gradient)."""
    return media.banners()


@router.get("/activities")
async def list_activities(
    background: BackgroundTasks,
    q: str | None = Query(default=None, max_length=100),
    category: str | None = None,
    max_minutes: int | None = Query(default=None, ge=1, le=120),
    min_minutes: int | None = Query(default=None, ge=0, le=120),
    format: str | None = Query(default=None, pattern="^(audio|video|text|guided)$"),
    chair: bool | None = None,
    eyes_open: bool | None = None,
    tag: str | None = Query(default=None, max_length=30),
    user: User = Depends(current_user),
    db: AsyncSession = Depends(get_db),
):
    rows = await svc.search(db, q=q, category=category, max_minutes=max_minutes, min_minutes=min_minutes,
                            fmt=format, chair=chair, eyes_open=eyes_open, tag=tag)
    if await svc.needs_embeddings(db):
        background.add_task(svc.embed_missing)  # after the response; never blocks it
    fb = await svc.feedback_state(db, user.id)
    pro = await svc.user_is_pro(db, user.id)
    return {
        "items": [svc.summary(a, pro=pro) | {"suppressed": a.slug in fb["suppressed"]} for a in rows],
        "count": len(rows),
    }


@router.get("/activities/{slug}")
async def get_activity(slug: str, user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    a = await svc.get_published(db, slug)
    cat = await svc.catalog(db)
    fb = await svc.feedback_state(db, user.id)
    alts = [cat[s] for s in a.alternatives or [] if s in cat]
    if not alts:  # fall back to gentler options in the same category
        alts = sorted(
            (x for x in cat.values() if x.category == a.category and x.slug != a.slug and x.minutes <= a.minutes),
            key=lambda x: (not (x.eyes_open or x.chair_friendly), x.minutes, x.slug),
        )[:2]
    saved = await db.scalar(
        select(SavedActivity.id).where(SavedActivity.user_id == user.id, SavedActivity.activity_slug == slug)
    )
    pro = await svc.user_is_pro(db, user.id)
    if not pro and svc.is_premium(a.slug):  # a locked session points to free ones first
        alts = sorted(alts, key=lambda x: svc.is_premium(x.slug))
    return svc.detail(a, pro=pro) | {
        "alternatives_detail": [svc.summary(x, pro=pro) for x in alts if x.slug not in fb["suppressed"]],
        "saved": saved is not None,
        "suppressed": slug in fb["suppressed"],
        "my_feedback": await db.scalar(
            select(Feedback.rating).where(Feedback.user_id == user.id, Feedback.activity_slug == slug)
            .order_by(Feedback.created_at.desc()).limit(1)
        ),
    }


@router.post("/activities/{slug}/feedback")
async def give_feedback(slug: str, body: FeedbackIn, user: User = Depends(consumer_only),
                        db: AsyncSession = Depends(get_db)):
    a = await svc.get_published(db, slug)
    if body.session_id is not None:
        s = await db.get(PracticeSession, body.session_id)
        if s is None or s.user_id != user.id or s.activity_slug != slug:
            raise HTTPException(404, "That session was not found")
    db.add(Feedback(user_id=user.id, activity_slug=slug, session_id=body.session_id, rating=body.rating))
    await db.flush()
    out: dict = {"rating": body.rating.value, "suppressed": body.rating in svc.SUPPRESSING}
    if body.rating in svc.SUPPRESSING:
        await svc.replace_suppressed(db, user, slug, svc.resolve_day(None) - timedelta(days=1))
        fb = await svc.feedback_state(db, user.id)
        cat = await svc.catalog(db)
        gentler = next((cat[s] for s in a.alternatives or [] if s in cat and s not in fb["suppressed"]), None)
        out["alternative"] = svc.summary(gentler) if gentler else None
    match body.rating:
        case Rating.helpful:
            out["message"] = "Thank you. We will suggest more like this."
        case Rating.not_helpful:
            out["message"] = "Thanks for saying. We will suggest it less often and try something different."
        case Rating.uncomfortable:
            out["message"] = ("Thank you for telling us. We will stop suggesting this one. "
                              "You never need to push through discomfort.")
        case Rating.made_worse:
            out["message"] = ("We are sorry it made things harder. We will not suggest it again. "
                              "If the feeling stays with you, talking to someone can help.")
            out["support"] = {
                "options": [
                    {"kind": "companion", "title": "Talk it through", "detail": "AI companion · not a clinician"},
                    {"kind": "professional", "title": "Find a professional",
                     "detail": "Counsellors and psychologists with time this week"},
                    {"kind": "crisis", "title": "Need help right now?", "detail": "Free, immediate support, any time"},
                ],
                "resources": crisis_resources(),
                "note": "Mettafy supports wellbeing. It does not diagnose or treat.",
            }
    await db.commit()
    return out


# ── saved sessions ─────────────────────────────────────────────────────────
@router.get("/saved")
async def list_saved(user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    slugs = (
        await db.execute(
            select(SavedActivity.activity_slug).where(SavedActivity.user_id == user.id)
            .order_by(SavedActivity.created_at.desc())
        )
    ).scalars().all()
    cat = await svc.catalog(db)
    return {"items": [svc.summary(cat[s]) for s in slugs if s in cat]}


@router.put("/saved/{slug}")
async def save(slug: str, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    await svc.get_published(db, slug)
    found = await db.scalar(
        select(SavedActivity).where(SavedActivity.user_id == user.id, SavedActivity.activity_slug == slug)
    )
    if found is None:
        db.add(SavedActivity(user_id=user.id, activity_slug=slug))
        await db.commit()
    return {"slug": slug, "saved": True}


@router.delete("/saved/{slug}")
async def unsave(slug: str, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    await db.execute(
        delete(SavedActivity).where(SavedActivity.user_id == user.id, SavedActivity.activity_slug == slug)
    )
    await db.commit()
    return {"slug": slug, "saved": False}


# ── routine ────────────────────────────────────────────────────────────────
@router.get("/routine/today")
async def routine_today(day: date | None = None, user: User = Depends(consumer_only),
                        db: AsyncSession = Depends(get_db)):
    r = await svc.get_or_create_routine(db, user, svc.resolve_day(day))
    out = await svc.routine_out(db, r)
    await db.commit()
    return out


@router.patch("/routine/items/{item_id}")
async def update_item(item_id: uuid.UUID, body: ItemAction, user: User = Depends(consumer_only),
                      db: AsyncSession = Depends(get_db)):
    item, routine = await svc.own_item(db, user, item_id)
    match body.action:
        case "done":
            item.done, item.skipped, item.done_at = True, False, utcnow()
        case "undone":
            item.done, item.done_at = False, None
        case "skip":  # never penalised: nothing else changes
            item.skipped, item.done, item.done_at = True, False, None
        case "unskip":
            item.skipped = False
    await db.commit()
    return await svc.routine_out(db, routine)


@router.post("/routine/items/{item_id}/swap")
async def swap_item(item_id: uuid.UUID, body: SwapIn, user: User = Depends(consumer_only),
                    db: AsyncSession = Depends(get_db)):
    item, routine = await svc.own_item(db, user, item_id)
    cat = await svc.catalog(db)
    current = cat.get(item.activity_slug)
    taken = {i.activity_slug for i in await svc.routine_items(db, routine) if i.id != item.id}
    if body.activity_slug:
        new = await svc.get_published(db, body.activity_slug)
        reason = f"You swapped this in for {current.title}." if current else "You chose this."
    else:
        ctx = await svc.planner_context(db, user, routine.day)
        by_slug = {s: svc.as_dict(a) for s, a in cat.items()}
        base = svc.as_dict(current) if current else {"slug": item.activity_slug, "minutes": 999, "alternatives": []}
        alt = rec.best_alternative(by_slug, base, item.slot.value, ctx, exclude=taken | {item.activity_slug})
        if alt is None:
            raise HTTPException(409, "There is no other option for this slot right now. You can skip it instead.")
        new = cat[alt["slug"]]
        reason = "A shorter or gentler option for today."
    item.activity_slug = new.slug
    item.reason = reason
    item.chosen_by = "swap"
    item.done, item.skipped, item.done_at = False, False, None
    await db.commit()
    return await svc.routine_out(db, routine)


@router.get("/routine/slots/{slot}/choices")
async def slot_choices(slot: Slot, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    """Edit mode: what suits this slot, best match first."""
    cat = await svc.catalog(db)
    ctx = await svc.planner_context(db, user, svc.resolve_day(None))
    ranked = rec.candidates([svc.as_dict(a) for a in cat.values()], slot.value, ctx)
    return {"items": [svc.summary(cat[a["slug"]]) | {"reason": why} for _, a, why in ranked]}


@router.put("/routine/slots/{slot}")
async def set_slot(slot: Slot, body: SlotIn, user: User = Depends(consumer_only),
                   db: AsyncSession = Depends(get_db)):
    routine = await svc.get_or_create_routine(db, user, svc.resolve_day(body.day))
    routine.minimum_day, routine.minimum_slot = False, None  # editing shows the full day again
    existing = next((i for i in await svc.routine_items(db, routine) if i.slot == slot), None)
    if body.activity_slug is None:
        if existing is not None:
            await svc.delete_item(db, existing)
    else:
        a = await svc.get_published(db, body.activity_slug)
        reason = f"You chose this for your {svc.SLOT_LABELS[slot.value]}."
        if existing is None:
            db.add(RoutineItem(routine_id=routine.id, user_id=user.id, slot=slot, activity_slug=a.slug,
                               reason=reason, chosen_by="person"))
        else:
            existing.activity_slug, existing.reason, existing.chosen_by = a.slug, reason, "person"
            existing.done, existing.skipped, existing.done_at = False, False, None
    await db.commit()
    return await svc.routine_out(db, routine)


@router.put("/routine/minimum")
async def minimum_day(body: MinimumIn, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    """Minimum viable day: keep the shortest open item; the rest comes back,
    with its progress, when it is turned off."""
    routine = await svc.get_or_create_routine(db, user, svc.resolve_day(body.day))
    if body.on:
        cat = await svc.catalog(db)
        items = [
            {"slot": i.slot.value, "done": i.done, "minutes": cat[i.activity_slug].minutes}
            for i in await svc.routine_items(db, routine) if i.activity_slug in cat
        ]
        routine.minimum_day, routine.minimum_slot = True, rec.minimum_slot(items)
    else:
        routine.minimum_day, routine.minimum_slot = False, None
    await db.commit()
    return await svc.routine_out(db, routine)


# ── sessions ───────────────────────────────────────────────────────────────
def _session_out(s: PracticeSession) -> dict:
    return {
        "id": str(s.id),
        "activity_slug": s.activity_slug,
        "day": s.day.isoformat(),
        "started_at": s.started_at.isoformat(),
        "ended_at": s.ended_at.isoformat() if s.ended_at else None,
        "seconds": s.seconds,
        "minutes": round(s.seconds / 60),
        "completed": s.completed,
        "count_it": s.count_it,
        "mood_before": s.mood_before,
        "mood_after": s.mood_after,
    }


@router.post("/sessions", status_code=201)
async def start_session(body: SessionStart, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    await svc.get_published(db, body.activity_slug)
    if svc.is_premium(body.activity_slug) and not await svc.user_is_pro(db, user.id):
        raise HTTPException(402, PRO_PRACTICE)
    s = PracticeSession(user_id=user.id, activity_slug=body.activity_slug, started_at=utcnow(),
                        day=svc.resolve_day(body.day))
    db.add(s)
    await db.commit()
    return _session_out(s)


@router.post("/sessions/{session_id}/complete")
async def complete_session(session_id: uuid.UUID, body: SessionComplete, user: User = Depends(consumer_only),
                           db: AsyncSession = Depends(get_db)):
    """Can be called again (e.g. "Count it for today" after stopping early)."""
    s = await db.get(PracticeSession, session_id)
    if s is None or s.user_id != user.id:
        raise HTTPException(404, "That session was not found")
    s.seconds = max(s.seconds, body.seconds)
    s.completed = s.completed or body.completed
    s.count_it = s.count_it or (body.count_it if body.count_it is not None else body.completed)
    s.ended_at = s.ended_at or utcnow()
    marked = False
    if s.count_it:
        marked = await svc.mark_done_for(db, user.id, s.day, s.activity_slug)
    await db.commit()
    today = await svc.practice_series(db, user.id, s.day, s.day)
    return _session_out(s) | {"routine_item_done": marked, "minutes_today": today[0]["minutes"]}


@router.put("/sessions/{session_id}/mood")
async def session_mood(session_id: uuid.UUID, body: SessionMood, user: User = Depends(consumer_only),
                       db: AsyncSession = Depends(get_db)):
    """Optional mood before and/or after a practice; null fields stay as they are."""
    s = await db.get(PracticeSession, session_id)
    if s is None or s.user_id != user.id:
        raise HTTPException(404, "That session was not found")
    if body.before is not None:
        s.mood_before = body.before
    if body.after is not None:
        s.mood_after = body.after
    await db.commit()
    return _session_out(s)


@router.get("/practice")
async def practice(days: int = Query(default=7, ge=1, le=90), end: date | None = None,
                   user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    """Minutes practised per day, oldest first, ending today (or `end`)."""
    last = end or svc.resolve_day(None)
    series = await svc.practice_series(db, user.id, last - timedelta(days=days - 1), last)
    return {"days": series, "total_minutes": sum(d["minutes"] for d in series),
            "active_days": sum(1 for d in series if d["minutes"] > 0)}


# ── wind-down and sleep ────────────────────────────────────────────────────
async def _wind_down(db: AsyncSession, user: User) -> WindDownPlan:
    p = await db.scalar(select(WindDownPlan).where(WindDownPlan.user_id == user.id))
    if p is None:
        p = WindDownPlan(user_id=user.id, steps=list(DEFAULT_WIND_DOWN_STEPS), checks=[])
        db.add(p)
        await db.flush()
    return p


def _wind_down_out(p: WindDownPlan, day: date) -> dict:
    checks = list(p.checks or []) if p.checks_day == day else []
    checks = (checks + [False] * len(p.steps))[: len(p.steps)]
    return {"start": p.start, "lights_out": p.lights_out, "minutes": p.minutes, "steps": list(p.steps),
            "enabled": p.enabled, "checks": checks, "day": day.isoformat()}


@router.get("/wind-down")
async def get_wind_down(day: date | None = None, user: User = Depends(consumer_only),
                        db: AsyncSession = Depends(get_db)):
    p = await _wind_down(db, user)
    await db.commit()
    return _wind_down_out(p, svc.resolve_day(day))


@router.put("/wind-down")
async def set_wind_down(body: WindDownIn, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    p = await _wind_down(db, user)
    safety = None
    if body.steps is not None:
        tier = max(screen(s).tier for s in body.steps)
        if tier == 1:
            await record_safety_event(db, user_id=user.id, source="wellness", tier=1, trigger="keyword_screen")
            safety = {"tier": 1, "resources": crisis_resources()}
        p.steps = body.steps
        p.checks, p.checks_day = [], None
    for field in ("start", "lights_out", "minutes", "enabled"):
        v = getattr(body, field)
        if v is not None:
            setattr(p, field, v)
    await db.commit()
    out = _wind_down_out(p, svc.resolve_day(None))
    if safety:
        out["safety"] = safety
    return out


@router.put("/wind-down/checks")
async def set_checks(body: ChecksIn, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    p = await _wind_down(db, user)
    day = svc.resolve_day(body.day)
    p.checks, p.checks_day = list(body.checks)[: len(p.steps)], day
    await db.commit()
    return _wind_down_out(p, day)


@router.get("/sleep")
async def list_sleep(days: int = Query(default=14, ge=1, le=90), user: User = Depends(consumer_only),
                     db: AsyncSession = Depends(get_db)):
    since = svc.resolve_day(None) - timedelta(days=days)
    rows = (
        await db.execute(
            select(SleepEntry).where(SleepEntry.user_id == user.id, SleepEntry.night >= since)
            .order_by(SleepEntry.night)
        )
    ).scalars().all()
    return {"items": [{"night": r.night.isoformat(), "rating": r.rating.value, "hours": r.hours} for r in rows]}


@router.put("/sleep/{night}")
async def rate_sleep(night: date, body: SleepIn, user: User = Depends(consumer_only),
                     db: AsyncSession = Depends(get_db)):
    """How last night felt. `night` is the evening the night started."""
    today = svc.resolve_day(None)
    if night > today + timedelta(days=1) or night < today - timedelta(days=60):
        raise HTTPException(422, "You can rate nights from the last two months")
    r = await db.scalar(select(SleepEntry).where(SleepEntry.user_id == user.id, SleepEntry.night == night))
    if r is None:
        r = SleepEntry(user_id=user.id, night=night, rating=body.rating, hours=body.hours)
        db.add(r)
    else:
        r.rating = body.rating
        if body.hours is not None:
            r.hours = body.hours
    await db.commit()
    return {"night": night.isoformat(), "rating": r.rating.value, "hours": r.hours}

