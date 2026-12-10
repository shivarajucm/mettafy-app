"""Demo consents for maya, as if chosen during onboarding: AI companion,
trends and reminders on; audio/video and research left off so those
prompts can still be seen."""

from .models import ConsentRecord, Purpose

ORDER = 5


async def seed(db, ctx) -> None:
    maya = ctx.get("maya")
    if maya is None:
        return
    for p in (Purpose.ai_processing, Purpose.trends, Purpose.reminders):
        db.add(ConsentRecord(user_id=maya.id, purpose=p, granted=True, source="onboarding"))
