"""Async SQLAlchemy engine and session. Works with local Postgres and
Supabase (pooler): prepared-statement caching is off so PgBouncer-style
poolers are safe."""

import os
import ssl
import uuid
from collections.abc import AsyncIterator
from datetime import datetime, timezone

from sqlalchemy import DateTime
from sqlalchemy.dialects.postgresql import UUID
from sqlalchemy.ext.asyncio import AsyncSession, async_sessionmaker, create_async_engine
from sqlalchemy.orm import DeclarativeBase, Mapped, mapped_column
from sqlalchemy.pool import NullPool

from .config import settings


def utcnow() -> datetime:
    return datetime.now(timezone.utc)


def _connect_args() -> dict:
    args: dict = {"statement_cache_size": 0, "prepared_statement_cache_size": 0}
    if settings.database_ssl:
        args["ssl"] = ssl.create_default_context()
    return args


# Tests open a fresh connection per use (no pool), since each test runs in
# its own event loop.
_pool = (
    {"poolclass": NullPool}
    if os.environ.get("DB_NULLPOOL") == "1"
    else {"pool_pre_ping": True, "pool_size": 5, "max_overflow": 5}
)
engine = create_async_engine(settings.database_url, connect_args=_connect_args(), **_pool)
SessionLocal = async_sessionmaker(engine, expire_on_commit=False)


class Base(DeclarativeBase):
    pass


class IdMixin:
    """UUID primary key + created/updated timestamps for every table."""

    id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True), primary_key=True, default=uuid.uuid4
    )
    created_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True), default=utcnow, nullable=False
    )
    updated_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True), default=utcnow, onupdate=utcnow, nullable=False
    )


async def get_db() -> AsyncIterator[AsyncSession]:
    async with SessionLocal() as session:
        yield session


async def init_db() -> None:
    """Brings the schema up to date with Alembic migrations (app/migrations).
    A database made before migrations existed is checked and adopted, never
    re-created. To change a table: edit the model, then
    `python -m app.migrate revision "what changed"` and review the file."""
    from app.migrate import upgrade_async

    await upgrade_async(engine)
