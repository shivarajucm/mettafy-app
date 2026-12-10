"""/assessment/admin/…: pathway versions and clinical governance, the media
library, analytics and the licensing register. Admin accounts only; clinical
approval additionally needs an active reviewer record (a named, qualified
person), and publishing needs that approval first. No member data leaves
here except counts."""

import uuid
from datetime import timedelta

from fastapi import APIRouter, Depends, File, Form, HTTPException, UploadFile
from pydantic import BaseModel, Field, ValidationError
from sqlalchemy import func, select
from sqlalchemy.exc import IntegrityError
from sqlalchemy.ext.asyncio import AsyncSession

from app.core import storage
from app.core.audit import audit
from app.core.db import get_db, utcnow
from app.core.deps import admin_only
from app.modules.identity.models import Role, User

from . import media, orchestrator, pathways, registry, wording
from .engine_models import (
    AssessmentJob,
    AssessmentMediaAsset,
    AssessmentMediaCollection,
    AssessmentMediaUsage,
    AssessmentMediaVersion,
    AssessmentPathway,
    AssessmentReviewer,
    AssessmentRun,
    AssessmentRunTask,
)

router = APIRouter(prefix="/admin")


async def _reviewer(db: AsyncSession, user: User) -> AssessmentReviewer:
    r = (await db.execute(select(AssessmentReviewer).where(AssessmentReviewer.user_id == user.id,
                                                           AssessmentReviewer.active.is_(True)))).scalars().first()
    if r is None:
        raise HTTPException(403, "Only a named clinical reviewer can approve clinical content")
    return r


async def _log(db: AsyncSession, admin: User, action: str, target_type: str, target_id, **meta) -> None:
    await audit(db, action, actor_id=admin.id, actor_role=admin.role.value, target_type=target_type,
                target_id=target_id, meta=meta)


# ── Reviewers ───────────────────────────────────────────────────────────────
class ReviewerIn(BaseModel):
    user_id: uuid.UUID
    display_name: str = Field(min_length=3, max_length=200)
    qualification: str = Field(min_length=2, max_length=200)


