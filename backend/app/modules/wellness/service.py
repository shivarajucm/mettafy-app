"""Wellness logic other modules may call: catalogue lookups, the person's
routine, feedback-based suppression and practice minutes."""

import asyncio
import logging
import uuid
from datetime import date, timedelta

from fastapi import HTTPException
from sqlalchemy import Text, cast, delete, func, or_, select
from sqlalchemy.ext.asyncio import AsyncSession

from app.ai import llm
from app.core import media
from app.core.db import SessionLocal, utcnow
from app.modules.identity.models import User

from . import recommender as rec
from .models import (
    Activity,
    Feedback,
    PracticeSession,
    Rating,
    ReviewStatus,
    Routine,
    RoutineItem,
    Slot,
)

log = logging.getLogger("mettafy.wellness")

SLOT_LABELS = {
    "morning": "morning",
    "midday": "midday",
    "afternoon": "afternoon",
    "evening": "evening",
    "before_sleep": "before-sleep",
}


# ── days ───────────────────────────────────────────────────────────────────
def resolve_day(day: date | None) -> date:
    """The person's local day, as the app sends it. Must be within a day of
    the server's date (time zones), so nobody edits other days by accident."""
    today = utcnow().date()
    if day is None:
        return today
    if abs((day - today).days) > 1:
        raise HTTPException(422, "That day is too far from today")
    return day


# ── catalogue ──────────────────────────────────────────────────────────────
def published():
    return select(Activity).where(Activity.review_status == ReviewStatus.published)


def as_dict(a: Activity) -> dict:
    """Plain dict for the recommender (no DB types)."""
    return {
        "slug": a.slug,
        "category": a.category,
        "minutes": a.minutes,
        "level": a.level,
        "intensity": a.intensity,
        "chair_friendly": a.chair_friendly,
        "eyes_open": a.eyes_open,
        "alternatives": list(a.alternatives or []),
        "tags": list(a.tags or []),
        "reason": a.reason,
    }


def _premium() -> frozenset[str]:
    from .catalog import PREMIUM

    return PREMIUM


def is_premium(slug: str) -> bool:
    from .catalog import PREMIUM

    return slug in PREMIUM


async def user_is_pro(db: AsyncSession, user_id) -> bool:
    from app.modules.billing import service as billing

    return await billing.is_pro(db, user_id)


def summary(a: Activity, *, pro: bool = True) -> dict:
    premium = is_premium(a.slug)
    return {
        "pro": premium,
        "locked": premium and not pro,
        "id": a.slug,
        "slug": a.slug,
        "title": a.title,
        "category": a.category,
        "formats": list(a.formats or []),
        "minutes": a.minutes,
        "level": a.level,
        "reason": a.reason or None,
        "description": a.description,
        "steps": list(a.steps or []),
        "alternatives": list(a.alternatives or []),
        "tags": list(a.tags or []),
        "stop_if": a.stop_if,
        "chair_friendly": a.chair_friendly,
        "eyes_open": a.eyes_open,
        "captions": a.captions,
        "art": a.art,
        "cover": media.cover_for(a.slug, a.cover_url),
        "icon": a.icon,
        "instructor": a.instructor,
        "reviewed_by": a.reviewed_by,
        "needs": a.needs or None,
        "breath": {"inhale": a.breath_in, "exhale": a.breath_out} if a.breath_in else None,
    }


def detail(a: Activity, *, pro: bool = True) -> dict:
    out = summary(a, pro=pro) | {
        "stages": list(a.stages or []),
        "transcript": a.transcript,
        "contraindications": list(a.contraindications or []),
        "intensity": a.intensity,
        "evidence_note": a.evidence_note,
        "version": a.version,
        "language": a.language,
        "audience": a.audience,
        "owner": a.owner,
        "reviewed_at": a.reviewed_at.isoformat() if a.reviewed_at else None,
        "review_date": a.review_date.isoformat() if a.review_date else None,
    }
    if out["locked"]:  # what it is and who made it, not the practice itself
        out.update(steps=[], stages=[], transcript=None, breath=None)
    return out


async def catalog(db: AsyncSession) -> dict[str, Activity]:
    rows = (await db.execute(published().order_by(Activity.slug))).scalars().all()
    return {a.slug: a for a in rows}


