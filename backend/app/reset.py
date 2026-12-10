"""Development only: drop every table, recreate and reseed the demo data.

    docker compose exec api python -m app.reset
"""

import asyncio

from sqlalchemy import text

from app.core.config import settings
from app.core.db import engine, init_db
from app.seed import run_seed


async def main() -> None:
    if not settings.is_dev:
        raise SystemExit("Refusing to reset outside development")
    from app import models  # noqa: F401  registers every table
    from app.core import audit  # noqa: F401  the audit log table lives in core
    from app.core.db import Base

    # Only Mettafy's own tables and types — never the whole schema (on
    # Supabase, `public` also carries the platform's grants).
    async with engine.begin() as conn:
        await conn.run_sync(Base.metadata.drop_all)
        # Forget the migration history too, so the rebuild starts from zero.
        await conn.execute(text("DROP TABLE IF EXISTS alembic_version"))
    await init_db()
    await run_seed()
    await engine.dispose()
    print("database reset and demo data seeded")


if __name__ == "__main__":
    asyncio.run(main())
