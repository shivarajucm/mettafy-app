"""Background processing for assessments: a job table in Postgres, claimed
with SELECT … FOR UPDATE SKIP LOCKED so several API processes can work
safely; retried with back-off; "dead" after max_attempts (the task is then
marked failed and the run carries on without it).

Jobs:
    process_recording  speech / video measurements, transcript, safety screen
                       of the transcript, then the raw file is deleted unless
                       the person chose to keep it
    narrative          optional AI wording of a finished report

The worker runs inside the API (start/stop from main.py) every
ASSESSMENT_WORKER_SECONDS; tests call `run_pending()` directly."""

import asyncio
import logging
import uuid
from datetime import timedelta

from sqlalchemy import select, update
from sqlalchemy.ext.asyncio import AsyncSession

from app.core import storage
from app.core.config import settings
from app.core.db import SessionLocal, utcnow

from .engine_models import AssessmentJob, AssessmentRecording, AssessmentRun, AssessmentRunTask

log = logging.getLogger("mettafy.assessment.jobs")

BACKOFF = (30, 120, 600)  # seconds before attempt 2, 3, …
STALE = timedelta(minutes=15)  # a running job not finished by then is retried


async def enqueue(db: AsyncSession, kind: str, ref_id: uuid.UUID, *, max_attempts: int = 3) -> AssessmentJob:
    j = AssessmentJob(kind=kind, ref_id=ref_id, status="queued", attempts=0, max_attempts=max_attempts,
                      run_after=utcnow())
    db.add(j)
    await db.flush()
    return j


async def _claim(db: AsyncSession) -> AssessmentJob | None:
    now = utcnow()
    # Jobs left "running" by a crashed process become due again.
    await db.execute(update(AssessmentJob).where(AssessmentJob.status == "running",
                                                 AssessmentJob.locked_at < now - STALE)
                     .values(status="queued"))
    j = (await db.execute(select(AssessmentJob)
                          .where(AssessmentJob.status == "queued", AssessmentJob.run_after <= now)
                          .order_by(AssessmentJob.run_after).limit(1)
                          .with_for_update(skip_locked=True))).scalars().first()
    if j is None:
        return None
    j.status, j.locked_at, j.attempts = "running", now, j.attempts + 1
    await db.commit()
    return j


async def run_pending(limit: int = 20) -> dict:
    """Runs due jobs one by one, each in its own session. Returns counts."""
    out = {"done": 0, "retry": 0, "dead": 0}
    for _ in range(limit):
        async with SessionLocal() as db:
            j = await _claim(db)
            if j is None:
                break
            job_id, kind, ref = j.id, j.kind, j.ref_id
        async with SessionLocal() as db:
            try:
                await HANDLERS[kind](db, ref)
                await db.commit()
                ok, err = True, None
            except Exception as e:  # noqa: BLE001 — recorded, never re-raised into the loop
                await db.rollback()
                ok, err = False, f"{type(e).__name__}: {str(e)[:200]}"
                log.warning("assessment job %s (%s) failed: %s", job_id, kind, type(e).__name__)
        async with SessionLocal() as db:
            j = await db.get(AssessmentJob, job_id)
            if ok:
                j.status, j.finished_at, j.last_error = "done", utcnow(), None
                out["done"] += 1
            elif j.attempts >= j.max_attempts:
                j.status, j.finished_at, j.last_error = "dead", utcnow(), err
                out["dead"] += 1
                await DEAD[kind](db, ref)
            else:
                j.status, j.last_error = "queued", err
                j.run_after = utcnow() + timedelta(seconds=BACKOFF[min(j.attempts - 1, len(BACKOFF) - 1)])
                out["retry"] += 1
            await db.commit()
    return out


# ── Recordings ──────────────────────────────────────────────────────────────
async def delete_recording_file(db: AsyncSession, rec: AssessmentRecording, reason: str) -> None:
    """Deletes the raw file (idempotent) and records why. The transcript goes
    with it unless the person chose to keep their recordings."""
    if rec.storage_key and rec.deleted_at is None:
        await storage.store_for(rec.provider).delete(rec.storage_key, resource_type=rec.resource_type)
    rec.deleted_at = rec.deleted_at or utcnow()
    rec.delete_reason = rec.delete_reason or reason
    if reason != "processed" or not rec.keep:
        rec.transcript = None
    from app.core.audit import audit

    await audit(db, "assessment.recording_deleted", actor_role="system", target_type="assessment_recording",
                target_id=rec.id, meta={"reason": reason, "kind": rec.kind})


