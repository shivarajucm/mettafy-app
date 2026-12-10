"""Deletion job, for cron:

    docker compose exec api python -m app.modules.privacy.purge [--dry-run]

Hard-deletes accounts 30 days after a deletion request and consumer sign-ups
never finished (not onboarded, no check-ins) after 24 hours."""

import asyncio
import json
import sys

from app.core.db import SessionLocal, engine


async def main(dry_run: bool) -> None:
    from app import models  # noqa: F401  registers every table

    from .service import purge_due

    async with SessionLocal() as db:
        out = await purge_due(db, dry_run=dry_run)
    await engine.dispose()
    print(json.dumps(out))


if __name__ == "__main__":
    asyncio.run(main("--dry-run" in sys.argv[1:]))
