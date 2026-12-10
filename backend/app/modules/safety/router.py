"""/safety: crisis resources (public, no sign-in, never paywalled) and the
person's own "I contacted help" handoff log."""

import uuid

from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.ext.asyncio import AsyncSession

from app.ai.safety import crisis_resources
from app.core.db import get_db, utcnow
from app.core.deps import current_user
from app.modules.identity.models import User

from .models import SafetyEvent

router = APIRouter(prefix="/safety", tags=["safety"])


@router.get("/resources")
async def resources(country: str = "IN"):
    return {"country": country, "resources": crisis_resources(),
            "note": "Mettafy is not an emergency service and does not monitor conversations."}


@router.post("/events/{event_id}/handoff", status_code=204)
async def handoff(event_id: uuid.UUID, body: dict, user: User = Depends(current_user),
                  db: AsyncSession = Depends(get_db)):
    ev = await db.get(SafetyEvent, event_id)
    if ev is None or ev.user_id != user.id:
        raise HTTPException(404, "Not found")
    ev.handoff = [*ev.handoff, {"to": str(body.get("to", "unknown"))[:40], "at": utcnow().isoformat()}]
    await db.commit()
