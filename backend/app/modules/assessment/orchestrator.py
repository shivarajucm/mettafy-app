"""The assessment orchestrator: runs one pathway version for one person.

The server is authoritative: it creates the tasks, decides the order,
generates every stimulus, applies the rules and scores. The app asks for the
next task, shows it and sends back what happened.

State machine (docs/ASSESSMENT_ENGINE.md):

    created → eligibility_check → consent_pending → ready → in_progress ⇄ paused
    in_progress → processing → quality_review → completed | requires_clinical_review
    any open state → cancelled;  processing → failed (nothing could be processed)

Core decisions are not configurable and are logged under rule ids
"core.*" (version CORE_VERSION): a modality that is unavailable or declined
is skipped and marked unavailable, an instrument that is not released is
unavailable, a stimulus set without approved media is unavailable, a task
whose data quality is low is offered one retry. A safety response is handled
on the very call that reports it (see router) and never waits for the rest."""

import uuid
from datetime import timedelta

from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.db import utcnow

from . import media, pathways, registry, rules, stimuli, task_scoring, wording
from .engine_models import (
    AssessmentDecision,
    AssessmentMediaUsage,
    AssessmentPathway,
    AssessmentRun,
    AssessmentRunTask,
)
from .models import AssessmentResult

CORE_VERSION = "core-1"
STATES = ("created", "eligibility_check", "consent_pending", "ready", "in_progress", "paused", "processing",
          "quality_review", "completed", "requires_clinical_review", "cancelled", "failed")
OPEN = ("created", "eligibility_check", "consent_pending", "ready", "in_progress", "paused")
FINISHED = ("completed", "requires_clinical_review", "cancelled", "failed")
TRANSITIONS: dict[str, set[str]] = {
    "created": {"eligibility_check", "cancelled"},
    "eligibility_check": {"consent_pending", "cancelled", "failed"},
    "consent_pending": {"ready", "cancelled"},
    "ready": {"in_progress", "cancelled"},
    "in_progress": {"paused", "processing", "quality_review", "cancelled"},
    "paused": {"in_progress", "cancelled"},
    "processing": {"quality_review", "failed"},
    "quality_review": {"completed", "requires_clinical_review"},
    "requires_clinical_review": {"completed"},
    "completed": set(),
    "cancelled": set(),
    "failed": set(),
}
DONE_TASK = ("completed", "skipped", "unavailable", "failed")
MAX_ATTEMPTS = 2
RUN_TTL = timedelta(days=14)  # an open run untouched this long is cancelled


class FlowError(ValueError):
    """A request that does not fit the run's state. Message is shown as is."""

    def __init__(self, message: str, status: int = 409):
        super().__init__(message)
        self.status = status


# ── Pathway versions ────────────────────────────────────────────────────────
async def ensure_pathways(db: AsyncSession) -> None:
    """Built-in blueprints become draft rows; a changed built-in draft is
    updated in place (drafts are mutable). Published versions never change:
    a changed built-in with the same version as a published row is ignored
    (bump its version)."""
    rows = (await db.execute(select(AssessmentPathway))).scalars().all()
    by = {(r.pathway_id, r.version): r for r in rows}
    for bp in pathways.builtin():
        data = bp.model_dump(mode="json")
        cs = pathways.checksum(data)
        row = by.get((bp.id, bp.version))
        if row is None:
            db.add(AssessmentPathway(pathway_id=bp.id, version=bp.version, status="draft", blueprint=data,
                                     checksum=cs, origin="builtin"))
        elif row.status == "draft" and row.origin == "builtin" and row.checksum != cs:
            row.blueprint, row.checksum = data, cs
            row.clinical_approved_by = row.clinical_approved_at = None  # changed: needs review again
    await db.flush()


async def offered_pathways(db: AsyncSession) -> list[AssessmentPathway]:
    """Published versions; outside production also the newest draft of a
    pathway that has no published version (marked as draft in the API)."""
    rows = (await db.execute(select(AssessmentPathway).where(AssessmentPathway.status.in_(("published", "draft")))
                             .order_by(AssessmentPathway.created_at))).scalars().all()
    published = {r.pathway_id: r for r in rows if r.status == "published"}
    if wording.gate_enabled():
        return list(published.values())
    drafts: dict[str, AssessmentPathway] = {}
    for r in rows:
        if r.status == "draft" and r.pathway_id not in published:
            drafts[r.pathway_id] = r  # newest wins (ordered by created_at)
    out = list(published.values()) + list(drafts.values())
    order = [b["id"] for b in pathways.BUILTIN]
    return sorted(out, key=lambda r: (order.index(r.pathway_id) if r.pathway_id in order else 99, r.pathway_id))