async def get_published(db: AsyncSession, slug: str) -> Activity:
    a = await db.scalar(published().where(Activity.slug == slug))
    if a is None:
        raise HTTPException(404, "This practice is not available")
    return a


# ── search (ILIKE always; semantic blend when embeddings exist) ────────────
_qvec_cache: dict[str, list[float]] = {}
_embedding_job = {"running": False}


def _embed_text(a: Activity) -> str:
    return f"{a.title}. {a.category}. {a.description} {' '.join(a.tags or [])} {a.reason}"


async def embed_missing() -> None:
    """Background task: give published activities a vector. Quietly does
    nothing if the local model is down; a later request tries again."""
    if _embedding_job["running"]:
        return
    _embedding_job["running"] = True
    try:
        async with SessionLocal() as db:
            rows = (
                await db.execute(published().where(Activity.embedding.is_(None)).limit(64))
            ).scalars().all()
            if not rows:
                return
            vectors = await llm.embed([_embed_text(a) for a in rows])
            for a, v in zip(rows, vectors, strict=False):
                a.embedding = v
            await db.commit()
    except llm.AiUnavailable:
        pass
    except Exception:  # never let a background job surface to the person
        log.warning("activity embedding skipped", exc_info=True)
    finally:
        _embedding_job["running"] = False


async def needs_embeddings(db: AsyncSession) -> bool:
    return bool(await db.scalar(select(published().where(Activity.embedding.is_(None)).exists())))


async def _query_vector(q: str) -> list[float] | None:
    key = q.strip().lower()
    if key in _qvec_cache:
        return _qvec_cache[key]
    try:
        v = (await asyncio.wait_for(llm.embed([key]), timeout=2.0))[0]
    except Exception:  # model down, slow or odd output: plain search only
        return None
    if len(_qvec_cache) > 256:
        _qvec_cache.clear()
    _qvec_cache[key] = v
    return v


SEMANTIC_MAX_DISTANCE = 0.45  # cosine distance; closer than this counts as a match


async def search(
    db: AsyncSession,
    *,
    q: str | None = None,
    category: str | None = None,
    max_minutes: int | None = None,
    min_minutes: int | None = None,
    fmt: str | None = None,
    chair: bool | None = None,
    eyes_open: bool | None = None,
    tag: str | None = None,
) -> list[Activity]:
    stmt = published()
    if category:
        stmt = stmt.where(Activity.category == category)
    if max_minutes is not None:
        stmt = stmt.where(Activity.minutes <= max_minutes)
    if min_minutes is not None:
        stmt = stmt.where(Activity.minutes >= min_minutes)
    if fmt:
        stmt = stmt.where(Activity.formats.contains([fmt]))
    if chair:
        stmt = stmt.where(Activity.chair_friendly.is_(True))
    if eyes_open:
        stmt = stmt.where(Activity.eyes_open.is_(True))
    if tag:
        stmt = stmt.where(Activity.tags.contains([tag]))

    text = (q or "").strip()
    if not text:
        return list((await db.execute(stmt.order_by(Activity.category, Activity.minutes, Activity.slug))).scalars())

    pat = "%" + text.replace("\\", "\\\\").replace("%", "\\%").replace("_", "\\_") + "%"
    title_hit = Activity.title.ilike(pat)
    text_hit = or_(
        title_hit,
        Activity.description.ilike(pat),
        Activity.category.ilike(pat),
        cast(Activity.tags, Text).ilike(pat),
        Activity.reason.ilike(pat),
    )
    has_vectors = await db.scalar(select(published().where(Activity.embedding.is_not(None)).exists()))
    qvec = await _query_vector(text) if has_vectors else None
    if qvec is None:
        stmt = stmt.where(text_hit).order_by(title_hit.desc(), Activity.minutes, Activity.slug)
        return list((await db.execute(stmt)).scalars())

    dist = func.coalesce(Activity.embedding.cosine_distance(qvec), 2.0)
    stmt = (
        stmt.where(or_(text_hit, dist < SEMANTIC_MAX_DISTANCE))
        .order_by(title_hit.desc(), text_hit.desc(), dist, Activity.slug)
    )
    return list((await db.execute(stmt)).scalars())


