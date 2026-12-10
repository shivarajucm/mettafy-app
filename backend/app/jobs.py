"""Background jobs, run inside the API every JOBS_INTERVAL_SECONDS (default
one hour; 0 switches the loop off), or once by hand:

    docker compose exec api python -m app.jobs [--dry-run]

Each run takes a Postgres advisory lock, so two API processes never run it
at the same time (the second one skips). Tasks, each in its own session:

    billing   expire ended Pro periods (audited) and send renewal reminders
    privacy   purge_due: deletions whose 30-day window has passed
    assessment  recheck reminders and safety follow-ups (assessment/reminders.py),
                expired assessment recordings (assessment/processing.sweep)
    engage      gentle daily reminders and the weekly recap (engage/nudges.py)

A failing task is logged and never stops the other task or the loop."""

import asyncio
import json
import logging
import os
import sys
from datetime import datetime

from sqlalchemy import text

from app.core.config import settings
from app.core.db import SessionLocal, engine, utcnow

log = logging.getLogger("mettafy.jobs")

LOCK_KEY = 7_420_312  # arbitrary, fixed: "the hourly jobs" (audit uses 7_420_311)
FIRST_RUN_DELAY = 60  # seconds after start-up


async def _billing(at: datetime, dry_run: bool) -> dict:
    from app.modules.billing import service as billing

    async with SessionLocal() as db:
        return await billing.run_billing_job(db, at, dry_run=dry_run)


async def _privacy(at: datetime, dry_run: bool) -> dict | None:
    try:
        from app.modules.privacy import service as privacy
    except ImportError:
        return None
    async with SessionLocal() as db:
        return await privacy.purge_due(db, at, dry_run=dry_run)


async def _assessment(at: datetime, dry_run: bool) -> dict:
    from app.modules.assessment import processing, reminders

    async with SessionLocal() as db:
        out = await reminders.run(db, at, dry_run=dry_run)
    if not dry_run:
        async with SessionLocal() as db:  # kept recordings past their date
            out = {**(out or {}), **await processing.sweep(db)}
    return out


async def _engage(at: datetime, dry_run: bool) -> dict:
    from app.modules.engage import nudges

    async with SessionLocal() as db:
        return await nudges.run(db, at, dry_run=dry_run)


TASKS = {"billing": _billing, "privacy": _privacy, "assessment": _assessment, "engage": _engage}


async def run_once(at: datetime | None = None, *, dry_run: bool = False) -> dict:
    """One run of every task. {"skipped": true} when another process holds
    the lock."""
    at = at or utcnow()
    async with engine.connect() as lock:
        got = await lock.scalar(text("SELECT pg_try_advisory_lock(:k)"), {"k": LOCK_KEY})
        await lock.commit()
        if not got:
            log.info("jobs: another run is in progress; skipped")
            return {"skipped": True, "dry_run": dry_run}
        try:
            out: dict = {"skipped": False, "dry_run": dry_run, "at": at.isoformat(), "errors": []}
            for name, task in TASKS.items():
                try:
                    out[name] = await task(at, dry_run)
                except Exception:  # one task never stops the others
                    log.exception("jobs: %s failed", name)
                    out[name] = None
                    out["errors"].append(name)
        finally:
            try:
                await lock.execute(text("SELECT pg_advisory_unlock(:k)"), {"k": LOCK_KEY})
                await lock.commit()
            except Exception:  # never hand a connection holding the lock back to the pool
                await lock.invalidate()
    b, p = out.get("billing") or {}, out.get("privacy") or {}
    a = out.get("assessment") or {}
    n = out.get("engage") or {}
    log.info("jobs%s: expired=%s reminders=%s purged=%s rechecks=%s followups=%s nudges=%s errors=%s",
             " (dry run)" if dry_run else "", b.get("expired", "-"), sum((b.get("reminders") or {}).values()),
             p.get("would_delete" if dry_run else "deleted", "-"), a.get("recheck", "-"),
             a.get("safety_followup", "-"), sum(n.values()), ",".join(out["errors"]) or "none")
    return out


def enabled() -> bool:
    """Off with JOBS_INTERVAL_SECONDS=0, JOBS_ENABLED=false, ENV=test, or
    under pytest (tests run jobs by hand)."""
    return (settings.jobs_enabled and settings.jobs_interval_seconds > 0 and settings.env != "test"
            and "pytest" not in sys.modules and os.environ.get("DB_NULLPOOL") != "1")


async def loop() -> None:
    await asyncio.sleep(FIRST_RUN_DELAY)
    while True:
        try:
            await run_once()
        except asyncio.CancelledError:
            raise
        except Exception:
            log.exception("jobs: run failed")
        await asyncio.sleep(settings.jobs_interval_seconds)


def start() -> asyncio.Task | None:
    if not enabled():
        log.info("jobs: background loop is off")
        return None
    log.info("jobs: every %ss", settings.jobs_interval_seconds)
    return asyncio.create_task(loop(), name="mettafy-jobs")


async def stop(task: asyncio.Task | None) -> None:
    if task is None:
        return
    task.cancel()
    try:
        await task
    except (asyncio.CancelledError, Exception):
        pass


async def _main(dry_run: bool) -> None:
    from app import models  # noqa: F401  registers every table

    out = await run_once(dry_run=dry_run)
    await engine.dispose()
    print(json.dumps(out))


if __name__ == "__main__":
    asyncio.run(_main("--dry-run" in sys.argv[1:]))
