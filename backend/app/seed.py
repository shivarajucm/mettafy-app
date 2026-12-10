"""Runs every module's `seed.py` (sorted by ORDER) once, on an empty DB."""

import importlib
import logging
import pkgutil

from sqlalchemy import func, select

from app import modules
from app.core.config import settings
from app.core.db import SessionLocal
from app.modules.identity.models import User

log = logging.getLogger("mettafy.seed")


async def run_seed() -> None:
    if not settings.seed_demo:
        return
    async with SessionLocal() as db:
        if await db.scalar(select(func.count()).select_from(User)):
            return
        seeders = []
        for m in pkgutil.iter_modules(modules.__path__):
            try:
                mod = importlib.import_module(f"app.modules.{m.name}.seed")
            except ModuleNotFoundError as e:
                if e.name != f"app.modules.{m.name}.seed":
                    raise
                continue
            seeders.append((getattr(mod, "ORDER", 50), m.name, mod.seed))
        ctx: dict = {}
        for _, name, fn in sorted(seeders):
            log.info("seeding %s", name)
            await fn(db, ctx)
        await db.commit()
        log.info("demo data ready")
