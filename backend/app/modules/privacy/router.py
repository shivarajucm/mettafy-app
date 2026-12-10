"""/privacy: data export, what we hold, retention, who can see what,
deletion status and cancel, the purge job (admin), preference storage and
the plan placeholder."""

import uuid

from fastapi import APIRouter, BackgroundTasks, Depends, HTTPException, Query
from fastapi.responses import JSONResponse
from pydantic import ValidationError
from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.audit import audit
from app.core.db import get_db, utcnow
from app.core.deps import admin_only, current_user
from app.modules.identity.models import AccountStatus, User

from . import service as svc
from .models import DataExport
from .schemas import FREE_FEATURES, PREFERENCE_KINDS, PREMIUM_FEATURES, RETENTION

router = APIRouter(prefix="/privacy", tags=["privacy"])


# ── Export ──────────────────────────────────────────────────────────────────


async def _own_export(db: AsyncSession, user: User, export_id: uuid.UUID) -> DataExport:
    e = await db.get(DataExport, export_id)
    if e is None or e.user_id != user.id:
        raise HTTPException(404, "We couldn't find that export")
    return e


@router.get("/exports")
async def list_exports(user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    if await svc.expire_exports(db, user.id):
        await db.commit()
    rows = (await db.execute(
        select(DataExport).where(DataExport.user_id == user.id).order_by(DataExport.created_at.desc()).limit(20)
    )).scalars().all()
    items = [svc.export_out(e) for e in rows]
    return {"items": items, "open": next((i for i in items if i["status"] in svc.OPEN), None),
            "kept_days": svc.EXPORT_DAYS}


@router.post("/exports", status_code=202)
async def request_export(background: BackgroundTasks, user: User = Depends(current_user),
                         db: AsyncSession = Depends(get_db)):
    await svc.expire_exports(db, user.id)
    open_ = await db.scalar(select(DataExport).where(DataExport.user_id == user.id,
                                                     DataExport.status.in_(svc.OPEN)))
    if open_ is not None:
        await db.commit()
        raise HTTPException(409, "You already have an export on the way. Cancel it to start a new one.")
    e = DataExport(user_id=user.id, status="preparing")
    db.add(e)
    await db.flush()
    await audit(db, "privacy.export_requested", actor_id=user.id, actor_role=user.role.value,
                target_type="export", target_id=e.id)
    await db.commit()
    background.add_task(svc.run_export, e.id)
    return svc.export_out(e)


@router.get("/exports/{export_id}")
async def get_export(export_id: uuid.UUID, user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    e = await _own_export(db, user, export_id)
    if await svc.expire_exports(db, user.id):
        await db.commit()
        await db.refresh(e)
    return svc.export_out(e)


@router.get("/exports/{export_id}/download")
async def download_export(export_id: uuid.UUID, user: User = Depends(current_user),
                          db: AsyncSession = Depends(get_db)):
    e = await _own_export(db, user, export_id)
    if await svc.expire_exports(db, user.id):
        await db.commit()
        await db.refresh(e)
    if e.status == "expired":
        raise HTTPException(410, "This export has expired. Ask for a new copy.")
    if e.status != "ready" or e.payload is None:
        raise HTTPException(409, "This export is not ready yet")
    e.downloaded_at = utcnow()
    await audit(db, "privacy.export_downloaded", actor_id=user.id, actor_role=user.role.value,
                target_type="export", target_id=e.id)
    await db.commit()
    name = f"mettafy-export-{e.ready_at.date().isoformat()}.json"
    return JSONResponse(e.payload, headers={"Content-Disposition": f'attachment; filename="{name}"'})


@router.post("/exports/{export_id}/cancel")
async def cancel_export(export_id: uuid.UUID, user: User = Depends(current_user),
                        db: AsyncSession = Depends(get_db)):
    e = await _own_export(db, user, export_id)
    if e.status not in svc.OPEN:
        raise HTTPException(409, "This export can no longer be cancelled")
    e.status = "cancelled"
    e.payload = None
    await audit(db, "privacy.export_cancelled", actor_id=user.id, actor_role=user.role.value,
                target_type="export", target_id=e.id)
    await db.commit()
    return svc.export_out(e)


# ── What we hold, retention, who can see what ───────────────────────────────


@router.get("/holdings")
async def holdings(user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    return {"items": await svc.holdings(db, user),
            "note": "Export a copy to see the contents. Nothing here is used to train AI models."}


@router.get("/retention")
async def retention(_: User = Depends(current_user)):
    return {"rules": RETENTION}


@router.get("/grants")
async def grants(user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    items = await svc.active_grants(db, user)
    return {"items": items,
            "note": "A professional sees only what you share for a booked consultation, and loses access "
                    "when you stop sharing."}


# ── Deletion ────────────────────────────────────────────────────────────────


@router.get("/deletion")
async def deletion(user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    return await svc.deletion_status(db, user)


@router.post("/deletion/cancel")
async def cancel_deletion(user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    if user.status != AccountStatus.pending_deletion:
        raise HTTPException(409, "Your account is not set to be deleted")
    user.status = AccountStatus.active
    await audit(db, "account.deletion_cancelled", actor_id=user.id, actor_role=user.role.value,
                target_type="user", target_id=user.id)
    await db.commit()
    return await svc.deletion_status(db, user)


@router.post("/purge")
async def purge(dry_run: bool = Query(False), admin: User = Depends(admin_only),
                db: AsyncSession = Depends(get_db)):
    """Runs the deletion job now (cron later: `python -m app.modules.privacy.purge`)."""
    out = await svc.purge_due(db, dry_run=dry_run)
    await audit(db, "privacy.purge_run", actor_id=admin.id, actor_role=admin.role.value,
                meta={k: v for k, v in out.items() if isinstance(v, int | bool)})
    await db.commit()
    return out


# ── Preferences (stored in users.profile) ───────────────────────────────────


def _prefs(user: User, kind: str) -> dict:
    model = PREFERENCE_KINDS[kind]
    stored = (user.profile or {}).get(kind)
    try:
        return model.model_validate(stored or {}).model_dump()
    except ValidationError:
        return model().model_dump()


@router.get("/preferences")
async def get_preferences(user: User = Depends(current_user)):
    return {kind: _prefs(user, kind) for kind in PREFERENCE_KINDS}


@router.put("/preferences/{kind}")
async def put_preferences(kind: str, body: dict, user: User = Depends(current_user),
                          db: AsyncSession = Depends(get_db)):
    model = PREFERENCE_KINDS.get(kind)
    if model is None:
        raise HTTPException(404, "Unknown kind of preference")
    try:
        value = model.model_validate(body).model_dump()
    except ValidationError:
        raise HTTPException(422, "Some of these settings aren't valid. Check them and try again.") from None
    user.profile = {**(user.profile or {}), kind: value}
    await db.commit()
    return {"kind": kind, "value": value}


# ── Plan (placeholder: no payments yet) ─────────────────────────────────────


@router.get("/plan")
async def plan(user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    """The person's plan, read from billing (Free when billing isn't there)."""
    try:
        from app.modules.billing import service as billing
    except ModuleNotFoundError:  # pragma: no cover
        billing = None
    out = {
        "plan": "free",
        "name": "Free",
        "features": FREE_FEATURES,
        "premium": {"available": False, "features": PREMIUM_FEATURES,
                    "note": "Premium is not available yet. Nothing is charged."},
        "safety_always_free": True,
        "safety_note": "Help now, crisis lines and grounding exercises never need a subscription, "
                       "on any plan, signed in or not.",
    }
    if billing is not None:
        me = await billing.me(db, user)
        plans = billing.plans_json(await billing.get_plans(db))
        await db.commit()
        out |= {
            "plan": me["plan"],
            "name": me["name"],
            "features": billing.FREE_PERKS,
            "premium": {"available": True, "name": billing.PLAN_NAME, "features": billing.PERKS,
                        "plans": [p for p in plans if p["active"]],
                        "note": "Prepaid, no auto-renew. Cancel any time; Pro stays until the period ends."},
            "subscription": me["subscription"],
            "period_end": me["period_end"],
            "payment_mode": me["payment_mode"],
        }
    return out
