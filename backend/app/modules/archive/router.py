"""Staff tools for cold storage: find, restore, erase. Members restore their
own account by signing in (identity: /auth/login, /auth/restore)."""

import uuid

from fastapi import APIRouter, Depends, HTTPException, Query
from pydantic import BaseModel, Field
from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.db import get_db
from app.core.deps import admin_only
from app.modules.identity.models import User

from . import service
from .models import ColdArchive

router = APIRouter(prefix="/admin/archives", tags=["archive"])


def _out(a: ColdArchive) -> dict:
    return {"id": str(a.id), "user_id": str(a.user_id), "email": a.email, "role": a.role,
            "reason": a.reason, "requested_at": a.requested_at, "archived_at": a.archived_at,
            "rows": a.row_count, "size_bytes": len(a.payload)}


@router.get("")
async def list_archives(email: str | None = Query(None, max_length=320), limit: int = Query(50, le=200),
                        _: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    q = select(ColdArchive).order_by(ColdArchive.archived_at.desc()).limit(limit)
    if email:
        q = q.where(ColdArchive.email == email.strip().lower())
    return {"items": [_out(a) for a in (await db.execute(q)).scalars()]}


async def _get(db: AsyncSession, archive_id: uuid.UUID) -> ColdArchive:
    a = await db.get(ColdArchive, archive_id)
    if a is None:
        raise HTTPException(404, "No archive with that ID")
    return a


@router.post("/{archive_id}/restore")
async def restore(archive_id: uuid.UUID, admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    a = await _get(db, archive_id)
    try:
        user, summary = await service.restore(db, a, actor_id=admin.id, actor_role="admin")
    except ValueError:
        raise HTTPException(409, "Another account uses this email now") from None
    await db.commit()
    return {"user_id": str(user.id), **summary}


class EraseIn(BaseModel):
    reason: str = Field(min_length=10, max_length=500)


@router.post("/{archive_id}/erase", status_code=204)
async def erase(archive_id: uuid.UUID, body: EraseIn, admin: User = Depends(admin_only),
                db: AsyncSession = Depends(get_db)):
    """Permanent: for a person exercising their right to erasure."""
    a = await _get(db, archive_id)
    await service.erase(db, a, actor_id=admin.id, reason=body.reason)
    await db.commit()
