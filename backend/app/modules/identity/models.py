import enum
import uuid

from sqlalchemy import Boolean, Enum, String
from sqlalchemy.dialects.postgresql import JSONB
from sqlalchemy.orm import Mapped, mapped_column

from app.core.db import Base, IdMixin


class Role(str, enum.Enum):
    consumer = "consumer"
    professional = "professional"
    admin = "admin"


class AccountStatus(str, enum.Enum):
    active = "active"
    locked = "locked"
    suspended = "suspended"
    pending_deletion = "pending_deletion"


class User(IdMixin, Base):
    __tablename__ = "users"

    email: Mapped[str] = mapped_column(String(254), unique=True, index=True)
    password_hash: Mapped[str] = mapped_column(String(255))
    role: Mapped[Role] = mapped_column(Enum(Role, name="role"), default=Role.consumer, index=True)
    status: Mapped[AccountStatus] = mapped_column(
        Enum(AccountStatus, name="account_status"), default=AccountStatus.active
    )
    first_name: Mapped[str] = mapped_column(String(80), default="")
    full_name: Mapped[str] = mapped_column(String(160), default="")
    onboarded: Mapped[bool] = mapped_column(Boolean, default=False)

    # Two-step sign-in (required for professionals and admins).
    totp_secret: Mapped[str | None] = mapped_column(String(64))
    mfa_enabled: Mapped[bool] = mapped_column(Boolean, default=False)

    # Onboarding answers and preferences: goals, language, routine times,
    # accessibility, notification choices. Not clinical data.
    profile: Mapped[dict] = mapped_column(JSONB, default=dict)

    @property
    def initials(self) -> str:
        parts = (self.full_name or self.first_name or self.email).split()
        return "".join(p[0] for p in parts[:2]).upper() or "?"

    def __repr__(self) -> str:  # pragma: no cover
        return f"<User {self.email} {self.role.value}>"


__all__ = ["User", "Role", "AccountStatus", "uuid"]
