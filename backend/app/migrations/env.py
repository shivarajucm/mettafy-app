"""Alembic environment. Used two ways:

* inside the app (`app.migrate.upgrade_async`), which hands over an open
  connection, and
* from the command line (`python -m app.migrate ...`), which connects with
  the app's own async engine settings (works with Supabase poolers too).
"""

import asyncio

from alembic import context

from app import models  # noqa: F401  registers every module's tables
from app.core import audit  # noqa: F401  audit_log lives in core
from app.core.db import Base, engine

target_metadata = Base.metadata


def _configure(connection) -> None:
    context.configure(
        connection=connection,
        target_metadata=target_metadata,
        compare_type=True,
        compare_server_default=False,
        render_as_batch=False,
    )


def _run(connection) -> None:
    _configure(connection)
    with context.begin_transaction():
        context.run_migrations()


async def _run_async() -> None:
    async with engine.connect() as conn:
        await conn.run_sync(_run)
        await conn.commit()


given = context.config.attributes.get("connection")
if given is not None:
    _run(given)
else:
    asyncio.run(_run_async())
