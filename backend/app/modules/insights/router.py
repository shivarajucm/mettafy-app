"""/insights: trends against the person's own baseline, insight cards with
explainability, and the shareable report. Computed trends need the `trends`
consent; sharing also needs `clinical_sharing`."""

import uuid
from datetime import date
from typing import Literal

from fastapi import APIRouter, Depends, HTTPException, Query
from fastapi.responses import JSONResponse
from pydantic import BaseModel, Field
from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.audit import audit
from app.core.db import get_db, utcnow
from app.core.deps import consumer_only
from app.modules.checkins.service import today_for
from app.modules.consent.models import Purpose
from app.modules.consent.service import has_consent
from app.modules.identity.models import User

from . import service as svc
from .models import ReportShare

try:  # Pro unlocks the 3-month range; without billing, everything is open
    from app.modules.billing import service as billing
except ModuleNotFoundError:  # pragma: no cover
    billing = None

router = APIRouter(prefix="/insights", tags=["insights"])


async def _upgrade_needed(db: AsyncSession, user: User, rng: str) -> JSONResponse | None:
    if billing is None or await billing.can_use_range(db, user.id, rng):
        return None
    return JSONResponse(status_code=402, content={"detail": billing.UPGRADE_INSIGHTS, "upgrade": True})

Range = Literal["week", "month", "quarter"]


@router.get("/overview")
async def overview(range: Range = "week", day: date | None = None, warm: bool = False,
                   user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    """`day` is the person's local date. `warm=true` lets the local model
    re-word card headlines (needs `ai_processing`; falls back to the rule text)."""
    await svc.require_trends(db, user)
    if gate := await _upgrade_needed(db, user, range):
        return gate
    return await svc.overview(db, user, range, today_for(day), warm=warm)


@router.get("/metrics/{metric}")
async def metric(metric: str, range: Range = "month", compare: str | None = None, day: date | None = None,
                 user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    """`compare` = another line metric, or `none`. Default: the metric's usual pair."""
    await svc.require_trends(db, user)
    if gate := await _upgrade_needed(db, user, range):
        return gate
    return await svc.metric_detail(db, user, metric, range, today_for(day), compare)


@router.get("/cards")
async def cards(day: date | None = None, warm: bool = False, user: User = Depends(consumer_only),
                db: AsyncSession = Depends(get_db)):
    await svc.require_trends(db, user)
    today = today_for(day)
    data, _ = await svc.load(db, user.id, today)
    items, prompt = await svc.cards_for(db, user, data, today, svc.baselines(data, today), warm=warm)
    return {"cards": items, "review_prompt": prompt}


@router.post("/cards/{card_id}/dismiss", status_code=204)
async def dismiss_card(card_id: str, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    """"Not now". Kept for this card id only; a pattern that is still there
    can come back the following week."""
    await svc.dismiss(db, user.id, card_id)
    await db.commit()


# ── report ──────────────────────────────────────────────────────────────────
@router.get("/report")
async def report(period: Range = "week", day: date | None = None, user: User = Depends(consumer_only),
                 db: AsyncSession = Depends(get_db)):
    await svc.require_trends(db, user)
    if gate := await _upgrade_needed(db, user, period):
        return gate
    return await svc.report(db, user, period, today_for(day))


@router.get("/report/export")
async def export(period: Range = "week", sections: list[str] = Query(default=svc.DEFAULT_SECTIONS),
                 day: date | None = None, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    """The report as JSON, for the person to keep (PDF comes later). Notes
    and screening results are left out unless named in `sections`."""
    await svc.require_trends(db, user)
    if gate := await _upgrade_needed(db, user, period):
        return gate
    return await svc.snapshot(db, user, period, sections, today_for(day))


class ShareIn(BaseModel):
    period: Range = "week"
    sections: list[str] = Field(default_factory=lambda: list(svc.DEFAULT_SECTIONS))
    professional_id: uuid.UUID | None = None
    day: date | None = None


async def _pro_name(db: AsyncSession, pid: uuid.UUID | None) -> str | None:
    if pid is None:
        return None
    u = await db.get(User, pid)
    return (u.full_name or u.first_name) if u else None


@router.post("/report/shares", status_code=201)
async def share(body: ShareIn, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    await svc.require_trends(db, user)
    if gate := await _upgrade_needed(db, user, body.period):
        return gate
    if not await has_consent(db, user.id, Purpose.clinical_sharing):
        raise HTTPException(403, svc.SHARING_403)
    if body.professional_id is not None:
        from app.modules.assessment import service as assess

        if await assess.valid_professional(db, body.professional_id) is None:
            raise HTTPException(404, "That professional was not found")
    snap = await svc.snapshot(db, user, body.period, body.sections, today_for(body.day))
    s = ReportShare(user_id=user.id, professional_id=body.professional_id, period=body.period,
                    sections=list(snap["sections"].keys()), snapshot=snap, active=True)
    db.add(s)
    await db.flush()
    await audit(db, "insights.report_shared", actor_id=user.id, actor_role=user.role.value,
                target_type="insight_report_share", target_id=s.id,
                meta={"period": body.period, "sections": s.sections,
                      "professional_id": str(body.professional_id) if body.professional_id else None})
    await db.commit()
    return svc.share_out(s, await _pro_name(db, s.professional_id))


@router.get("/report/shares")
async def list_shares(user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    rows = (await db.execute(select(ReportShare).where(ReportShare.user_id == user.id)
                             .order_by(ReportShare.created_at.desc()))).scalars().all()
    return {"items": [svc.share_out(s, await _pro_name(db, s.professional_id)) for s in rows]}


@router.get("/report/shares/{share_id}")
async def get_share(share_id: uuid.UUID, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    """The person's own copy of exactly what was shared."""
    s = await db.get(ReportShare, share_id)
    if s is None or s.user_id != user.id:
        raise HTTPException(404, "That shared report was not found")
    return svc.share_out(s, await _pro_name(db, s.professional_id)) | {"snapshot": s.snapshot}


@router.delete("/report/shares/{share_id}")
async def withdraw(share_id: uuid.UUID, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    s = await db.get(ReportShare, share_id)
    if s is None or s.user_id != user.id:
        raise HTTPException(404, "That shared report was not found")
    if s.active:
        s.active, s.revoked_at = False, utcnow()
        await audit(db, "insights.report_share_withdrawn", actor_id=user.id, actor_role=user.role.value,
                    target_type="insight_report_share", target_id=s.id)
        await db.commit()
    return svc.share_out(s, await _pro_name(db, s.professional_id))
