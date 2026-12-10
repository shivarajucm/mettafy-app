"""The five notifications Maya sees in the app."""

from datetime import timedelta

from sqlalchemy.ext.asyncio import AsyncSession

from app.core.db import utcnow

from .models import Notification

ORDER = 30


async def seed(db: AsyncSession, ctx: dict) -> None:
    maya = ctx.get("maya")
    if maya is None:
        return
    now = utcnow()
    items = [
        ("care", "Thursday’s consultation is confirmed",
         "Dr. Ananya Rao · Video · 6:30 pm. Join opens 10 minutes before.",
         "/appointments/apt-1042", timedelta(hours=2), False),
        ("routine", "Wind-down starts at 10:15 pm", "Body scan for sleep is ready when you are.",
         "/explore/activity/body-scan-sleep", timedelta(hours=3), False),
        ("insight", "Your week in review", "Winding down is taking you less time than a fortnight ago.",
         "/insights", timedelta(days=1), True),
        ("assess", "Pick up your wellbeing check", "6 of 16 answered. Your answers are saved.",
         "/assess/wellbeing/run", timedelta(days=2), True),
        ("system", "Privacy settings updated", "Voice check-ins are now kept for 7 days, then deleted.",
         "/settings/privacy", timedelta(days=5), True),
    ]
    for kind, title, body, route, ago, read in items:
        at = now - ago
        db.add(Notification(user_id=maya.id, kind=kind, title=title, body=body, route=route,
                            created_at=at, updated_at=at, read_at=at + timedelta(hours=1) if read else None))
    await db.flush()