async def pathway_row(db: AsyncSession, pathway_id: str) -> AssessmentPathway | None:
    for r in await offered_pathways(db):
        if r.pathway_id == pathway_id:
            return r
    return None


def blueprint_of(row: AssessmentPathway) -> pathways.Blueprint:
    return pathways.parse(row.blueprint)


# ── Runs ────────────────────────────────────────────────────────────────────
async def decide(db: AsyncSession, run: AssessmentRun, rule_id: str, action: str, *, task_key: str | None = None,
                 inputs: dict | None = None, version: str | None = None) -> None:
    db.add(AssessmentDecision(run_id=run.id, rule_id=rule_id, rules_version=version or run.rules_version,
                              task_key=task_key, action=action, inputs=inputs or {}))


async def move(db: AsyncSession, run: AssessmentRun, to: str) -> None:
    if to == run.state:
        return
    if to not in TRANSITIONS.get(run.state, set()):
        raise FlowError(f"This assessment cannot go from {run.state} to {to}")
    await decide(db, run, "core.state", "state", inputs={"from": run.state, "to": to}, version=CORE_VERSION)
    run.state = to
    run.last_activity_at = utcnow()
    if to == "paused":
        run.paused_at = utcnow()
    if to in FINISHED:
        run.completed_at = utcnow()
        run.current_task = None


async def tasks_of(db: AsyncSession, run: AssessmentRun) -> list[AssessmentRunTask]:
    return list((await db.execute(select(AssessmentRunTask).where(AssessmentRunTask.run_id == run.id)
                                  .order_by(AssessmentRunTask.position))).scalars().all())


async def create_run(db: AsyncSession, user_id: uuid.UUID, row: AssessmentPathway, mode: str, *,
                     language: str, entitlement: str = "free", assigned_by: uuid.UUID | None = None,
                     task_filter: list[str] | None = None) -> AssessmentRun:
    bp = blueprint_of(row)
    if mode not in bp.modes:
        raise FlowError(f"This assessment is offered as: {', '.join(bp.modes)}", 422)
    run = AssessmentRun(user_id=user_id, pathway_id=bp.id, pathway_version=bp.version, pathway_row_id=row.id,
                        mode=mode, state="created", rules_version=bp.rules_version, language=language,
                        consents={}, modalities={}, device={}, entitlement=entitlement, assigned_by=assigned_by,
                        task_filter=task_filter, last_activity_at=utcnow())
    db.add(run)
    await db.flush()
    pos = 0
    for stage in bp.stages:
        for t in stage.tasks:
            if mode not in t.modes:
                continue
            if task_filter is not None and t.key not in task_filter and t.kind != "self_report":
                continue
            status, reason = ("skipped", "not_triggered") if t.conditional else ("pending", None)
            db.add(AssessmentRunTask(run_id=run.id, task_key=t.key, kind=t.kind, modality=t.modality, layer=t.layer,
                                     stage=stage.key, position=pos, required=t.required and not t.conditional,
                                     status=status, reason=reason, instrument_id=t.instrument_id))
            pos += 1
    await db.flush()
    await move(db, run, "eligibility_check")
    return run


async def check_eligibility(db: AsyncSession, run: AssessmentRun, *, adult: bool) -> None:
    """Accounts are adults-only (enforced at sign-up), so eligibility here is
    the pathway's own conditions; a failure ends the run."""
    bp = await _bp(db, run)
    if not adult or bp.min_age > 18:
        await decide(db, run, "core.eligibility", "state", inputs={"eligible": False}, version=CORE_VERSION)
        await move(db, run, "failed")
        raise FlowError("This assessment is for adults aged 18 and over.", 403)
    await decide(db, run, "core.eligibility", "state", inputs={"eligible": True}, version=CORE_VERSION)
    await move(db, run, "consent_pending")


async def _bp(db: AsyncSession, run: AssessmentRun) -> pathways.Blueprint:
    row = await db.get(AssessmentPathway, run.pathway_row_id)
    return blueprint_of(row)


async def give_consent(db: AsyncSession, run: AssessmentRun, c: dict) -> None:
    if run.state != "consent_pending":
        raise FlowError("Consent was already given for this assessment")
    if not (c.get("screening_ack") and c.get("processing")):
        raise FlowError("Tick the first two boxes to continue", 422)
    run.consents = {"screening_ack": True, "processing": True, "audio": bool(c.get("audio")),
                    "video": bool(c.get("video")), "keep_recordings": bool(c.get("keep_recordings")),
                    "share": bool(c.get("share")), "at": utcnow().isoformat()}
    await move(db, run, "ready")