async def process_recording(db: AsyncSession, rec_id: uuid.UUID) -> None:
    from app.ai.safety import screen
    from app.modules.safety.service import record_safety_event

    from . import orchestrator, speech, video

    rec = await db.get(AssessmentRecording, rec_id)
    if rec is None or rec.deleted_at is not None:
        return
    task = await db.get(AssessmentRunTask, rec.task_id)
    run = await db.get(AssessmentRun, rec.run_id)
    rec.status = "processing"
    data = await storage.store_for(rec.provider).get(rec.storage_key, resource_type=rec.resource_type, fmt=rec.fmt)
    stim = task.stimulus or {}
    issues: list[str] = []
    if rec.kind == "video":
        vfeat, vqual, audio = await asyncio.to_thread(video.analyse, data, rec.fmt)
        features, quality = {"video": vfeat}, vqual
        if audio:
            try:
                sfeat, squal = await asyncio.to_thread(speech.analyse, audio, min_seconds=10)
                features["speech"] = sfeat
                issues += [f"audio_{i}" for i in squal["issues"]]
            except speech.AudioError:
                features["speech"] = None
        else:
            features["speech"] = None  # no ffmpeg or no audio track: reported as unavailable
        quality = {"ok": vqual["ok"] and not issues, "issues": vqual["issues"] + issues}
        wav = audio
    else:
        try:
            features, quality = await asyncio.to_thread(speech.analyse, data,
                                                        min_seconds=float(stim.get("min_seconds", 0)))
        except speech.AudioError:
            task.status, task.reason, task.quality = "failed", "recording_unusable", {"ok": False,
                                                                                    "issues": ["unreadable"]}
            rec.status = "failed"
            await delete_recording_file(db, rec, "processed")
            await orchestrator.after_task(db, run)
            return
        wav = data
    transcript = await asyncio.to_thread(speech.transcribe, wav, run.language) if wav else None
    if transcript:
        sp = features.get("speech") if rec.kind == "video" else features
        if sp:
            sp.update(speech.text_measures(transcript, sp["speaking_s"], sp["duration_s"], run.language,
                                           stim.get("story")))
        verdict = screen(transcript)
        if verdict.tier == 1:
            await record_safety_event(db, user_id=run.user_id, source="assessment_recording", tier=1,
                                      trigger=f"{task.kind}_transcript")
            run.safety_flag = True
        rec.transcript = transcript
    else:
        target = features.get("speech") if rec.kind == "video" else features
        if target is not None:
            target["word_measures"] = "unavailable"  # transcription off: never guessed
    task.metrics = features | {"device_class": (run.device or {}).get("class")}
    task.quality = quality
    task.scoring_version = (speech.FEATURES_VERSION if rec.kind == "audio" else video.FEATURES_VERSION)
    task.status, task.completed_at = "completed", utcnow()
    rec.status = "processed"
    if rec.keep:
        rec.keep_until = utcnow() + timedelta(days=settings.recording_keep_days)
    else:
        await delete_recording_file(db, rec, "processed")
    await orchestrator.apply_rules(db, run)
    await orchestrator.after_task(db, run)


async def _recording_dead(db: AsyncSession, rec_id: uuid.UUID) -> None:
    from . import orchestrator

    rec = await db.get(AssessmentRecording, rec_id)
    if rec is None:
        return
    task = await db.get(AssessmentRunTask, rec.task_id)
    run = await db.get(AssessmentRun, rec.run_id)
    rec.status = "failed"
    task.status, task.reason = "failed", "processing_failed"
    task.quality = {"ok": False, "issues": ["processing_failed"]}
    try:
        await delete_recording_file(db, rec, "processed")
    except storage.StorageError:
        log.warning("could not delete recording %s after failure; the sweep will retry", rec.id)
    await orchestrator.after_task(db, run)


async def narrative(db: AsyncSession, report_id: uuid.UUID) -> None:
    from . import report

    await report.write_narrative(db, report_id)


async def _noop(db: AsyncSession, ref: uuid.UUID) -> None:
    return None


HANDLERS = {"process_recording": process_recording, "narrative": narrative}
DEAD = {"process_recording": _recording_dead, "narrative": _noop}


async def sweep(db: AsyncSession) -> dict:
    """Hourly: kept recordings past their date, and files whose deletion
    failed earlier. Commits."""
    now = utcnow()
    rows = (await db.execute(select(AssessmentRecording).where(
        AssessmentRecording.deleted_at.is_(None),
        ((AssessmentRecording.keep_until.is_not(None)) & (AssessmentRecording.keep_until <= now))
        | (AssessmentRecording.status == "failed")))).scalars().all()
    n = 0
    for rec in rows:
        try:
            await delete_recording_file(db, rec, "expired" if rec.status != "failed" else "processed")
            n += 1
        except storage.StorageError:
            log.warning("recording %s could not be deleted yet", rec.id)
    await db.commit()
    return {"recordings_deleted": n}


async def delete_user_recordings(db: AsyncSession, user_id: uuid.UUID) -> int:
    """Account deletion: every stored file of this person, now."""
    rows = (await db.execute(select(AssessmentRecording).where(
        AssessmentRecording.user_id == user_id, AssessmentRecording.deleted_at.is_(None)))).scalars().all()
    for rec in rows:
        await delete_recording_file(db, rec, "account")
    return len(rows)


# ── Worker loop ─────────────────────────────────────────────────────────────
async def _loop() -> None:
    while True:
        try:
            await run_pending()
        except Exception:  # noqa: BLE001
            log.exception("assessment worker run failed")
        await asyncio.sleep(settings.assessment_worker_seconds)


def start() -> asyncio.Task | None:
    if settings.assessment_worker_seconds <= 0 or not settings.jobs_enabled:
        return None
    return asyncio.create_task(_loop(), name="assessment-worker")


async def stop(task: asyncio.Task | None) -> None:
    if task is None:
        return
    task.cancel()
    try:
        await task
    except asyncio.CancelledError:
        pass
