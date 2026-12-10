"""Moving a deleted account to cold storage and back (see __init__.py).

Which rows belong to an account is read from the schema, not listed by hand:
starting at its `users` row, every row reachable through an ON DELETE
CASCADE foreign key (the rows deleting the user would remove) goes into the
bundle. Columns that point at those rows with ON DELETE SET NULL are noted
too, so a restore can link them up again. New tables are covered without
changes here, as long as their foreign keys say what deleting does."""

import base64
import enum
import json
import logging
import uuid
import zlib
from datetime import date, datetime, time, timedelta
from decimal import Decimal

from sqlalchemy import Table, and_, delete, or_, select, update
from sqlalchemy.exc import IntegrityError
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.audit import audit
from app.core.config import settings
from app.core.db import Base, utcnow
from app.modules.identity.models import AccountStatus, User

from .models import ColdArchive

log = logging.getLogger("mettafy.archive")
FORMAT = 1
_NOT_ARCHIVED = {"cold_archives", "audit_log", "alembic_version"}


# ── values <-> JSON ─────────────────────────────────────────────────────────


def _enc(v):
    if isinstance(v, uuid.UUID):
        return {"$t": "u", "v": str(v)}
    if isinstance(v, datetime):
        return {"$t": "dt", "v": v.isoformat()}
    if isinstance(v, date):
        return {"$t": "d", "v": v.isoformat()}
    if isinstance(v, time):
        return {"$t": "tm", "v": v.isoformat()}
    if isinstance(v, Decimal):
        return {"$t": "n", "v": str(v)}
    if isinstance(v, (bytes, bytearray, memoryview)):
        return {"$t": "b", "v": base64.b64encode(bytes(v)).decode()}
    if isinstance(v, enum.Enum):
        return {"$t": "e", "v": v.name}
    if hasattr(v, "tolist"):  # pgvector / numpy
        return v.tolist()
    if isinstance(v, dict):
        return {k: _enc(x) for k, x in v.items()}
    if isinstance(v, (list, tuple)):
        return [_enc(x) for x in v]
    return v


_DEC = {
    "u": uuid.UUID, "dt": datetime.fromisoformat, "d": date.fromisoformat,
    "tm": time.fromisoformat, "n": Decimal, "b": base64.b64decode, "e": str,
}


def _dec(v):
    if isinstance(v, dict):
        if set(v) == {"$t", "v"} and v["$t"] in _DEC:
            return _DEC[v["$t"]](v["v"])
        return {k: _dec(x) for k, x in v.items()}
    if isinstance(v, list):
        return [_dec(x) for x in v]
    return v


def pack(bundle: dict) -> bytes:
    return zlib.compress(json.dumps(_enc(bundle), separators=(",", ":")).encode(), 9)


def unpack(payload: bytes) -> dict:
    return _dec(json.loads(zlib.decompress(payload)))


# ── what belongs to an account ──────────────────────────────────────────────


def _tables() -> list[Table]:
    from app import models  # noqa: F401  (registers every table)

    return [t for t in Base.metadata.sorted_tables if t.name not in _NOT_ARCHIVED]


def _key(t: Table, row: dict) -> tuple:
    return tuple(row[c.name] for c in t.primary_key.columns)


async def collect(db: AsyncSession, user_id: uuid.UUID) -> tuple[dict[str, list[dict]], list[dict]]:
    """(rows by table, SET NULL links). Tables come back parents first."""
    tables = _tables()
    rows: dict[str, dict[tuple, dict]] = {}
    users = Base.metadata.tables["users"]
    first = (await db.execute(select(users).where(users.c.id == user_id))).mappings().first()
    if first is None:
        raise LookupError(user_id)
    rows["users"] = {_key(users, dict(first)): dict(first)}

    changed = True
    while changed:  # repeat for self-references and late edges
        changed = False
        for t in tables:
            if t.name == "users":
                continue
            conds = []
            for fk in t.foreign_keys:
                if (fk.ondelete or "").upper() != "CASCADE":
                    continue
                parent = rows.get(fk.column.table.name)
                if parent:
                    vals = {r[fk.column.name] for r in parent.values()}
                    conds.append(fk.parent.in_(vals))
            if not conds:
                continue
            for r in (await db.execute(select(t).where(or_(*conds)))).mappings():
                r = dict(r)
                k = _key(t, r)
                bucket = rows.setdefault(t.name, {})
                if k not in bucket:
                    bucket[k] = r
                    changed = True

    links = []
    for t in tables:
        for fk in t.foreign_keys:
            if (fk.ondelete or "").upper() != "SET NULL":
                continue
            parent = rows.get(fk.column.table.name)
            if not parent:
                continue
            vals = {r[fk.column.name] for r in parent.values()}
            pk = list(t.primary_key.columns)
            q = select(*pk, fk.parent).where(fk.parent.in_(vals))
            for r in (await db.execute(q)).mappings():
                key = {c.name: r[c.name] for c in pk}
                if tuple(key.values()) in rows.get(t.name, {}):
                    continue  # archived anyway; the value travels with the row
                links.append({"table": t.name, "key": key, "column": fk.parent.name, "value": r[fk.parent.name]})

    ordered = {t.name: list(rows[t.name].values()) for t in [users, *tables] if rows.get(t.name)}
    return ordered, links