@router.get("/reviewers")
async def reviewers(_: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    rows = (await db.execute(select(AssessmentReviewer).order_by(AssessmentReviewer.created_at))).scalars().all()
    return {"reviewers": [{"id": str(r.id), "user_id": str(r.user_id), "display_name": r.display_name,
                           "qualification": r.qualification, "active": r.active} for r in rows]}


@router.post("/reviewers", status_code=201)
async def add_reviewer(body: ReviewerIn, admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    u = await db.get(User, body.user_id)
    if u is None or u.role != Role.admin:
        raise HTTPException(422, "A clinical reviewer needs a staff (admin) account")
    r = (await db.execute(select(AssessmentReviewer).where(AssessmentReviewer.user_id == u.id))).scalars().first()
    if r is None:
        r = AssessmentReviewer(user_id=u.id, display_name=body.display_name, qualification=body.qualification,
                               granted_by=admin.id)
        db.add(r)
    else:
        r.display_name, r.qualification, r.active, r.granted_by = body.display_name, body.qualification, True, admin.id
    await db.flush()
    await _log(db, admin, "assessment.reviewer_granted", "user", u.id)
    await db.commit()
    return {"id": str(r.id)}


@router.delete("/reviewers/{reviewer_id}")
async def remove_reviewer(reviewer_id: uuid.UUID, admin: User = Depends(admin_only),
                          db: AsyncSession = Depends(get_db)):
    r = await db.get(AssessmentReviewer, reviewer_id)
    if r is None:
        raise HTTPException(404, "Not found")
    r.active = False
    await _log(db, admin, "assessment.reviewer_revoked", "user", r.user_id)
    await db.commit()
    return {"ok": True}


# ── Pathways ────────────────────────────────────────────────────────────────
def _pathway_admin(row: AssessmentPathway) -> dict:
    bp = orchestrator.blueprint_of(row)
    blockers = []
    for t in bp.tasks():
        if t.kind == "questionnaire":
            ins = registry.get(t.instrument_id)
            if ins and not wording.offered(ins):
                blockers.append(f"instrument_not_released:{ins.id}")
    return {"row_id": str(row.id), "id": row.pathway_id, "version": row.version, "status": row.status,
            "origin": row.origin, "name": bp.name, "checksum": row.checksum,
            "clinical_approved_by": row.clinical_approved_by,
            "clinical_approved_at": row.clinical_approved_at.isoformat() if row.clinical_approved_at else None,
            "clinical_notes": row.clinical_notes,
            "published_at": row.published_at.isoformat() if row.published_at else None,
            "minutes": {m: bp.minutes(m) for m in bp.modes}, "access": bp.access,
            "task_count": len(bp.tasks()), "rule_count": len(bp.rules), "instrument_blockers": blockers,
            "blueprint": row.blueprint}


@router.get("/pathways")
async def admin_pathways(_: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    rows = (await db.execute(select(AssessmentPathway).order_by(AssessmentPathway.pathway_id,
                                                                AssessmentPathway.created_at))).scalars().all()
    return {"pathways": [_pathway_admin(r) for r in rows], "gate_enabled": wording.gate_enabled(),
            "kinds": sorted(pathways.KINDS)}


class PathwayIn(BaseModel):
    blueprint: dict


@router.post("/pathways", status_code=201)
async def new_pathway_version(body: PathwayIn, admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    """A new draft version from blueprint JSON (validated). Versions are
    never edited after publishing: send a new version number."""
    try:
        bp = pathways.parse(body.blueprint)
    except ValidationError as e:
        raise HTTPException(422, "; ".join(f"{'.'.join(map(str, x['loc']))}: {x['msg']}" for x in e.errors()[:8])) from None
    data = bp.model_dump(mode="json")
    row = AssessmentPathway(pathway_id=bp.id, version=bp.version, status="draft", blueprint=data,
                            checksum=pathways.checksum(data), origin="admin")
    db.add(row)
    try:
        await db.flush()
    except IntegrityError:
        raise HTTPException(409, f"Version {bp.version} of {bp.id} already exists") from None
    await _log(db, admin, "assessment.pathway_drafted", "assessment_pathway", row.id, pathway_id=bp.id,
               version=bp.version)
    await db.commit()
    return _pathway_admin(row)


class ApproveIn(BaseModel):
    notes: str = Field(default="", max_length=2000)


@router.post("/pathways/{row_id}/approve")
async def approve_pathway(row_id: uuid.UUID, body: ApproveIn, admin: User = Depends(admin_only),
                          db: AsyncSession = Depends(get_db)):
    rev = await _reviewer(db, admin)
    row = await db.get(AssessmentPathway, row_id)
    if row is None or row.status != "draft":
        raise HTTPException(409, "Only a draft can be approved")
    row.clinical_approved_by = f"{rev.display_name}, {rev.qualification}"
    row.clinical_approved_at = utcnow()
    row.clinical_notes = body.notes
    await _log(db, admin, "assessment.pathway_clinically_approved", "assessment_pathway", row.id,
               pathway_id=row.pathway_id, version=row.version, checksum=row.checksum)
    await db.commit()
    return _pathway_admin(row)


@router.post("/pathways/{row_id}/publish")
async def publish_pathway(row_id: uuid.UUID, admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    row = await db.get(AssessmentPathway, row_id)
    if row is None or row.status != "draft":
        raise HTTPException(409, "Only a draft can be published")
    if not row.clinical_approved_at:
        raise HTTPException(409, "A clinical reviewer must approve this version first")
    if row.checksum != pathways.checksum(row.blueprint):
        raise HTTPException(409, "This version changed after approval; it needs approving again")
    current = (await db.execute(select(AssessmentPathway).where(AssessmentPathway.pathway_id == row.pathway_id,
                                                                AssessmentPathway.status == "published"))
               ).scalars().first()
    if current is not None:
        current.status, current.retired_at = "retired", utcnow()
        await db.flush()
    row.status, row.published_by, row.published_at = "published", admin.id, utcnow()
    await _log(db, admin, "assessment.pathway_published", "assessment_pathway", row.id, pathway_id=row.pathway_id,
               version=row.version, replaced=str(current.id) if current else None)
    await db.commit()
    return _pathway_admin(row)


@router.post("/pathways/{row_id}/retire")
async def retire_pathway(row_id: uuid.UUID, admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    row = await db.get(AssessmentPathway, row_id)
    if row is None or row.status == "retired":
        raise HTTPException(409, "Not found or already retired")
    row.status, row.retired_at = "retired", utcnow()
    await _log(db, admin, "assessment.pathway_retired", "assessment_pathway", row.id, pathway_id=row.pathway_id,
               version=row.version)
    await db.commit()
    return _pathway_admin(row)


# ── Media library ───────────────────────────────────────────────────────────
class AssetIn(BaseModel):
    key: str = Field(pattern=r"^[a-z0-9][a-z0-9-]{1,79}$")
    name: str = Field(min_length=2, max_length=200)
    category: str
    media_type: str
    language: str | None = Field(default=None, max_length=10)
    source_kind: str = Field(pattern=r"^(original|licensed|synthetic)$")
    source_name: str = Field(min_length=2, max_length=200)
    source_url: str = Field(default="", max_length=500)
    licence_type: str = Field(min_length=2, max_length=120)
    commercial_use: bool = False
    redistribution: bool = False
    derivatives: bool = False
    attribution: str = Field(default="", max_length=2000)
    consent_reference: str = Field(default="", max_length=200)
    restrictions: str = Field(default="", max_length=2000)
    meta: dict = Field(default_factory=dict)


def _asset_out(a: AssessmentMediaAsset, versions: list[AssessmentMediaVersion] | None = None) -> dict:
    d = {k: getattr(a, k) for k in ("key", "name", "category", "media_type", "language", "source_kind", "source_name",
                                    "source_url", "licence_type", "commercial_use", "redistribution", "derivatives",
                                    "attribution", "consent_reference", "restrictions", "status", "meta",
                                    "licence_cleared_by")}
    d.update({"id": str(a.id), "approved_at": a.approved_at.isoformat() if a.approved_at else None,
              "licence_cleared_at": a.licence_cleared_at.isoformat() if a.licence_cleared_at else None,
              "blockers": media.approval_blockers(a), "created_at": a.created_at.isoformat()})
    if versions is not None:
        d["versions"] = [{"id": str(v.id), "version": v.version, "content_type": v.content_type, "size": v.size_bytes,
                          "sha256": v.sha256, "provider": v.provider, "notes": v.notes,
                          "created_at": v.created_at.isoformat(), "preview": media.media_link(v.id, 600)}
                         for v in versions]
    return d


@router.get("/media")
async def list_media(category: str | None = None, status: str | None = None, _: User = Depends(admin_only),
                     db: AsyncSession = Depends(get_db)):
    q = select(AssessmentMediaAsset).order_by(AssessmentMediaAsset.created_at.desc())
    if category:
        q = q.where(AssessmentMediaAsset.category == category)
    if status:
        q = q.where(AssessmentMediaAsset.status == status)
    rows = (await db.execute(q)).scalars().all()
    return {"assets": [_asset_out(a) for a in rows], "categories": list(media.CATEGORIES),
            "media_types": list(media.MEDIA_TYPES), "storage": storage.store().name}


@router.post("/media", status_code=201)
async def create_asset(body: AssetIn, admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    if body.category not in media.CATEGORIES or body.media_type not in media.MEDIA_TYPES:
        raise HTTPException(422, "Unknown category or media type")
    a = AssessmentMediaAsset(**body.model_dump(), status="draft")
    db.add(a)
    try:
        await db.flush()
    except IntegrityError:
        raise HTTPException(409, "An asset with this key already exists") from None
    await _log(db, admin, "assessment.media_created", "assessment_media", a.id, key=a.key, source_kind=a.source_kind)
    await db.commit()
    return _asset_out(a, [])


async def _asset(db: AsyncSession, asset_id: uuid.UUID) -> AssessmentMediaAsset:
    a = await db.get(AssessmentMediaAsset, asset_id)
    if a is None:
        raise HTTPException(404, "Not found")
    return a


async def _versions(db: AsyncSession, a: AssessmentMediaAsset) -> list[AssessmentMediaVersion]:
    return list((await db.execute(select(AssessmentMediaVersion).where(AssessmentMediaVersion.asset_id == a.id)
                                  .order_by(AssessmentMediaVersion.version))).scalars().all())


@router.get("/media/{asset_id}")
async def get_asset(asset_id: uuid.UUID, _: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    a = await _asset(db, asset_id)
    return _asset_out(a, await _versions(db, a))


@router.post("/media/{asset_id}/versions", status_code=201)
async def upload_version(asset_id: uuid.UUID, file: UploadFile = File(...), notes: str = Form(""),
                         admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    a = await _asset(db, asset_id)
    if a.status in ("retired", "rejected"):
        raise HTTPException(409, "This asset is no longer in use")
    data = await file.read(media.MAX_BYTES.get(a.media_type, 1 << 20) + 1)
    await file.close()
    try:
        v = await media.add_version(db, a, data, (file.content_type or "").split(";")[0].strip().lower(), admin.id,
                                    notes=notes[:500])
    except media.MediaError as e:
        raise HTTPException(422, str(e)) from None
    except storage.StorageError:
        raise HTTPException(503, "The file could not be stored just now") from None
    if a.status == "approved":
        a.status = "draft"  # a new file needs approving again
        a.approved_at = a.approved_by = None
    await _log(db, admin, "assessment.media_version_added", "assessment_media", a.id, version=v.version,
               sha256=v.sha256)
    await db.commit()
    return _asset_out(a, await _versions(db, a))


class LicenceClearIn(BaseModel):
    cleared_by: str = Field(min_length=3, max_length=200)  # "Name, role" of who confirmed the licence


@router.post("/media/{asset_id}/licence")
async def clear_licence(asset_id: uuid.UUID, body: LicenceClearIn, admin: User = Depends(admin_only),
                        db: AsyncSession = Depends(get_db)):
    a = await _asset(db, asset_id)
    a.licence_cleared_by, a.licence_cleared_at = body.cleared_by, utcnow()
    await _log(db, admin, "assessment.media_licence_cleared", "assessment_media", a.id)
    await db.commit()
    return _asset_out(a, await _versions(db, a))


@router.post("/media/{asset_id}/approve")
async def approve_asset(asset_id: uuid.UUID, admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    a = await _asset(db, asset_id)
    if a.status != "draft":
        raise HTTPException(409, "Only a draft can be approved")
    if not await _versions(db, a):
        raise HTTPException(409, "Upload the file first")
    if blockers := media.approval_blockers(a):
        raise HTTPException(409, "Not yet: " + ", ".join(blockers))
    if a.category in ("facial_expression",):
        await _reviewer(db, admin)  # stimuli used in clinical-facing tasks need a clinical reviewer
    a.status, a.approved_by, a.approved_at = "approved", admin.id, utcnow()
    await _log(db, admin, "assessment.media_approved", "assessment_media", a.id)
    await db.commit()
    return _asset_out(a, await _versions(db, a))


@router.post("/media/{asset_id}/reject")
async def reject_asset(asset_id: uuid.UUID, admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    a = await _asset(db, asset_id)
    if a.status not in ("draft",):
        raise HTTPException(409, "Only a draft can be rejected")
    a.status = "rejected"
    await _log(db, admin, "assessment.media_rejected", "assessment_media", a.id)
    await db.commit()
    return _asset_out(a)


@router.post("/media/{asset_id}/retire")
async def retire_asset(asset_id: uuid.UUID, admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    """Retired assets can't join new collections. Published collections that
    use them keep working until a new collection version is published."""
    a = await _asset(db, asset_id)
    a.status = "retired"
    await _log(db, admin, "assessment.media_retired", "assessment_media", a.id)
    await db.commit()
    return _asset_out(a)


@router.get("/media/{asset_id}/usage")
async def asset_usage(asset_id: uuid.UUID, _: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    a = await _asset(db, asset_id)
    rows = (await db.execute(
        select(AssessmentMediaVersion.version, func.count(AssessmentMediaUsage.id))
        .join(AssessmentMediaUsage, AssessmentMediaUsage.version_id == AssessmentMediaVersion.id, isouter=True)
        .where(AssessmentMediaVersion.asset_id == a.id).group_by(AssessmentMediaVersion.version))).all()
    cols = (await db.execute(select(AssessmentMediaCollection))).scalars().all()
    vids = {str(v.id) for v in await _versions(db, a)}
    in_cols = [{"key": c.key, "version": c.version, "status": c.status} for c in cols
               if any(i.get("version_id") in vids for i in c.items)]
    return {"by_version": [{"version": v, "times_shown": n} for v, n in rows], "collections": in_cols}


class CollectionIn(BaseModel):
    key: str = Field(pattern=r"^[a-z0-9][a-z0-9-]{1,79}$")
    name: str = Field(min_length=2, max_length=200)
    purpose: str = Field(pattern=r"^(auditory_attention|emotion_recognition|picture_description|other)$")
    items: list[dict] = Field(min_length=1, max_length=500)  # [{"version_id": ..., "role": ...}]


@router.get("/collections")
async def list_collections(_: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    rows = (await db.execute(select(AssessmentMediaCollection).order_by(AssessmentMediaCollection.key,
                                                                        AssessmentMediaCollection.version))).scalars().all()
    return {"collections": [{"id": str(c.id), "key": c.key, "version": c.version, "name": c.name,
                             "purpose": c.purpose, "status": c.status, "items": len(c.items),
                             "published_at": c.published_at.isoformat() if c.published_at else None} for c in rows]}


@router.post("/collections", status_code=201)
async def create_collection(body: CollectionIn, admin: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    for i in body.items:
        try:
            uuid.UUID(str(i.get("version_id")))
        except ValueError:
            raise HTTPException(422, "Each item needs a version_id") from None
    n = (await db.scalar(select(func.max(AssessmentMediaCollection.version))
                         .where(AssessmentMediaCollection.key == body.key))) or 0
    c = AssessmentMediaCollection(key=body.key, version=n + 1, name=body.name, purpose=body.purpose,
                                  items=[{"version_id": str(i["version_id"]), "role": i.get("role")} for i in body.items])
    db.add(c)
    await db.flush()
    await _log(db, admin, "assessment.collection_drafted", "assessment_collection", c.id, key=c.key, version=c.version)
    await db.commit()
    return {"id": str(c.id), "key": c.key, "version": c.version, "status": c.status}


@router.post("/collections/{collection_id}/publish")
async def publish_collection(collection_id: uuid.UUID, admin: User = Depends(admin_only),
                             db: AsyncSession = Depends(get_db)):
    c = await db.get(AssessmentMediaCollection, collection_id)
    if c is None or c.status != "draft":
        raise HTTPException(409, "Only a draft collection can be published")
    try:
        await media.publish_collection(db, c, admin.id)
    except media.MediaError as e:
        raise HTTPException(409, str(e)) from None
    await _log(db, admin, "assessment.collection_published", "assessment_collection", c.id, key=c.key,
               version=c.version)
    await db.commit()
    return {"id": str(c.id), "key": c.key, "version": c.version, "status": c.status}


# ── Analytics (counts only) ─────────────────────────────────────────────────
@router.get("/analytics")
async def analytics(days: int = 30, _: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    since = utcnow() - timedelta(days=max(1, min(days, 365)))
    states = dict((await db.execute(select(AssessmentRun.state, func.count()).where(AssessmentRun.created_at >= since)
                                    .group_by(AssessmentRun.state))).all())
    started = sum(v for k, v in states.items() if k not in ("created", "eligibility_check", "consent_pending", "ready"))
    finished = states.get("completed", 0) + states.get("requires_clinical_review", 0)
    task_rows = (await db.execute(
        select(AssessmentRunTask.kind, AssessmentRunTask.status, func.count())
        .join(AssessmentRun, AssessmentRun.id == AssessmentRunTask.run_id)
        .where(AssessmentRun.created_at >= since).group_by(AssessmentRunTask.kind, AssessmentRunTask.status))).all()
    tasks: dict[str, dict] = {}
    for kind, status, n in task_rows:
        tasks.setdefault(kind, {})[status] = n
    reasons = dict((await db.execute(
        select(AssessmentRunTask.reason, func.count()).join(AssessmentRun, AssessmentRun.id == AssessmentRunTask.run_id)
        .where(AssessmentRun.created_at >= since, AssessmentRunTask.reason.is_not(None))
        .group_by(AssessmentRunTask.reason))).all())
    lowq = dict((await db.execute(
        select(AssessmentRunTask.kind, func.count()).join(AssessmentRun, AssessmentRun.id == AssessmentRunTask.run_id)
        .where(AssessmentRun.created_at >= since, AssessmentRunTask.quality["ok"].astext == "false")
        .group_by(AssessmentRunTask.kind))).all())
    devices = dict((await db.execute(
        select(AssessmentRun.device["class"].astext, func.count()).where(AssessmentRun.created_at >= since)
        .group_by(AssessmentRun.device["class"].astext))).all())
    stuck = await db.scalar(select(func.count()).select_from(AssessmentRun).where(
        AssessmentRun.state.in_(("in_progress", "paused")), AssessmentRun.created_at >= since))
    jobs = (await db.execute(select(AssessmentJob.kind, AssessmentJob.status, func.count(),
                                    func.avg(func.extract("epoch", AssessmentJob.finished_at - AssessmentJob.created_at)))
                             .where(AssessmentJob.created_at >= since)
                             .group_by(AssessmentJob.kind, AssessmentJob.status))).all()
    return {
        "days": days, "runs_by_state": states,
        "completion_rate": round(finished / started, 3) if started else None,
        "drop_off_open_runs": stuck or 0,
        "tasks_by_kind": tasks, "skip_and_unavailable_reasons": {k or "": v for k, v in reasons.items()},
        "low_quality_by_kind": lowq, "device_classes": {k or "unknown": v for k, v in devices.items()},
        "jobs": [{"kind": k, "status": s, "count": n, "avg_seconds": round(float(a), 1) if a is not None else None}
                 for k, s, n, a in jobs],
    }


# ── Licensing register ──────────────────────────────────────────────────────
SOFTWARE = [
    # name, purpose, licence, status
    ("NumPy", "Speech measurements", "BSD-3-Clause", "in use"),
    ("opencv-python-headless", "Video quality and face visibility", "Apache-2.0 (bundles FFmpeg, LGPL)", "in use"),
    ("OpenCV Haar cascade (frontal face)", "Face detection", "Intel License Agreement (BSD-style)", "in use"),
    ("FFmpeg (Debian package)", "Audio track extraction from video", "LGPL/GPL build: run as a separate program",
     "in use, verify build licence before distribution"),
    ("faster-whisper / CTranslate2", "Optional transcription", "MIT", "optional, off by default"),
    ("Whisper model weights (OpenAI)", "Optional transcription", "MIT", "optional, off by default"),
    ("Ollama + gemma3:4b", "Optional report wording", "Gemma Terms of Use", "existing; verify for this use"),
    ("record (Flutter)", "Audio recording in the app", "BSD-3-Clause", "in use"),
    ("camera (Flutter)", "Video recording in the app", "BSD-3-Clause", "in use"),
    ("audioplayers (Flutter)", "Playing listening-task tones", "MIT", "in use"),
    ("PsychoPy", "Not used", "GPL-3.0", "rejected: copyleft, tasks are built in Flutter"),
    ("OpenFace", "Not used", "Academic licence; commercial licence required", "rejected"),
    ("openSMILE", "Not used", "Research licence; commercial licence required", "rejected"),
    ("EmotiEffLib / emotion classifiers", "Not used", "Apache-2.0 (models vary)",
     "rejected: emotion inference from faces is not valid for clinical use"),
    ("MEXCA", "Not used", "Apache-2.0 (heavy research dependencies)", "not needed"),
]


@router.get("/register")
async def licensing_register(_: User = Depends(admin_only), db: AsyncSession = Depends(get_db)):
    instruments = [{"id": i.id, "code": i.code, "holder": i.licence.holder, "commercial": i.licence.commercial,
                    "cleared": i.licence.cleared, "terms": i.licence.terms, "blockers": wording.release_blockers(i)}
                   for i in registry.ALL]
    assets = (await db.execute(select(AssessmentMediaAsset).order_by(AssessmentMediaAsset.key))).scalars().all()
    return {
        "instruments": instruments,
        "media": [{"key": a.key, "source_kind": a.source_kind, "source": a.source_name, "licence": a.licence_type,
                   "commercial_use": a.commercial_use, "cleared_by": a.licence_cleared_by, "status": a.status}
                  for a in assets],
        "software": [{"name": n, "purpose": p, "licence": lic, "status": s} for n, p, lic, s in SOFTWARE],
        "datasets": [],  # none: no third-party datasets are used
        "models": [{"name": "OpenCV Haar frontal face", "use": "face visibility only", "licence": "Intel (BSD-style)"}],
        "note": "Licence readings are ours and need legal confirmation before production.",
    }
