"""/assessment/pathways, /assessment/runs: the multimodal assessment engine
for members, plus clinician-assisted runs for professionals
(docs/ASSESSMENT_ENGINE.md has the full contract).

Questionnaire steps reuse the existing session endpoints
(/assessment/sessions…), so the safety response to a questionnaire answer
arrives on the very call that saves it; the finished result is then linked
to the run step."""

import uuid
from typing import Literal

from fastapi import APIRouter, Depends, File, Form, HTTPException, Response, UploadFile
from fastapi.responses import RedirectResponse
from pydantic import BaseModel, Field
from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession

from app.ai.safety import crisis_resources
from app.core import storage
from app.core.audit import audit
from app.core.db import get_db, utcnow
from app.core.deps import consumer_only, professional_only
from app.core.i18n import language_for
from app.modules.consent.models import Purpose
from app.modules.consent.service import has_consent
from app.modules.identity.models import AccountStatus, User

from . import orchestrator, processing
from .engine_models import (
    AssessmentMediaVersion,
    AssessmentPathway,
    AssessmentRecording,
    AssessmentReport,
    AssessmentRun,
    AssessmentRunTask,
)
from .orchestrator import FlowError

router = APIRouter()

PRO_ONLY = "This assessment is part of Mettafy Pro."
PRO_DEPTH = "The in-depth version is part of Mettafy Pro. The standard version stays free."
PRO_MODES = ("comprehensive",)  # In depth: longer, with recordings; Pro on every pathway
MAX_AUDIO = 8 << 20  # about 4 minutes of 16 kHz mono WAV
MAX_VIDEO = 60 << 20
AUDIO_TYPES = {"audio/wav", "audio/x-wav", "audio/wave"}
VIDEO_TYPES = {"video/webm", "video/mp4", "video/quicktime"}


def sniff(data: bytes) -> str | None:
    if data[:4] == b"RIFF" and data[8:12] == b"WAVE":
        return "audio/wav"
    if data[:4] == b"\x1a\x45\xdf\xa3":
        return "video/webm"
    if data[4:8] == b"ftyp":
        return "video/quicktime" if data[8:10] == b"qt" else "video/mp4"
    return None


def _flow(e: FlowError) -> HTTPException:
    return HTTPException(e.status, str(e))


# ── Catalogue ───────────────────────────────────────────────────────────────
def pathway_out(row: AssessmentPathway, *, pro: bool | None = None) -> dict:
    bp = orchestrator.blueprint_of(row)
    return {
        "id": bp.id, "version": bp.version, "status": row.status, "name": bp.name, "objective": bp.objective,
        "measures": bp.measures, "intended_use": bp.intended_use, "population": bp.population,
        "modes": [{"mode": m, "minutes": bp.minutes(m), "modalities": bp.modalities(m),
                   "pro": m in PRO_MODES, "locked": m in PRO_MODES and pro is False} for m in bp.modes],
        "default_mode": bp.default_mode, "preparation": bp.preparation, "limitations": bp.limitations,
        "referral": bp.referral, "languages": bp.languages, "access": bp.access,
        "locked": bp.access == "pro" and pro is False, "clinician_assisted": bp.clinician_assisted,
        "stages": [{"key": s.key, "title": s.title, "intro": s.intro,
                    "tasks": [{"key": t.key, "kind": t.kind, "title": t.title, "why": t.why, "minutes": t.minutes,
                               "modality": t.modality, "layer": t.layer, "modes": t.modes,
                               "required": t.required, "declinable": t.declinable, "conditional": t.conditional,
                               "instrument_id": t.instrument_id} for t in s.tasks]} for s in bp.stages],
        "note": "Screening and self-assessment, not a diagnosis.",
    }


async def _is_pro(db: AsyncSession, user: User) -> bool:
    try:
        from app.modules.billing import service as billing
    except ImportError:
        return True
    return await billing.is_pro(db, user.id)


