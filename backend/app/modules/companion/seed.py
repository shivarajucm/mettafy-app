"""Demo companion history for Maya (the summaries the history screen showed
as fixtures). Knowledge snippets are not demo data: they are inserted on
first use by service.ensure_knowledge."""

from datetime import timedelta

from sqlalchemy.ext.asyncio import AsyncSession

from app.core.db import utcnow

from . import content
from .models import Conversation, Message

ORDER = 60

_DEMO = [
    (0, "Switching off after work", "body-scan-sleep",
     ["Work ran late again and I can't switch off.", "Racing thoughts mostly. I keep replaying a meeting."],
     ["You talked about replaying a work meeting and finding it hard to switch off at night.",
      "Slowing your breathing and saying the worry out loud seemed to help.",
      "A body scan before bed may help the evening settle."]),
    (7, "Sunday evening dread", "worry-parking",
     ["Sunday evenings feel heavy, thinking about the week ahead."],
     ["You talked about a heavy feeling on Sunday evenings about the week ahead.",
      "Writing down three small tasks for Monday morning seemed to help.",
      "Parking worries for a set time may make evenings lighter."]),
    (9, "Mood check-in", "easy-walk",
     ["Mood check-in: Tired, a little hopeful."],
     ["You talked about feeling tired after a short night, with some hope about the weekend.",
      "Naming the feeling and a short walk at lunch seemed to help.",
      "An easy walk in daylight could be a small next step."]),
]


async def seed(db: AsyncSession, ctx: dict) -> None:
    maya = ctx.get("maya")
    if maya is None:
        return
    now = utcnow()
    for days, title, slug, said, bullets in _DEMO:
        at = now - timedelta(days=days, hours=2)
        c = Conversation(user_id=maya.id, title=title, created_at=at, updated_at=at, ended_at=at,
                         summary={"bullets": bullets, "ai_generated": True, "label": content.summary_label("en"),
                                  "suggestion": content.suggestion_out(slug, "en"), "created_at": at.isoformat()},
                         saved_to_insights=True)
        db.add(c)
        await db.flush()
        for i, text in enumerate(said):
            db.add(Message(conversation_id=c.id, user_id=maya.id, role="user", text=text,
                           created_at=at + timedelta(minutes=i * 2), updated_at=at))
        db.add(Message(conversation_id=c.id, user_id=maya.id, role="assistant", ai_generated=True,
                       suggestion=slug, created_at=at + timedelta(minutes=5), updated_at=at,
                       text="That sounds like a lot to carry. Would a short practice help before bed tonight?"))
