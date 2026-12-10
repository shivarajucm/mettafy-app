from datetime import datetime
import uuid

import email_validator
from pydantic import BaseModel, EmailStr, Field, field_validator

from app.core.config import settings
from app.core.i18n import LANGUAGES, normalise

from .models import Role, User

# Demo accounts use the reserved .test domain; allow it only in development.
if settings.is_dev and "test" in email_validator.SPECIAL_USE_DOMAIN_NAMES:
    email_validator.SPECIAL_USE_DOMAIN_NAMES.remove("test")


class RegisterIn(BaseModel):
    email: EmailStr
    password: str = Field(min_length=12, max_length=128)
    first_name: str = Field(min_length=1, max_length=80)
    # Blueprint §4.1: adults only. The client asks; the server enforces.
    confirm_adult: bool


class LoginIn(BaseModel):
    email: str = Field(max_length=254)
    password: str
    # Which door the person used. A professional can't sign in on the
    # member door and vice versa, so roles stay separated.
    role: Role = Role.consumer


class MfaIn(BaseModel):
    ticket: str
    code: str = Field(min_length=6, max_length=10)


class RefreshIn(BaseModel):
    refresh_token: str


class UserOut(BaseModel):
    id: uuid.UUID
    email: str
    role: Role
    first_name: str
    full_name: str
    initials: str
    onboarded: bool
    mfa_enabled: bool
    profile: dict
    status: str = "active"
    created_at: datetime | None = None

    @classmethod
    def of(cls, u: User) -> "UserOut":
        return cls(
            id=u.id,
            email=u.email,
            role=u.role,
            first_name=u.first_name,
            full_name=u.full_name,
            initials=u.initials,
            onboarded=u.onboarded,
            mfa_enabled=u.mfa_enabled,
            profile=u.profile or {},
            status=u.status.value if u.status else "active",
            created_at=u.created_at,
        )


class AuthOut(BaseModel):
    """Either tokens, or `mfa_required` with a ticket for the code step."""

    access_token: str | None = None
    refresh_token: str | None = None
    mfa_required: bool = False
    mfa_ticket: str | None = None
    user: UserOut | None = None
    # The account was deleted and is in cold storage: offer to restore it
    # with this ticket (POST /auth/restore).
    restore_available: bool = False
    restore_ticket: str | None = None
    archived_at: datetime | None = None


class RestoreIn(BaseModel):
    ticket: str


def _check_language(profile: dict | None) -> dict | None:
    """`profile["language"]` must be a language the app offers."""
    if profile and "language" in profile:
        code = normalise(profile["language"])
        if code is None:
            raise ValueError(f"language must be one of: {', '.join(LANGUAGES)}")
        profile = {**profile, "language": code}
    return profile


class ProfilePatch(BaseModel):
    first_name: str | None = Field(default=None, max_length=80)
    full_name: str | None = Field(default=None, max_length=160)
    profile: dict | None = None  # merged into the stored profile

    _language = field_validator("profile")(_check_language)


class OnboardingIn(BaseModel):
    first_name: str | None = None
    profile: dict = {}

    _language = field_validator("profile")(_check_language)


class PasswordChangeIn(BaseModel):
    current: str
    new: str = Field(min_length=12, max_length=128)


class MfaSetupOut(BaseModel):
    secret: str
    otpauth_uri: str


class DeleteAccountIn(BaseModel):
    """`under_age` removes the account at once (we may not keep a minor's
    details). Anything else starts the 30-day deletion window, during which
    the person can cancel by signing in."""

    reason: str = Field(default="requested", max_length=40)
