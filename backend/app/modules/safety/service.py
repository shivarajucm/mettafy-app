import uuid

from sqlalchemy.ext.asyncio import AsyncSession

from app.ai.safety import crisis_resources
from app.core.audit import audit

from .models import SafetyEvent


async def record_safety_event(
    db: AsyncSession, *, user_id: uuid.UUID, source: str, tier: int, trigger: str
) -> SafetyEvent:
    """Called by any module whose input tripped the safety screen. The
    caller commits. Shows the crisis resources first for tier 1."""
    shown = ["crisis_resources", "find_professional"] if tier == 1 else ["check_in_prompt", "find_professional"]
    ev = SafetyEvent(user_id=user_id, source=source, tier=tier, trigger=trigger, guidance_shown=shown)
    db.add(ev)
    await db.flush()
    await audit(db, "safety.event", actor_id=user_id, target_type="safety_event", target_id=ev.id,
                meta={"source": source, "tier": tier})
    return ev


__all__ = ["record_safety_event", "crisis_resources"]