# ── archive / restore / erase ───────────────────────────────────────────────


async def archive_user(db: AsyncSession, user: User, *, reason: str,
                       requested_at: datetime | None = None) -> ColdArchive:
    """Moves the account to cold storage and deletes the live rows. The
    caller commits."""
    rows, links = await collect(db, user.id)
    count = sum(len(v) for v in rows.values())
    arc = ColdArchive(
        user_id=user.id, email=user.email, role=user.role.value, password_hash=user.password_hash,
        reason=reason, requested_at=requested_at, row_count=count, format=FORMAT,
        payload=pack({"tables": rows, "links": links}),
    )
    db.add(arc)
    await db.flush()
    await audit(db, "account.archived", actor_role="system", target_type="user", target_id=user.id,
                meta={"reason": reason, "rows": count, "archive": str(arc.id)})
    users = Base.metadata.tables["users"]
    uid = user.id
    db.expunge(user)
    await db.execute(delete(users).where(users.c.id == uid))
    return arc


async def find(db: AsyncSession, email: str, role: str | None = None) -> ColdArchive | None:
    q = select(ColdArchive).where(ColdArchive.email == email.lower())
    if role is not None:
        q = q.where(ColdArchive.role == role)
    return await db.scalar(q.order_by(ColdArchive.archived_at.desc()).limit(1))


async def restore(db: AsyncSession, arc: ColdArchive, *, actor_id: uuid.UUID | None = None,
                  actor_role: str = "consumer") -> tuple[User, dict]:
    """Puts every row back and deletes the bundle. Rows that can no longer go
    back (say a slot another person has booked since, or a professional who
    has left) are skipped and counted. The caller commits."""
    data = unpack(arc.payload)
    tables = Base.metadata.tables
    users = tables["users"]
    if (await db.execute(select(users.c.id).where(users.c.email == arc.email))).first():
        raise ValueError("email_in_use")

    pending = [(name, row) for name, rs in data["tables"].items() for row in rs]
    restored, skipped = 0, []
    for _ in range(3):  # a later pass settles rows that point at each other
        retry = []
        for name, row in pending:
            t = tables.get(name)
            if t is None:  # a table dropped since: nothing to put it in
                skipped.append(name)
                continue
            vals = {k: v for k, v in row.items() if k in t.c}
            try:
                async with db.begin_nested():
                    await db.execute(t.insert().values(**vals))
                restored += 1
            except IntegrityError:
                retry.append((name, row))
        if not retry or len(retry) == len(pending):
            pending = retry
            break
        pending = retry
    skipped += [name for name, _ in pending]

    for ln in data.get("links", []):
        t = tables.get(ln["table"])
        if t is None:
            continue
        where = and_(*(t.c[k] == v for k, v in ln["key"].items()), t.c[ln["column"]].is_(None))
        try:
            async with db.begin_nested():
                await db.execute(update(t).where(where).values({ln["column"]: ln["value"]}))
        except IntegrityError:
            pass

    user = await db.get(User, arc.user_id)
    if user is None:
        raise RuntimeError("the account row could not be restored")
    user.status = AccountStatus.active
    summary = {"rows": restored, "skipped": len(skipped), "skipped_tables": sorted(set(skipped))}
    await audit(db, "account.restored", actor_id=actor_id, actor_role=actor_role, target_type="user",
                target_id=user.id, meta={**summary, "archive": str(arc.id)})
    await db.delete(arc)
    return user, summary


async def erase(db: AsyncSession, arc: ColdArchive, *, actor_id: uuid.UUID, reason: str) -> None:
    """Permanent erasure (a person's right to erasure). The caller commits."""
    await audit(db, "account.archive_erased", actor_id=actor_id, actor_role="admin", target_type="user",
                target_id=arc.user_id, meta={"reason": reason, "archive": str(arc.id)})
    await db.delete(arc)


async def expire(db: AsyncSession, now: datetime | None = None) -> int:
    """Erases bundles older than COLD_STORAGE_DAYS (0 = keep them)."""
    days = settings.cold_storage_days
    if days <= 0:
        return 0
    cutoff = (now or utcnow()) - timedelta(days=days)
    old = (await db.execute(select(ColdArchive).where(ColdArchive.archived_at <= cutoff))).scalars().all()
    for arc in old:
        await audit(db, "account.archive_expired", actor_role="system", target_type="user",
                    target_id=arc.user_id, meta={"archive": str(arc.id), "days": days})
        await db.delete(arc)
    return len(old)
