"""Append-only, hash-chained audit log (blueprint §14). Every record holds
the hash of the previous one, so a changed or deleted row breaks the chain.
Never store note, check-in or conversation *content* here — only who did
what to which record."""

import hashlib
import json
import uuid
from datetime import datetime

from sqlalchemy import DateTime, String, select, text
from sqlalchemy.dialects.postgresql import JSONB, UUID
from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy.orm import Mapped, mapped_column

from .db import Base, utcnow


class AuditEntry(Base):
    __tablename__ = "audit_log"

    id: Mapped[int] = mapped_column(primary_key=True, autoincrement=True)
    at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=utcnow, index=True)
    actor_id: Mapped[uuid.UUID | None] = mapped_column(UUID(as_uuid=True), index=True)
    actor_role: Mapped[str | None] = mapped_column(String(20))
    action: Mapped[str] = mapped_column(String(80), index=True)
    target_type: Mapped[str | None] = mapped_column(String(40))
    target_id: Mapped[str | None] = mapped_column(String(80), index=True)
    meta: Mapped[dict] = mapped_column(JSONB, default=dict)
    prev_hash: Mapped[str] = mapped_column(String(64))
    hash: Mapped[str] = mapped_column(String(64))


_LOCK_KEY = 7_420_311  # arbitrary, fixed: "the audit chain"


def _digest(prev: str, at: datetime, actor: str, action: str, target: str, meta: dict) -> str:
    body = json.dumps([prev, at.isoformat(), actor, action, target, meta], sort_keys=True, default=str)
    return hashlib.sha256(body.encode()).hexdigest()


async def audit(
    db: AsyncSession,
    action: str,
    *,
    actor_id: uuid.UUID | None = None,
    actor_role: str | None = None,
    target_type: str | None = None,
    target_id: str | uuid.UUID | None = None,
    meta: dict | None = None,
) -> AuditEntry:
    """Adds an entry to the session; the caller commits with its own change.

    A transaction-scoped advisory lock serialises writers, so two requests at
    the same moment can't both chain from the same previous entry. It's held
    until the caller commits or rolls back."""
    await db.execute(text("SELECT pg_advisory_xact_lock(:k)"), {"k": _LOCK_KEY})
    await db.flush()  # entries added earlier in this transaction come first
    last = (
        await db.execute(select(AuditEntry.hash).order_by(AuditEntry.id.desc()).limit(1))
    ).scalar_one_or_none()
    prev = last or "0" * 64
    at = utcnow()
    meta = meta or {}
    tid = str(target_id) if target_id is not None else None
    entry = AuditEntry(
        at=at,
        actor_id=actor_id,
        actor_role=actor_role,
        action=action,
        target_type=target_type,
        target_id=tid,
        meta=meta,
        prev_hash=prev,
        hash=_digest(prev, at, str(actor_id), action, f"{target_type}:{tid}", meta),
    )
    db.add(entry)
    return entry


async def verify_chain(db: AsyncSession) -> tuple[bool, int]:
    """Re-computes every hash. Returns (intact, entries checked)."""
    rows = (await db.execute(select(AuditEntry).order_by(AuditEntry.id))).scalars().all()
    prev = "0" * 64
    for r in rows:
        expect = _digest(prev, r.at, str(r.actor_id), r.action, f"{r.target_type}:{r.target_id}", r.meta)
        if r.prev_hash != prev or r.hash != expect:
            return False, len(rows)
        prev = r.hash
    return True, len(rows)