async def set_readiness(db: AsyncSession, run: AssessmentRun, modalities: dict, device: dict) -> None:
    if run.state not in ("ready", "in_progress", "paused"):
        raise FlowError("Device checks happen before you start")
    clean = {}
    for k in ("microphone", "camera", "speaker"):
        v = modalities.get(k, "unknown")
        clean[k] = v if v in rules.MODALITY_STATES else "unknown"
    run.modalities = clean
    keep = ("platform", "input", "browser", "screen_w", "screen_h", "pixel_ratio", "tap_latency_ms",
            "refresh_hz", "os")
    run.device = {k: device[k] for k in keep if k in device and isinstance(device[k], (str, int, float))}
    run.device["class"] = task_scoring.device_class(run.device)


async def start(db: AsyncSession, run: AssessmentRun, *, now=None) -> None:
    if run.state == "paused":
        await move(db, run, "in_progress")
    elif run.state == "ready":
        await move(db, run, "in_progress")
        run.started_at = now or utcnow()
    else:
        raise FlowError("This assessment cannot be started now")
    await apply_rules(db, run)


# ── Rules ───────────────────────────────────────────────────────────────────
async def facts(db: AsyncSession, run: AssessmentRun, tasks: list[AssessmentRunTask]) -> rules.Facts:
    f = rules.Facts(mode=run.mode, safety=run.safety_flag, modalities=dict(run.modalities or {}),
                    consents={k: bool(v) for k, v in (run.consents or {}).items() if isinstance(v, bool)})
    ids = [t.result_id for t in tasks if t.result_id]
    res = {}
    if ids:
        res = {r.id: r for r in (await db.execute(select(AssessmentResult)
                                                   .where(AssessmentResult.id.in_(ids)))).scalars().all()}
    for t in tasks:
        f.task_status[t.task_key] = t.status
        if t.quality and t.quality.get("ok") is False:
            f.task_quality_low.add(t.task_key)
        r = res.get(t.result_id) if t.result_id else None
        if r is not None:
            f.results[t.task_key] = {"band": r.band, "domains": {d["name"]: d.get("band") for d in r.domains or []}}
            if r.safety_flag:
                f.safety = True
    return f


async def _applied(db: AsyncSession, run: AssessmentRun) -> set[tuple[str, str | None]]:
    rows = (await db.execute(select(AssessmentDecision.rule_id, AssessmentDecision.task_key)
                             .where(AssessmentDecision.run_id == run.id))).all()
    return {(r, k) for r, k in rows}


async def apply_rules(db: AsyncSession, run: AssessmentRun) -> None:
    """Core availability checks, then the blueprint's rules. Each decision
    is recorded once per run and task."""
    bp = await _bp(db, run)
    tasks = await tasks_of(db, run)
    done = await _applied(db, run)
    for t in tasks:
        if t.status != "pending":
            continue
        reason = await _unavailable_reason(db, run, t, bp)
        if reason:
            t.status = "unavailable" if reason not in ("declined_audio", "declined_video") else "skipped"
            t.reason = reason
            await decide(db, run, f"core.{reason}", "skip", task_key=t.task_key, version=CORE_VERSION,
                         inputs={"modalities": run.modalities, "kind": t.kind})
    f = await facts(db, run, tasks)
    if f.safety and not run.safety_flag:
        run.safety_flag = True
    by_key = {t.task_key: t for t in tasks}
    for r in rules.evaluate(bp.rules, f):
        key = (r.id, r.then.task)
        if key in done:
            continue
        t = by_key.get(r.then.task) if r.then.task else None
        changed = False
        if r.then.action == "include" and t is not None and t.status == "skipped" and t.reason == "not_triggered":
            t.status, t.reason = "pending", None
            reason = await _unavailable_reason(db, run, t, bp)
            if reason:
                t.status, t.reason = "unavailable", reason
            changed = True
        elif r.then.action == "skip" and t is not None and t.status == "pending":
            t.status, t.reason = "skipped", (r.then.reason or "rule")
            changed = True
        elif r.then.action == "offer_retry" and t is not None and t.status in ("completed", "failed"):
            t.quality = {**(t.quality or {}), "retry_available": t.attempts < MAX_ATTEMPTS}
            changed = True
        elif r.then.action == "require_review":
            run.review_required = True
            changed = True
        if changed:
            await decide(db, run, r.id, r.then.action, task_key=r.then.task,
                         inputs={"condition": r.when, "mode": run.mode})
    await db.flush()


