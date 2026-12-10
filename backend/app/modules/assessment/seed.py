"""Demo data for Maya: a wellbeing check in progress (6 of 16) and the five
past results the app shows. Scored by the same deterministic code."""

from datetime import datetime, timedelta, timezone

from sqlalchemy.ext.asyncio import AsyncSession

from app.core.db import utcnow

from . import registry
from .models import AssessmentSession
from .scoring import score
from .service import build_result, create_share

ORDER = 30

IST = timezone(timedelta(hours=5, minutes=30))


def _at(y, m, d, hh, mm) -> datetime:
    return datetime(y, m, d, hh, mm, tzinfo=IST)


def _seq(*values) -> dict[int, int]:
    return dict(enumerate(values))


PAST = [
    # instrument, completed, answers by item index
    ("phq9", _at(2026, 12, 6, 9, 10), _seq(0, 1, 1, 1, 0, 0, 0, 0, 0)),  # typical
    ("wellbeing", _at(2026, 11, 22, 20, 5),  # sleep stands out
     _seq(3, 1, 3, 3,  1, 3, 3, 2,  1, 3, 1, 3,  3, 1, 4, 1)),
    ("pss10", _at(2026, 11, 22, 20, 20), _seq(*[2] * 10)),  # somewhat elevated
    ("phq9", _at(2026, 11, 8, 18, 45), _seq(1, 1, 2, 2, 0, 0, 1, 0, 0)),  # somewhat elevated
    ("isi", _at(2026, 10, 25, 22, 30), _seq(3, 3, 2, 3, 1, 2, 2)),  # elevated
]

IN_PROGRESS = ("wellbeing", _seq(3, 1, 3, 2, 1, 3), 6)


async def seed(db: AsyncSession, ctx: dict) -> None:
    maya = ctx.get("maya")
    if maya is None:
        return
    results = []
    for iid, at, answers in PAST:
        ins = registry.get(iid)
        r = build_result(maya.id, ins, answers, set(), score(ins, answers), completed_at=at)
        db.add(r)
        results.append(r)
    await db.flush()

    # Maya shared her two November screenings with Dr. Ananya ahead of the
    # upcoming consultation (care seeds the matching sharing grant).
    ananya = ctx.get("ananya")
    if ananya is not None:
        for r in results[1:3]:
            await create_share(db, r, ananya.id, source="result")

    iid, answers, position = IN_PROGRESS
    ins = registry.get(iid)
    # Saved two days ago, so it stays inside the 7-day window after a reset.
    saved = utcnow() - timedelta(days=2)
    db.add(AssessmentSession(
        user_id=maya.id, instrument_id=iid, instrument_version=ins.version, status="in_progress",
        answers={str(k): v for k, v in answers.items()}, skipped=[], position=position,
        consents={"screening_ack": True, "processing": True, "share": False, "share_with": None,
                  "at": saved.isoformat()},
        last_activity_at=saved,
    ))
    await db.flush()
