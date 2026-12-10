"""/consents: per-purpose, recorded, revocable."""

from fastapi import APIRouter, Depends, HTTPException
from pydantic import BaseModel
from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.audit import audit
from app.core.db import get_db
from app.core.deps import current_user
from app.modules.identity.models import User

from .models import ConsentRecord, Purpose
from .service import current_consents

router = APIRouter(prefix="/consents", tags=["consent"])


class ConsentIn(BaseModel):
    granted: bool
    source: str = "settings"


@router.get("")
async def list_consents(user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    state = await current_consents(db, user.id)
    history = (
        await db.execute(
            select(ConsentRecord).where(ConsentRecord.user_id == user.id).order_by(ConsentRecord.created_at.desc())
        )
    ).scalars().all()
    return {
        "current": {p.value: v for p, v in state.items()},
        "history": [
            {"purpose": h.purpose.value, "granted": h.granted, "version": h.version, "source": h.source,
             "at": h.created_at.isoformat()}
            for h in history
        ],
    }


@router.put("/{purpose}")
async def set_consent(purpose: Purpose, body: ConsentIn, user: User = Depends(current_user),
                      db: AsyncSession = Depends(get_db)):
    if purpose == Purpose.account and not body.granted:
        raise HTTPException(400, "Account consent can only be withdrawn by deleting the account")
    db.add(ConsentRecord(user_id=user.id, purpose=purpose, granted=body.granted, source=body.source[:40]))
    await audit(db, "consent.granted" if body.granted else "consent.withdrawn", actor_id=user.id,
                actor_role=user.role.value, target_type="consent", target_id=purpose.value)
    await db.commit()
    return {"purpose": purpose.value, "granted": body.granted}