# ── feedback and history ───────────────────────────────────────────────────
SUPPRESSING = {Rating.uncomfortable, Rating.made_worse}


async def feedback_state(db: AsyncSession, user_id: uuid.UUID) -> dict:
    """suppressed: an uncomfortable / made-worse rating not followed by a
    later "helpful" (the person chose it again and it went well).
    not_helpful: the latest rating was "not helpful"."""
    rows = (
        await db.execute(
            select(Feedback.activity_slug, Feedback.rating)
            .where(Feedback.user_id == user_id)
            .order_by(Feedback.created_at)
        )
    ).all()
    helpful: dict[str, int] = {}
    latest: dict[str, Rating] = {}
    suppressed: set[str] = set()
    for slug, r in rows:
        latest[slug] = r
        if r == Rating.helpful:
            helpful[slug] = helpful.get(slug, 0) + 1
            suppressed.discard(slug)
        elif r in SUPPRESSING:
            suppressed.add(slug)
    return {
        "helpful": helpful,
        "suppressed": suppressed,
        "not_helpful": {s for s, r in latest.items() if r == Rating.not_helpful},
    }


async def _screening_goals(db: AsyncSession, user: User, day: date) -> dict[str, str]:
    """Areas that stood out in the person's recent checks shape the plan,
    only with the `trends` (monitoring & insights) consent."""
    try:
        from app.modules.assessment import guidance
        from app.modules.assessment import service as assess
        from app.modules.consent.models import Purpose
        from app.modules.consent.service import has_consent
    except ImportError:
        return {}
    if not await has_consent(db, user.id, Purpose.trends):
        return {}
    return guidance.plan_goals(await assess.latest_results(db, user.id), day)


async def planner_context(db: AsyncSession, user: User, day: date) -> rec.Context:
    fb = await feedback_state(db, user.id)
    recent = set(
        (
            await db.execute(
                select(PracticeSession.activity_slug).where(
                    PracticeSession.user_id == user.id,
                    PracticeSession.day >= day - timedelta(days=2),
                    PracticeSession.day < day,
                )
            )
        ).scalars()
    )
    yesterday = {
        slot.value: slug
        for slot, slug in (
            await db.execute(
                select(RoutineItem.slot, RoutineItem.activity_slug)
                .join(Routine, Routine.id == RoutineItem.routine_id)
                .where(Routine.user_id == user.id, Routine.day == day - timedelta(days=1))
            )
        ).all()
    }
    return rec.Context.from_profile(
        user.profile,
        screening_goals=await _screening_goals(db, user, day),
        # Free members' routines only use what they can open.
        suppressed=fb["suppressed"] | (set() if await user_is_pro(db, user.id) else set(_premium())),
        not_helpful=fb["not_helpful"],
        helpful=fb["helpful"],
        recent=recent,
        yesterday=yesterday,
    )


# ── routine ────────────────────────────────────────────────────────────────
async def get_or_create_routine(db: AsyncSession, user: User, day: date) -> Routine:
    r = await db.scalar(select(Routine).where(Routine.user_id == user.id, Routine.day == day))
    if r is not None:
        return r
    cat = await catalog(db)
    ctx = await planner_context(db, user, day)
    picks = rec.plan_day([as_dict(a) for a in cat.values()], ctx)
    r = Routine(user_id=user.id, day=day)
    db.add(r)
    await db.flush()
    for p in picks:
        db.add(RoutineItem(routine_id=r.id, user_id=user.id, slot=Slot(p.slot), activity_slug=p.slug,
                           reason=p.reason))
    await db.flush()
    return r


async def routine_items(db: AsyncSession, routine: Routine) -> list[RoutineItem]:
    rows = (await db.execute(select(RoutineItem).where(RoutineItem.routine_id == routine.id))).scalars().all()
    return sorted(rows, key=lambda i: rec.SLOTS.index(i.slot.value))


