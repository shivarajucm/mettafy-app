"""/notifications: the person's in-app notifications, newest first."""

import uuid
from datetime import datetime

from fastapi import APIRouter, Depends, HTTPException, Query
from pydantic import BaseModel
from sqlalchemy import func, select, update
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.db import get_db, utcnow
from app.core.deps import current_user
from app.modules.identity.models import User

from .models import Notification

router = APIRouter(prefix="/notifications", tags=["notifications"])


class NotificationOut(BaseModel):
    id: uuid.UUID
    kind: str
    title: str
    body: str
    route: str | None
    created_at: datetime
    read_at: datetime | None
    unread: bool

    @classmethod
    def of(cls, n: Notification) -> "NotificationOut":
        return cls(id=n.id, kind=n.kind, title=n.title, body=n.body, route=n.route,
                   created_at=n.created_at, read_at=n.read_at, unread=n.read_at is None)


class NotificationList(BaseModel):
    items: list[NotificationOut]
    unread: int


async def _unread_count(db: AsyncSession, user_id: uuid.UUID) -> int:
    return int(await db.scalar(
        select(func.count()).select_from(Notification)
        .where(Notification.user_id == user_id, Notification.read_at.is_(None))
    ) or 0)


@router.get("", response_model=NotificationList)
async def list_notifications(unread_only: bool = False, limit: int = Query(50, ge=1, le=200),
                             user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    q = select(Notification).where(Notification.user_id == user.id)
    if unread_only:
        q = q.where(Notification.read_at.is_(None))
    rows = (await db.execute(q.order_by(Notification.created_at.desc()).limit(limit))).scalars().all()
    return NotificationList(items=[NotificationOut.of(n) for n in rows], unread=await _unread_count(db, user.id))


@router.post("/{notification_id}/read", response_model=NotificationOut)
async def mark_read(notification_id: uuid.UUID, user: User = Depends(current_user),
                    db: AsyncSession = Depends(get_db)):
    n = await db.get(Notification, notification_id)
    if n is None or n.user_id != user.id:
        raise HTTPException(404, "We couldn't find that notification")
    if n.read_at is None:
        n.read_at = utcnow()
        await db.commit()
    return NotificationOut.of(n)


@router.post("/read-all")
async def mark_all_read(user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    res = await db.execute(
        update(Notification)
        .where(Notification.user_id == user.id, Notification.read_at.is_(None))
        .values(read_at=utcnow())
    )
    await db.commit()
    return {"marked": res.rowcount or 0, "unread": 0}
