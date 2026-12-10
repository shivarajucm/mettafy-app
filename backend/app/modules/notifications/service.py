"""Other modules create notifications with `notify(...)`; the caller commits."""

import uuid

from sqlalchemy.ext.asyncio import AsyncSession

from .models import KINDS, Notification


async def notify(db: AsyncSession, user_id: uuid.UUID, *, kind: str, title: str, body: str = "",
                 route: str | None = None) -> Notification:
    n = Notification(user_id=user_id, kind=kind if kind in KINDS else "system", title=title[:160],
                     body=body[:400], route=route)
    db.add(n)
    await db.flush()
    return n


__all__ = ["notify", "Notification"]
