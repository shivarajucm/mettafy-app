"""Demo data for the admin workspace: feature flags, verification records for
the seeded professionals, one professional awaiting verification, two
activities in the review workflow and two safety events to review.

Idempotent, so it can also be run once against an existing database:

    docker compose exec api python -m app.modules.admin.seed
"""

import asyncio
from datetime import timedelta

from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.config import settings
from app.core.db import utcnow
from app.core.security import hash_password
from app.modules.identity.models import Role, User

from . import service as svc
from .models import AdminSetting, ProfessionalVerification

ORDER = 90

PENDING_PRO = {
    "email": "kiran@mettafy.test", "first": "Kiran", "name": "Dr. Kiran Menon", "slug": "kiran-menon",
    "kind": "clinical_psychologist", "credentials": "M.Phil Clinical Psychology",
    "registration": "RCI Reg. [REGISTRATION NUMBER]", "city": "Kochi", "languages": ["English", "Malayalam"],
    "docs": [
        {"name": "RCI registration", "issuer": "Rehabilitation Council of India", "reference": "[REFERENCE]",
         "status": "submitted", "checked_on": None, "expires_on": "2029-03-31"},
        {"name": "M.Phil degree", "issuer": "[UNIVERSITY]", "reference": "[REFERENCE]", "status": "submitted",
         "checked_on": None, "expires_on": None},
    ],
}

REVIEW_ITEMS = [
    {"slug": "gentle-neck-release", "title": "Gentle neck release", "category": "yoga", "formats": ["video", "text"],
     "minutes": 6, "description": "Slow, seated neck and shoulder movements to ease tension from screens.",
     "reason": "Short and chair-based, for a break between tasks.",
     "steps": ["Sit tall with both feet on the floor.", "Let your right ear drop toward your shoulder.",
               "Breathe out slowly and come back to centre.", "Repeat on the other side."],
     "contraindications": ["Recent neck injury or surgery"], "chair_friendly": True, "eyes_open": True,
     "status": "in_review", "evidence_note": "Adapted from standard desk-stretch guidance; physio reviewed."},
    {"slug": "noticing-walk", "title": "Noticing walk", "category": "mindfulness", "formats": ["audio"],
     "minutes": 10, "description": "An easy walk, noticing five things you see, hear and feel.",
     "reason": "Gets you moving without effort targets.",
     "steps": ["Walk at an easy pace.", "Name five things you can see.", "Name three things you can hear."],
     "contraindications": [], "chair_friendly": False, "eyes_open": True, "status": "draft",
     "evidence_note": ""},
]


async def seed(db: AsyncSession, ctx: dict) -> None:
    # Feature flags
    for key in svc.FLAGS:
        if await db.scalar(select(AdminSetting).where(AdminSetting.key == f"flag.{key}")) is None:
            db.add(AdminSetting(key=f"flag.{key}", value={"enabled": True}))

    admin = ctx.get("admin") or await db.scalar(select(User).where(User.role == Role.admin))

    Profile = svc._model("care", "ProfessionalProfile")
    if Profile is not None:
        # A professional who has applied and is waiting for verification.
        u = await db.scalar(select(User).where(User.email == PENDING_PRO["email"]))
        if u is None:
            u = User(email=PENDING_PRO["email"], password_hash=hash_password(settings.seed_password),
                     role=Role.professional, first_name=PENDING_PRO["first"], full_name=PENDING_PRO["name"],
                     onboarded=True, totp_secret=settings.seed_totp_secret, mfa_enabled=True, profile={})
            db.add(u)
            await db.flush()
        if await db.scalar(select(Profile).where(Profile.user_id == u.id)) is None:
            db.add(Profile(user_id=u.id, slug=PENDING_PRO["slug"], kind=PENDING_PRO["kind"],
                           credentials=PENDING_PRO["credentials"], registration=PENDING_PRO["registration"],
                           verified=False, languages=PENDING_PRO["languages"], modes=["video", "audio"],
                           fees={"video": 1400, "audio": 1000}, fee_inr=1400, city=PENDING_PRO["city"],
                           experience_years=6, focus=["anxiety", "stress"],
                           credential_docs=PENDING_PRO["docs"]))
        await db.flush()

        # Decision records for everyone already verified.
        for p in (await db.execute(select(Profile))).scalars().all():
            if await db.scalar(select(ProfessionalVerification).where(
                    ProfessionalVerification.user_id == p.user_id)) is None:
                db.add(ProfessionalVerification(
                    user_id=p.user_id, status="verified" if p.verified else "pending",
                    decided_by=admin.id if (admin and p.verified) else None,
                    decided_at=utcnow() - timedelta(days=30) if p.verified else None))

    Act = svc._model("wellness", "Activity")
    if Act is not None:
        for spec in REVIEW_ITEMS:
            if await db.scalar(select(Act).where(Act.slug == spec["slug"])) is not None:
                continue
            spec = dict(spec)
            status = spec.pop("status")
            db.add(Act(**spec, review_status=status, version=1, owner="Mettafy content team",
                       instructor="Mettafy practice team"))

    Ev = svc._model("safety", "SafetyEvent")
    record = svc._model("safety", "record_safety_event", part="service")
    maya = ctx.get("maya") or await db.scalar(select(User).where(User.email == "maya@mettafy.test"))
    if Ev is not None and record is not None and maya is not None:
        if not (await db.execute(select(Ev.id).where(Ev.user_id == maya.id).limit(1))).first():
            ev = await record(db, user_id=maya.id, source="companion", tier=2, trigger="keyword_screen")
            ev.created_at = utcnow() - timedelta(hours=21)
            ev2 = await record(db, user_id=maya.id, source="assessment", tier=1, trigger="phq9_item9")
            ev2.handoff = [{"to": "crisis_line", "at": (utcnow() - timedelta(hours=3)).isoformat()}]
            ev2.created_at = utcnow() - timedelta(hours=3, minutes=5)
    await db.flush()


async def _main() -> None:
    from app.core.db import SessionLocal

    async with SessionLocal() as db:
        await seed(db, {})
        await db.commit()
    print("admin demo data ready")


if __name__ == "__main__":
    asyncio.run(_main())
