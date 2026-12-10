"""Demo accounts for local testing (SEED_DEMO=true). Passwords and the
two-step key come from .env, never from code shipped to production."""

from sqlalchemy.ext.asyncio import AsyncSession

from app.core.config import settings
from app.core.security import hash_password

from .models import Role, User

ORDER = 0


async def seed(db: AsyncSession, ctx: dict) -> None:
    pw = hash_password(settings.seed_password)
    people = [
        ("maya@mettafy.test", Role.consumer, "Maya", "Maya Kapoor", True),
        ("new@mettafy.test", Role.consumer, "Sam", "Sam", False),
        ("ananya@mettafy.test", Role.professional, "Ananya", "Dr. Ananya Rao", True),
        ("admin@mettafy.test", Role.admin, "Sana", "Sana Iqbal", True),
    ]
    for email, role, first, full, onboarded in people:
        mfa = role in (Role.professional, Role.admin)
        u = User(
            email=email,
            password_hash=pw,
            role=role,
            first_name=first,
            full_name=full,
            onboarded=onboarded,
            totp_secret=settings.seed_totp_secret if mfa else None,
            mfa_enabled=mfa,
            profile=({"goals": ["sleep", "calm"], "language": "en"} if role == Role.consumer and onboarded
                     else {"demo": True}),  # demo: never purged as an unfinished sign-up
        )
        db.add(u)
        ctx[email.split("@")[0]] = u  # ctx["maya"], ctx["ananya"], …
    await db.flush()