async def _unavailable_reason(db: AsyncSession, run: AssessmentRun, t: AssessmentRunTask,
                              bp: pathways.Blueprint) -> str | None:
    spec = bp.task(t.task_key)
    if t.kind == "questionnaire":
        ins = registry.get(t.instrument_id)
        if ins is None or not wording.offered(ins) or ins.locked:
            return "instrument_not_released"
    for need in pathways.KIND_NEEDS.get(t.kind, ()):
        state = (run.modalities or {}).get(need, "unknown")
        if state in ("denied", "unsupported", "declined"):
            return f"{need}_{state}"
    purpose = pathways.KIND_CONSENT.get(t.kind)
    if purpose and not (run.consents or {}).get(purpose):
        return f"declined_{purpose}"
    if spec and spec.media is not None:
        c = await media.published_collection(db, spec.media.collection, spec.media.version)
        if c is None or not c.items:
            return "no_approved_media"
    return None


# ── Tasks ───────────────────────────────────────────────────────────────────
async def next_task(db: AsyncSession, run: AssessmentRun) -> AssessmentRunTask | None:
    for t in await tasks_of(db, run):
        if t.status in ("pending", "active"):
            return t
    return None


async def activate(db: AsyncSession, run: AssessmentRun, t: AssessmentRunTask) -> None:
    """Generates (once per attempt) and stores exactly what the task shows."""
    if t.status == "active" and t.stimulus:
        return
    bp = await _bp(db, run)
    spec = bp.task(t.task_key)
    p = spec.params if spec else {}
    seed = stimuli.seed_for(str(run.id), t.task_key, t.attempts)
    stim: dict = {"generator": stimuli.GENERATOR_VERSION, "seed": seed, "attempt": t.attempts}
    if t.kind == "visual_attention":
        stim |= stimuli.visual_attention(seed, p)
    elif t.kind == "visual_memory":
        stim |= stimuli.visual_memory(seed, p)
    elif t.kind == "pattern_recognition":
        stim |= stimuli.pattern_recognition(seed, p)
    elif t.kind == "task_switching":
        stim |= stimuli.task_switching(seed, p)
    elif t.kind in ("auditory_attention", "emotion_recognition"):
        c = await media.published_collection(db, spec.media.collection, spec.media.version)
        items = await media.collection_items(db, c)
        stim["collection"] = {"key": c.key, "version": c.version}
        if t.kind == "auditory_attention":
            roles = {"target": [i["version_id"] for i in items if i["role"] == "target"],
                     "standard": [i["version_id"] for i in items if i["role"] != "target"]}
            stim |= stimuli.auditory_attention(seed, p, roles)
        else:
            stim |= stimuli.emotion_recognition(seed, p, [i for i in items if i["label"]])
        for i in items:
            db.add(AssessmentMediaUsage(task_id=t.id, version_id=uuid.UUID(i["version_id"]),
                                        collection_key=c.key, collection_version=c.version))
    elif t.kind in ("speech_fluency", "speech_semantic"):
        stim |= stimuli.speech(seed, p)
    elif t.kind == "video_interview":
        stim |= stimuli.interview(seed, p)
    elif t.kind == "self_report":
        stim |= {"items": p.get("items", []), "version": p.get("version", "1")}
    t.stimulus = stim
    t.status = "active"
    t.started_at = utcnow()
    run.current_task = t.task_key
    run.last_activity_at = utcnow()


def _media_links(stim: dict) -> dict:
    """Swaps media version ids for signed, expiring links."""
    out = dict(stim)
    for k in ("trials", "practice"):
        if k in out:
            out[k] = [dict(x, media_url=media.media_link(x["media"])) if "media" in x else x for x in out[k]]
    return out


def task_out(t: AssessmentRunTask, bp: pathways.Blueprint | None = None, *, with_stimulus: bool = False) -> dict:
    spec = bp.task(t.task_key) if bp else None
    stage = bp.stage_of(t.task_key) if bp else None
    d = {"key": t.task_key, "kind": t.kind, "modality": t.modality, "layer": t.layer, "stage": t.stage,
         "stage_title": stage.title if stage else None, "position": t.position, "required": t.required,
         "status": t.status, "reason": t.reason, "attempts": t.attempts, "instrument_id": t.instrument_id,
         "result_id": str(t.result_id) if t.result_id else None,
         "title": spec.title if spec else t.task_key, "why": spec.why if spec else "",
         "minutes": spec.minutes if spec else None, "declinable": bool(spec and spec.declinable),
         "retry_available": bool((t.quality or {}).get("retry_available")),
         "quality": {k: v for k, v in (t.quality or {}).items() if k in ("ok", "issues")} or None}
    if with_stimulus and t.stimulus:
        d["stimulus"] = _media_links(stimuli.public(t.kind, t.stimulus))
    return d


