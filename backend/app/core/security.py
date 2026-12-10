"""Passwords (Argon2), JWT access/refresh tokens and TOTP for two-step sign-in."""

import uuid
from datetime import timedelta

import jwt
import pyotp
from argon2 import PasswordHasher
from argon2.exceptions import VerifyMismatchError

from .config import settings
from .db import utcnow

_ph = PasswordHasher()
ALGORITHM = "HS256"


def hash_password(password: str) -> str:
    return _ph.hash(password)


def verify_password(hashed: str, password: str) -> bool:
    try:
        return _ph.verify(hashed, password)
    except VerifyMismatchError:
        return False
    except Exception:
        return False


def _token(sub: uuid.UUID, kind: str, ttl: timedelta, extra: dict | None = None) -> str:
    now = utcnow()
    payload = {"sub": str(sub), "typ": kind, "iat": now, "exp": now + ttl}
    if extra:
        payload.update(extra)
    return jwt.encode(payload, settings.jwt_secret, algorithm=ALGORITHM)


def access_token(user_id: uuid.UUID, role: str) -> str:
    return _token(user_id, "access", timedelta(minutes=settings.access_token_minutes), {"role": role})


def refresh_token(user_id: uuid.UUID) -> str:
    return _token(user_id, "refresh", timedelta(days=settings.refresh_token_days))


def mfa_ticket(user_id: uuid.UUID) -> str:
    """Short-lived proof that the password step passed; exchanged with a code."""
    return _token(user_id, "mfa", timedelta(minutes=5))


def restore_ticket(archive_id: uuid.UUID) -> str:
    """Proof that the password of an account in cold storage was given."""
    return _token(archive_id, "restore", timedelta(minutes=10))


def decode(token: str, kind: str) -> uuid.UUID:
    payload = jwt.decode(token, settings.jwt_secret, algorithms=[ALGORITHM])
    if payload.get("typ") != kind:
        raise jwt.InvalidTokenError("wrong token type")
    return uuid.UUID(payload["sub"])


def new_totp_secret() -> str:
    return pyotp.random_base32()


def verify_totp(secret: str, code: str) -> bool:
    return pyotp.TOTP(secret).verify(code.strip(), valid_window=1)
