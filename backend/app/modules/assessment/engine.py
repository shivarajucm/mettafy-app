"""Start-up for the assessment engine: built-in pathways (as drafts awaiting
clinical review) and Mettafy's original stimuli. Idempotent; a failure is
logged and never stops the API (the affected pathways or tasks are then
simply not offered)."""

import logging

from sqlalchemy.ext.asyncio import AsyncSession

from . import media, orchestrator

log = logging.getLogger("mettafy.assessment.engine")


async def ensure_builtin(db: AsyncSession) -> None:
    for name, step in (("pathways", orchestrator.ensure_pathways), ("stimuli", media.ensure_builtin)):
        try:
            await step(db)
            await db.commit()
        except Exception:  # noqa: BLE001
            await db.rollback()
            log.exception("assessment engine start-up: %s failed", name)