async def complete_with_events(db: AsyncSession, run: AssessmentRun, t: AssessmentRunTask, events: list) -> None:
    bp = await _bp(db, run)
    spec = bp.task(t.task_key)
    try:
        metrics, quality = task_scoring.score_task(t.kind, t.stimulus or {}, spec.params if spec else {}, events)
    except task_scoring.TaskError as e:
        raise FlowError(str(e), 422) from None
    t.events = events[: task_scoring.MAX_EVENTS]
    t.metrics = metrics | {"device_class": (run.device or {}).get("class")}
    t.scoring_version = task_scoring.SCORING_VERSION
    t.attempts += 1
    if not quality["ok"] and t.attempts < MAX_ATTEMPTS:
        quality["retry_available"] = True
        await decide(db, run, "core.retry_on_quality", "offer_retry", task_key=t.task_key, version=CORE_VERSION,
                     inputs={"issues": quality["issues"], "attempt": t.attempts})
    t.quality = quality
    t.status = "completed"
    t.completed_at = utcnow()
    await apply_rules(db, run)


async def complete_questionnaire(db: AsyncSession, run: AssessmentRun, t: AssessmentRunTask,
                                 result_id: uuid.UUID) -> AssessmentResult:
    r = await db.get(AssessmentResult, result_id)
    if r is None or r.user_id != run.user_id or r.instrument_id != t.instrument_id:
        raise FlowError("That result does not belong to this step", 422)
    if t.started_at and r.completed_at < t.started_at - timedelta(seconds=5):
        raise FlowError("That result is from before this step started", 422)
    t.result_id = r.id
    t.metrics = {"outcome": r.outcome, "band": r.band, "reported": r.reported, "review": r.review_recommended}
    t.quality = {"ok": True, "issues": []}
    t.scoring_version = r.scoring_version
    t.status = "completed"
    t.attempts += 1
    t.completed_at = utcnow()
    if r.safety_flag:
        run.safety_flag = True
    await apply_rules(db, run)
    return r


async def retry(db: AsyncSession, run: AssessmentRun, t: AssessmentRunTask) -> None:
    if t.kind == "questionnaire":
        raise FlowError("Questionnaires are not repeated within one assessment", 422)
    if t.attempts >= MAX_ATTEMPTS or t.status not in ("completed", "failed"):
        raise FlowError("This step cannot be repeated now", 422)
    if t.result_id is not None:
        raise FlowError("This step cannot be repeated", 422)
    t.status, t.stimulus, t.metrics, t.events, t.quality = "pending", {}, {}, [], {}
    await decide(db, run, "core.retry", "retry", task_key=t.task_key, version=CORE_VERSION,
                 inputs={"attempt": t.attempts})


async def skip(db: AsyncSession, run: AssessmentRun, t: AssessmentRunTask, reason: str) -> None:
    if t.status not in ("pending", "active"):
        raise FlowError("This step is already done")
    reason = reason if reason in ("declined", "not_now", "could_not_do", "technical_problem") else "declined"
    t.status, t.reason = "skipped", reason
    t.completed_at = utcnow()
    await decide(db, run, "core.person_skipped", "skip", task_key=t.task_key, version=CORE_VERSION,
                 inputs={"reason": reason, "required": t.required})
    await apply_rules(db, run)


async def after_task(db: AsyncSession, run: AssessmentRun) -> str:
    """Moves on: the next task, or processing/finishing. Returns the state."""
    nxt = await next_task(db, run)
    if nxt is not None:
        run.current_task = nxt.task_key
        return run.state
    tasks = await tasks_of(db, run)
    if run.state == "in_progress":
        if any(t.status == "processing" for t in tasks):
            await move(db, run, "processing")
            return run.state
        await move(db, run, "quality_review")
    if run.state == "processing" and not any(t.status == "processing" for t in tasks):
        await move(db, run, "quality_review")
    if run.state == "quality_review":
        from . import report

        await report.build(db, run, tasks)
        review = run.review_required or (run.assigned_by is not None and run.reviewed_at is None)
        await move(db, run, "requires_clinical_review" if review else "completed")
    return run.state
