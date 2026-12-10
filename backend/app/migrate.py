"""Database migrations (Alembic), without an alembic.ini.

    python -m app.migrate upgrade              # apply everything pending
    python -m app.migrate revision "add x"     # new migration from model changes
    python -m app.migrate check                # fail if models and migrations differ
    python -m app.migrate current | history

The API runs `upgrade` at start-up. A database created before migrations
existed (all tables, no alembic_version) is checked against the baseline and
stamped, never re-created.
"""

import sys
from pathlib import Path

from alembic import command
from alembic.config import Config
from sqlalchemy import inspect, text

BASELINE = "0001_baseline"


def config(connection=None) -> Config:
    cfg = Config()
    cfg.set_main_option("script_location", str(Path(__file__).parent / "migrations"))
    if connection is not None:
        cfg.attributes["connection"] = connection
    return cfg


def _diff(sync_conn) -> list:
    """Differences between the models and the live schema."""
    from alembic.autogenerate import compare_metadata
    from alembic.migration import MigrationContext

    from app import models  # noqa: F401
    from app.core import audit  # noqa: F401
    from app.core.db import Base

    mc = MigrationContext.configure(sync_conn, opts={"compare_type": True})
    return compare_metadata(mc, Base.metadata)


def _upgrade_sync(sync_conn) -> None:
    names = set(inspect(sync_conn).get_table_names())
    if "users" in names and "alembic_version" not in names:
        # Pre-migrations database: adopt it only if it matches the models.
        drift = _diff(sync_conn)
        if drift:
            raise RuntimeError(
                "This database was created before migrations and does not match "
                f"the current models ({len(drift)} differences). Fix it by hand "
                "or reset it (development: python -m app.reset)."
            )
        command.stamp(config(sync_conn), "head")
        return
    command.upgrade(config(sync_conn), "head")


async def upgrade_async(engine) -> None:
    async with engine.begin() as conn:
        await conn.execute(text("CREATE EXTENSION IF NOT EXISTS vector"))
        await conn.run_sync(_upgrade_sync)


def main(argv: list[str]) -> int:
    import asyncio

    from app.core.db import engine

    if not argv or argv[0] in ("-h", "--help"):
        print(__doc__)
        return 0
    cmd, rest = argv[0], argv[1:]
    if cmd == "upgrade":
        asyncio.run(upgrade_async(engine))
        print("database is up to date")
    elif cmd == "revision":
        if not rest:
            print('usage: python -m app.migrate revision "what changed"')
            return 2
        command.revision(config(), message=rest[0], autogenerate=True)
    elif cmd == "check":
        async def _check() -> list:
            async with engine.connect() as conn:
                return await conn.run_sync(_diff)
        drift = asyncio.run(_check())
        if drift:
            print(f"{len(drift)} differences between models and database:")
            for d in drift:
                print("  ", d)
            return 1
        print("models and database match")
    elif cmd == "current":
        command.current(config(), verbose=True)
    elif cmd == "history":
        command.history(config())
    else:
        print(f"unknown command: {cmd}")
        return 2
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