async def routine_out(db: AsyncSession, routine: Routine) -> dict:
    cat = await catalog(db)
    items = [i for i in await routine_items(db, routine) if i.activity_slug in cat]
    visible = items
    if routine.minimum_day:
        visible = [i for i in items if i.slot.value == routine.minimum_slot] or items[:1]
    out = [
        {
            "id": str(i.id),
            "slot": i.slot.value,
            "done": i.done,
            "skipped": i.skipped,
            "reason": i.reason,
            "chosen_by": i.chosen_by,
            "activity": summary(cat[i.activity_slug]) | {"reason": i.reason or cat[i.activity_slug].reason},
        }
        for i in visible
    ]
    return {
        "id": str(routine.id),
        "day": routine.day.isoformat(),
        "minimum_day": routine.minimum_day,
        "items": out,
        "hidden": len(items) - len(visible),
        "done_count": sum(1 for i in visible if i.done),
        "total": len(visible),
        "minutes_left": sum(cat[i.activity_slug].minutes for i in visible if not i.done and not i.skipped),
        "note": "Skipping never costs you anything. There are no streaks to lose.",
    }


async def own_item(db: AsyncSession, user: User, item_id: uuid.UUID) -> tuple[RoutineItem, Routine]:
    item = await db.get(RoutineItem, item_id)
    if item is None or item.user_id != user.id:
        raise HTTPException(404, "That routine item was not found")
    routine = await db.get(Routine, item.routine_id)
    return item, routine


async def mark_done_for(db: AsyncSession, user_id: uuid.UUID, day: date, slug: str) -> bool:
    item = await db.scalar(
        select(RoutineItem)
        .join(Routine, Routine.id == RoutineItem.routine_id)
        .where(Routine.user_id == user_id, Routine.day == day, RoutineItem.activity_slug == slug)
    )
    if item is None:
        return False
    if not item.done:
        item.done, item.skipped, item.done_at = True, False, utcnow()
    return True


async def replace_suppressed(db: AsyncSession, user: User, slug: str, from_day: date) -> int:
    """After "uncomfortable" / "made worse": swap the practice out of open
    routine items from today on, so it is not suggested again."""
    items = (
        await db.execute(
            select(RoutineItem, Routine)
            .join(Routine, Routine.id == RoutineItem.routine_id)
            .where(Routine.user_id == user.id, Routine.day >= from_day, RoutineItem.activity_slug == slug,
                   RoutineItem.done.is_(False))
        )
    ).all()
    if not items:
        return 0
    cat = await catalog(db)
    by_slug = {s: as_dict(a) for s, a in cat.items()}
    n = 0
    for item, routine in items:
        ctx = await planner_context(db, user, routine.day)
        taken = {i.activity_slug for i in await routine_items(db, routine)}
        current = by_slug.get(slug) or {"slug": slug, "minutes": 999, "alternatives": []}
        alt = rec.best_alternative(by_slug, current, item.slot.value, ctx, exclude=taken)
        if alt is None:
            await db.delete(item)
        else:
            item.activity_slug = alt["slug"]
            item.reason = "A gentler option, in place of one that did not feel right."
            item.chosen_by = "swap"
            item.skipped = False
        n += 1
    return n


# ── practice minutes ───────────────────────────────────────────────────────
async def practice_minutes(db: AsyncSession, user_id: uuid.UUID, start_day: date, end_day: date) -> dict[date, int]:
    """Minutes practised per day (sessions the person counted), inclusive.
    Every day in the range is present (0 when nothing was practised). Other
    modules (Home, Insights) call this."""
    rows = dict(
        (
            await db.execute(
                select(PracticeSession.day, func.sum(PracticeSession.seconds))
                .where(PracticeSession.user_id == user_id, PracticeSession.count_it.is_(True),
                       PracticeSession.day >= start_day, PracticeSession.day <= end_day)
                .group_by(PracticeSession.day)
            )
        ).all()
    )
    out: dict[date, int] = {}
    d = start_day
    while d <= end_day:
        out[d] = round((rows.get(d) or 0) / 60)
        d += timedelta(days=1)
    return out


async def practice_series(db: AsyncSession, user_id: uuid.UUID, start: date, end: date) -> list[dict]:
    """The same, as [{"day": "YYYY-MM-DD", "minutes": n}] oldest first."""
    by_day = await practice_minutes(db, user_id, start, end)
    return [{"day": d.isoformat(), "minutes": m} for d, m in by_day.items()]


async def delete_item(db: AsyncSession, item: RoutineItem) -> None:
    await db.execute(delete(RoutineItem).where(RoutineItem.id == item.id))