@router.get("/pathways")
async def list_pathways(user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    pro = await _is_pro(db, user)
    rows = [r for r in await orchestrator.offered_pathways(db)
            if not orchestrator.blueprint_of(r).clinician_assisted]
    return {"pathways": [pathway_out(r, pro=pro) for r in rows],
            "note": "Screening and self-assessment, not a diagnosis."}


@router.get("/pathways/{pathway_id}")
async def get_pathway(pathway_id: str, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    row = await orchestrator.pathway_row(db, pathway_id)
    if row is None:
        raise HTTPException(404, "We could not find this assessment")
    return pathway_out(row, pro=await _is_pro(db, user))


# ── Runs ────────────────────────────────────────────────────────────────────
class RunIn(BaseModel):
    pathway_id: str = Field(max_length=60)
    mode: Literal["quick", "standard", "comprehensive"] | None = None


class ConsentIn(BaseModel):
    screening_ack: bool = False
    processing: bool = False
    audio: bool = False
    video: bool = False
    keep_recordings: bool = False
    share: bool = False


class ReadinessIn(BaseModel):
    modalities: dict[str, str] = Field(default_factory=dict)
    device: dict = Field(default_factory=dict)


class EventsIn(BaseModel):
    events: list[dict] = Field(max_length=400)
    attempt: int | None = None  # the attempt these events belong to (idempotency)


class QuestionnaireIn(BaseModel):
    result_id: uuid.UUID


class SkipIn(BaseModel):
    reason: Literal["declined", "not_now", "could_not_do", "technical_problem"] = "declined"


async def own_run(db: AsyncSession, user: User, run_id: uuid.UUID, *, lock: bool = False) -> AssessmentRun:
    q = select(AssessmentRun).where(AssessmentRun.id == run_id)
    if lock:
        q = q.with_for_update()
    run = (await db.execute(q)).scalars().first()
    if run is None or run.user_id != user.id:
        raise HTTPException(404, "We could not find this assessment")
    return run


async def _task(db: AsyncSession, run: AssessmentRun, key: str) -> AssessmentRunTask:
    t = (await db.execute(select(AssessmentRunTask).where(AssessmentRunTask.run_id == run.id,
                                                          AssessmentRunTask.task_key == key))).scalars().first()
    if t is None:
        raise HTTPException(404, "This step is not part of the assessment")
    return t


async def run_out(db: AsyncSession, run: AssessmentRun, *, next_stimulus: bool = False) -> dict:
    row = await db.get(AssessmentPathway, run.pathway_row_id)
    bp = orchestrator.blueprint_of(row)
    tasks = await orchestrator.tasks_of(db, run)
    done = sum(1 for t in tasks if t.status in orchestrator.DONE_TASK and t.reason != "not_triggered")
    total = sum(1 for t in tasks if t.reason != "not_triggered")
    nxt = next((t for t in tasks if t.status in ("pending", "active")), None)
    has_report = (await db.execute(select(AssessmentReport.id).where(AssessmentReport.run_id == run.id))).first()
    return {
        "id": str(run.id), "pathway": {"id": bp.id, "version": bp.version, "name": bp.name},
        "mode": run.mode, "state": run.state, "safety": run.safety_flag,
        "consents": {k: v for k, v in (run.consents or {}).items() if k != "at"},
        "modalities": run.modalities or {}, "assigned": run.assigned_by is not None,
        "progress": {"done": done, "total": total,
                     "minutes_left": round(sum((bp.task(t.task_key).minutes if bp.task(t.task_key) else 0)
                                               for t in tasks if t.status in ("pending", "active")), 1)},
        "current_task": run.current_task,
        "stages": [{"key": s.key, "title": s.title, "intro": s.intro} for s in bp.stages
                   if any(t.stage == s.key for t in tasks)],
        "tasks": [orchestrator.task_out(t, bp) for t in tasks],
        "next": orchestrator.task_out(nxt, bp, with_stimulus=next_stimulus) if nxt else None,
        "processing": [t.task_key for t in tasks if t.status == "processing"],
        "report_ready": has_report is not None,
        "created_at": run.created_at.isoformat(), "started_at": run.started_at.isoformat() if run.started_at else None,
        "completed_at": run.completed_at.isoformat() if run.completed_at else None,
    }


async def _expire_stale(db: AsyncSession, user_id: uuid.UUID) -> None:
    cutoff = utcnow() - orchestrator.RUN_TTL
    rows = (await db.execute(select(AssessmentRun).where(
        AssessmentRun.user_id == user_id, AssessmentRun.state.in_(orchestrator.OPEN),
        AssessmentRun.last_activity_at < cutoff))).scalars().all()
    for r in rows:
        await orchestrator.move(db, r, "cancelled")


@router.get("/runs")
async def list_runs(user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    await _expire_stale(db, user.id)
    await db.commit()
    rows = (await db.execute(select(AssessmentRun).where(AssessmentRun.user_id == user.id)
                             .order_by(AssessmentRun.created_at.desc()).limit(100))).scalars().all()
    return {"runs": [await run_out(db, r) for r in rows if r.state != "cancelled" or r.started_at]}


@router.post("/runs", status_code=201)
async def create_run(body: RunIn, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    row = await orchestrator.pathway_row(db, body.pathway_id)
    if row is None:
        raise HTTPException(404, "We could not find this assessment")
    bp = orchestrator.blueprint_of(row)
    if bp.clinician_assisted:
        raise HTTPException(403, "Your professional sets up this assessment for you")
    await _expire_stale(db, user.id)
    existing = (await db.execute(select(AssessmentRun).where(
        AssessmentRun.user_id == user.id, AssessmentRun.pathway_id == bp.id,
        AssessmentRun.state.in_(orchestrator.OPEN)))).scalars().first()
    if existing is not None:  # one open run per pathway: resume it
        await db.commit()
        return {"run": await run_out(db, existing), "resumed": True}
    pro = await _is_pro(db, user)
    if bp.access == "pro" and not pro:
        raise HTTPException(402, PRO_ONLY)
    if (body.mode or bp.default_mode) in PRO_MODES and not pro:
        raise HTTPException(402, PRO_DEPTH)
    try:
        run = await orchestrator.create_run(db, user.id, row, body.mode or bp.default_mode,
                                            language=language_for(user), entitlement="pro" if pro else "free")
        await orchestrator.check_eligibility(db, run, adult=user.status == AccountStatus.active)
    except FlowError as e:
        await db.commit()
        raise _flow(e) from None
    await audit(db, "assessment.run_created", actor_id=user.id, actor_role=user.role.value,
                target_type="assessment_run", target_id=run.id,
                meta={"pathway_id": bp.id, "version": bp.version, "mode": run.mode})
    await db.commit()
    return {"run": await run_out(db, run), "resumed": False}


@router.get("/runs/{run_id}")
async def get_run(run_id: uuid.UUID, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    return await run_out(db, await own_run(db, user, run_id))


@router.post("/runs/{run_id}/consent")
async def consent(run_id: uuid.UUID, body: ConsentIn, user: User = Depends(consumer_only),
                  db: AsyncSession = Depends(get_db)):
    run = await own_run(db, user, run_id, lock=True)
    if run.state != "consent_pending":
        return await run_out(db, run)  # already given (idempotent)
    if body.audio and not await has_consent(db, user.id, Purpose.audio):
        raise HTTPException(403, "Recording your voice needs your permission. Turn on voice recording first, or "
                                 "leave the speaking tasks out.")
    if body.video and not await has_consent(db, user.id, Purpose.video):
        raise HTTPException(403, "Video needs its own permission. Turn it on first, or leave the video out.")
    if body.share and not await has_consent(db, user.id, Purpose.clinical_sharing):
        raise HTTPException(403, "Sharing with a professional is turned off. Turn it on in your privacy settings.")
    try:
        await orchestrator.give_consent(db, run, body.model_dump())
    except FlowError as e:
        raise _flow(e) from None
    await audit(db, "assessment.run_consent", actor_id=user.id, actor_role=user.role.value,
                target_type="assessment_run", target_id=run.id,
                meta={"audio": body.audio, "video": body.video, "keep": body.keep_recordings, "share": body.share})
    await db.commit()
    return await run_out(db, run)


@router.post("/runs/{run_id}/readiness")
async def readiness(run_id: uuid.UUID, body: ReadinessIn, user: User = Depends(consumer_only),
                    db: AsyncSession = Depends(get_db)):
    run = await own_run(db, user, run_id, lock=True)
    try:
        await orchestrator.set_readiness(db, run, body.modalities, body.device)
        if run.state in ("in_progress", "paused"):
            await orchestrator.apply_rules(db, run)
    except FlowError as e:
        raise _flow(e) from None
    await db.commit()
    return await run_out(db, run)


@router.post("/runs/{run_id}/start")
async def start(run_id: uuid.UUID, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    """Starts, or resumes a paused run."""
    run = await own_run(db, user, run_id, lock=True)
    if run.state != "in_progress":
        try:
            await orchestrator.start(db, run)
        except FlowError as e:
            raise _flow(e) from None
    state = await orchestrator.after_task(db, run)
    await db.commit()
    return await _with_next(db, run, state)


@router.post("/runs/{run_id}/pause")
async def pause(run_id: uuid.UUID, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    run = await own_run(db, user, run_id, lock=True)
    if run.state == "in_progress":
        await orchestrator.move(db, run, "paused")
        await db.commit()
    return await run_out(db, run)


@router.post("/runs/{run_id}/cancel")
async def cancel(run_id: uuid.UUID, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    run = await own_run(db, user, run_id, lock=True)
    if run.state in orchestrator.OPEN:
        await orchestrator.move(db, run, "cancelled")
        await _delete_recordings(db, run, "person")
        await audit(db, "assessment.run_cancelled", actor_id=user.id, actor_role=user.role.value,
                    target_type="assessment_run", target_id=run.id)
        await db.commit()
    return await run_out(db, run)


async def _with_next(db: AsyncSession, run: AssessmentRun, state: str, safety: bool = False) -> dict:
    if state == "in_progress":
        nxt = await orchestrator.next_task(db, run)
        if nxt is not None:
            await orchestrator.activate(db, run, nxt)
            await db.commit()
    out = {"run": await run_out(db, run, next_stimulus=True)}
    out["safety"] = {"tier": 1, "resources": crisis_resources(run.language)} if safety else None
    return out


@router.get("/runs/{run_id}/next")
async def next_step(run_id: uuid.UUID, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    run = await own_run(db, user, run_id, lock=True)
    if run.state != "in_progress":
        return {"run": await run_out(db, run), "safety": None}
    return await _with_next(db, run, run.state)


def _require_active(run: AssessmentRun, t: AssessmentRunTask) -> None:
    if run.state != "in_progress":
        raise HTTPException(409, "Resume the assessment to carry on")
    if t.status != "active":
        raise HTTPException(409, "This step is not the current one")


@router.post("/runs/{run_id}/tasks/{key}/events")
async def task_events(run_id: uuid.UUID, key: str, body: EventsIn, user: User = Depends(consumer_only),
                      db: AsyncSession = Depends(get_db)):
    run = await own_run(db, user, run_id, lock=True)
    t = await _task(db, run, key)
    if t.status == "completed" and body.attempt is not None and body.attempt < t.attempts:
        return await _with_next(db, run, run.state)  # a repeated submit: already scored
    if t.kind in ("questionnaire", "speech_fluency", "speech_semantic", "video_interview"):
        raise HTTPException(422, "This step is completed differently")
    _require_active(run, t)
    try:
        await orchestrator.complete_with_events(db, run, t, body.events)
    except FlowError as e:
        raise _flow(e) from None
    state = await orchestrator.after_task(db, run)
    await db.commit()
    return await _with_next(db, run, state)


@router.post("/runs/{run_id}/tasks/{key}/questionnaire")
async def task_questionnaire(run_id: uuid.UUID, key: str, body: QuestionnaireIn, user: User = Depends(consumer_only),
                             db: AsyncSession = Depends(get_db)):
    run = await own_run(db, user, run_id, lock=True)
    t = await _task(db, run, key)
    if t.kind != "questionnaire":
        raise HTTPException(422, "This step is not a questionnaire")
    if t.status == "completed" and t.result_id == body.result_id:
        return await _with_next(db, run, run.state)
    _require_active(run, t)
    try:
        r = await orchestrator.complete_questionnaire(db, run, t, body.result_id)
    except FlowError as e:
        raise _flow(e) from None
    state = await orchestrator.after_task(db, run)
    await db.commit()
    return await _with_next(db, run, state, safety=r.safety_flag)


@router.post("/runs/{run_id}/tasks/{key}/skip")
async def task_skip(run_id: uuid.UUID, key: str, body: SkipIn, user: User = Depends(consumer_only),
                    db: AsyncSession = Depends(get_db)):
    run = await own_run(db, user, run_id, lock=True)
    t = await _task(db, run, key)
    if run.state != "in_progress":
        raise HTTPException(409, "Resume the assessment to carry on")
    try:
        await orchestrator.skip(db, run, t, body.reason)
    except FlowError as e:
        raise _flow(e) from None
    state = await orchestrator.after_task(db, run)
    await db.commit()
    return await _with_next(db, run, state)


@router.post("/runs/{run_id}/tasks/{key}/retry")
async def task_retry(run_id: uuid.UUID, key: str, user: User = Depends(consumer_only),
                     db: AsyncSession = Depends(get_db)):
    run = await own_run(db, user, run_id, lock=True)
    t = await _task(db, run, key)
    if run.state not in ("in_progress",):
        raise HTTPException(409, "A step can be repeated while the assessment is in progress")
    try:
        await orchestrator.retry(db, run, t)
    except FlowError as e:
        raise _flow(e) from None
    for other in await orchestrator.tasks_of(db, run):
        if other.id != t.id and other.status == "active":
            other.status = "pending"  # the repeated step goes first
    await orchestrator.activate(db, run, t)
    await db.commit()
    return {"run": await run_out(db, run, next_stimulus=True), "safety": None}


@router.post("/runs/{run_id}/tasks/{key}/recording", status_code=202)
async def task_recording(run_id: uuid.UUID, key: str, file: UploadFile = File(...), seconds: float = Form(0),
                         user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    """Multipart: one WAV (speech tasks) or WebM/MP4 (video interview).
    Stored privately, processed in the background, then deleted unless the
    person chose to keep recordings."""
    run = await own_run(db, user, run_id, lock=True)
    t = await _task(db, run, key)
    if t.kind not in ("speech_fluency", "speech_semantic", "video_interview"):
        raise HTTPException(422, "This step does not take a recording")
    _require_active(run, t)
    video = t.kind == "video_interview"
    if not await has_consent(db, user.id, Purpose.audio) or not (run.consents or {}).get("audio"):
        raise HTTPException(403, "Recording your voice needs your permission. You can skip this step instead.")
    if video and (not await has_consent(db, user.id, Purpose.video) or not (run.consents or {}).get("video")):
        raise HTTPException(403, "Video needs its own permission. You can skip this step instead.")
    cap = MAX_VIDEO if video else MAX_AUDIO
    data = await file.read(cap + 1)
    await file.close()
    if len(data) > cap:
        raise HTTPException(413, "That recording is too long.")
    if not data:
        raise HTTPException(422, "The recording is empty. Please try again.")
    # The type is read from the bytes, never trusted from the request.
    ctype = sniff(data)
    if video and ctype not in VIDEO_TYPES:
        raise HTTPException(415, "Please send a WebM or MP4 video.")
    if not video and ctype not in AUDIO_TYPES:
        raise HTTPException(415, "Please send a WAV recording.")
    rec_id = uuid.uuid4()
    try:
        s = await storage.store().put(f"recordings/{user.id}/{rec_id}", data, ctype)
    except storage.StorageError:
        raise HTTPException(503, "We could not save the recording just now. Please try again.") from None
    finally:
        del data
    keep = bool((run.consents or {}).get("keep_recordings"))
    rec = AssessmentRecording(id=rec_id, user_id=user.id, run_id=run.id, task_id=t.id,
                              kind="video" if video else "audio", content_type=ctype, provider=s.provider,
                              storage_key=s.key, resource_type=s.resource_type, fmt=s.fmt, size_bytes=s.size,
                              sha256=s.sha256, seconds=max(0.0, min(seconds, 900.0)), keep=keep)
    db.add(rec)
    t.status, t.attempts = "processing", t.attempts + 1
    await db.flush()
    await processing.enqueue(db, "process_recording", rec.id)
    await audit(db, "assessment.recording_uploaded", actor_id=user.id, actor_role=user.role.value,
                target_type="assessment_recording", target_id=rec.id,
                meta={"kind": rec.kind, "provider": s.provider, "keep": keep})
    state = await orchestrator.after_task(db, run)
    await db.commit()
    return await _with_next(db, run, state)


# ── Report, recordings ──────────────────────────────────────────────────────
@router.get("/runs/{run_id}/report")
async def get_report(run_id: uuid.UUID, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    run = await own_run(db, user, run_id)
    rep = (await db.execute(select(AssessmentReport).where(AssessmentReport.run_id == run.id))).scalars().first()
    if rep is None:
        if run.state == "processing":
            raise HTTPException(409, "Your report is still being prepared")
        raise HTTPException(404, "There is no report for this assessment yet")
    return {"run_id": str(run.id), "state": run.state, "requires_review": rep.requires_review,
            "report": rep.body, "narrative": rep.narrative, "created_at": rep.created_at.isoformat()}


@router.get("/runs/{run_id}/recordings")
async def list_recordings(run_id: uuid.UUID, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    run = await own_run(db, user, run_id)
    rows = (await db.execute(select(AssessmentRecording).where(AssessmentRecording.run_id == run.id))).scalars().all()
    return {"recordings": [
        {"id": str(r.id), "kind": r.kind, "status": r.status, "kept": r.deleted_at is None,
         "keep_until": r.keep_until.isoformat() if r.keep_until else None,
         "deleted_at": r.deleted_at.isoformat() if r.deleted_at else None, "has_transcript": bool(r.transcript)}
        for r in rows]}


async def _delete_recordings(db: AsyncSession, run: AssessmentRun, reason: str) -> int:
    rows = (await db.execute(select(AssessmentRecording).where(
        AssessmentRecording.run_id == run.id, AssessmentRecording.deleted_at.is_(None)))).scalars().all()
    for r in rows:
        try:
            await processing.delete_recording_file(db, r, reason)
        except storage.StorageError:
            raise HTTPException(503, "We could not delete the recording just now. Please try again.") from None
    return len(rows)


@router.delete("/runs/{run_id}/recordings")
async def delete_recordings(run_id: uuid.UUID, user: User = Depends(consumer_only),
                            db: AsyncSession = Depends(get_db)):
    """Deletes every stored recording of this assessment now. Measurements
    already taken stay; a recording still waiting to be processed is
    removed and its step is marked as skipped."""
    run = await own_run(db, user, run_id, lock=True)
    rows = (await db.execute(select(AssessmentRecording).where(AssessmentRecording.run_id == run.id,
                                                               AssessmentRecording.deleted_at.is_(None)))).scalars().all()
    for r in rows:
        if r.status in ("uploaded", "processing"):
            t = await db.get(AssessmentRunTask, r.task_id)
            t.status, t.reason = "skipped", "declined"
    n = await _delete_recordings(db, run, "person")
    await audit(db, "assessment.recordings_deleted_by_person", actor_id=user.id, actor_role=user.role.value,
                target_type="assessment_run", target_id=run.id, meta={"count": n})
    if run.state == "processing":
        await orchestrator.after_task(db, run)
    await db.commit()
    return {"deleted": n}


# ── Stimulus files (signed links, no sign-in header) ───────────────────────
@router.get("/media/{version_id}")
async def stimulus(version_id: uuid.UUID, exp: int, sig: str, db: AsyncSession = Depends(get_db)):
    if not storage.check_link(f"mv:{version_id}", exp, sig):
        raise HTTPException(403, "This link has expired")
    v = await db.get(AssessmentMediaVersion, version_id)
    if v is None:
        raise HTTPException(404, "Not found")
    s = storage.store_for(v.provider)
    url = s.download_url(v.storage_key, resource_type=v.resource_type, fmt=v.fmt, ttl=300)
    if url:
        return RedirectResponse(url, status_code=302)
    data = await s.get(v.storage_key)
    return Response(data, media_type=v.content_type, headers={"Cache-Control": "private, max-age=300"})


# ── Clinician-assisted runs ─────────────────────────────────────────────────
class AssignIn(BaseModel):
    client_id: uuid.UUID
    pathway_id: str = "with_professional"
    task_keys: list[str] = Field(min_length=1, max_length=30)


async def _pro_can_see(db: AsyncSession, pro: User, client_id: uuid.UUID) -> bool:
    from app.modules.care import service as care

    acc = await care.access_for(db, pro.id, client_id)
    return acc.can_see and "screening_results" in acc.categories


@router.post("/pro/runs", status_code=201)
async def assign(body: AssignIn, pro: User = Depends(professional_only), db: AsyncSession = Depends(get_db)):
    if not await _pro_can_see(db, pro, body.client_id):
        raise HTTPException(403, "You can assign assessments only to clients who share screening results with you")
    row = await orchestrator.pathway_row(db, body.pathway_id)
    if row is None or not orchestrator.blueprint_of(row).clinician_assisted:
        raise HTTPException(404, "We could not find this assessment")
    bp = orchestrator.blueprint_of(row)
    unknown = [k for k in body.task_keys if bp.task(k) is None]
    if unknown:
        raise HTTPException(422, f"Unknown steps: {', '.join(unknown)}")
    client = await db.get(User, body.client_id)
    if client is None:
        raise HTTPException(404, "We could not find this client")
    try:
        run = await orchestrator.create_run(db, client.id, row, bp.default_mode, language=language_for(client),
                                            entitlement="clinician", assigned_by=pro.id,
                                            task_filter=list(body.task_keys))
        await orchestrator.check_eligibility(db, run, adult=client.status == AccountStatus.active)
    except FlowError as e:
        raise _flow(e) from None
    await audit(db, "assessment.run_assigned", actor_id=pro.id, actor_role=pro.role.value,
                target_type="assessment_run", target_id=run.id, meta={"client_id": str(client.id)})
    await db.commit()
    return {"id": str(run.id), "state": run.state}


@router.get("/pro/runs")
async def pro_runs(client_id: uuid.UUID, pro: User = Depends(professional_only), db: AsyncSession = Depends(get_db)):
    if not await _pro_can_see(db, pro, client_id):
        raise HTTPException(403, "This client is not sharing screening results with you")
    rows = (await db.execute(select(AssessmentRun).where(AssessmentRun.user_id == client_id,
                                                         AssessmentRun.assigned_by == pro.id)
                             .order_by(AssessmentRun.created_at.desc()))).scalars().all()
    return {"runs": [{"id": str(r.id), "state": r.state, "pathway_id": r.pathway_id, "created_at": r.created_at.isoformat(),
                      "completed_at": r.completed_at.isoformat() if r.completed_at else None,
                      "reviewed": r.reviewed_at is not None} for r in rows]}


async def _pro_run(db: AsyncSession, pro: User, run_id: uuid.UUID) -> AssessmentRun:
    run = await db.get(AssessmentRun, run_id)
    if run is None or run.assigned_by != pro.id or not await _pro_can_see(db, pro, run.user_id):
        raise HTTPException(404, "We could not find this assessment")
    return run


@router.get("/pro/runs/{run_id}/report")
async def pro_report(run_id: uuid.UUID, pro: User = Depends(professional_only), db: AsyncSession = Depends(get_db)):
    run = await _pro_run(db, pro, run_id)
    rep = (await db.execute(select(AssessmentReport).where(AssessmentReport.run_id == run.id))).scalars().first()
    if rep is None:
        raise HTTPException(404, "There is no report yet")
    await audit(db, "assessment.report_read", actor_id=pro.id, actor_role=pro.role.value,
                target_type="assessment_run", target_id=run.id)
    await db.commit()
    return {"run_id": str(run.id), "state": run.state, "report": rep.body, "requires_review": rep.requires_review,
            "reviewed_at": run.reviewed_at.isoformat() if run.reviewed_at else None}


@router.post("/pro/runs/{run_id}/review")
async def pro_review(run_id: uuid.UUID, pro: User = Depends(professional_only), db: AsyncSession = Depends(get_db)):
    """Marks the report as reviewed (notes belong in the care record)."""
    run = await _pro_run(db, pro, run_id)
    if run.state != "requires_clinical_review":
        raise HTTPException(409, "This assessment is not waiting for a review")
    run.reviewed_by, run.reviewed_at = pro.id, utcnow()
    await orchestrator.move(db, run, "completed")
    await audit(db, "assessment.run_reviewed", actor_id=pro.id, actor_role=pro.role.value,
                target_type="assessment_run", target_id=run.id)
    await db.commit()
    return {"id": str(run.id), "state": run.state}

