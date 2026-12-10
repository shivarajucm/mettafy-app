"""/capture: optional, consent-based audio (and video) check-ins. Needs
`audio` consent (and `video` for video). Raw media is deleted right after
processing unless the person chose to keep it (then 7 days)."""

import asyncio
import uuid

from fastapi import APIRouter, Depends, File, Form, HTTPException, UploadFile
from pydantic import BaseModel, Field
from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.audit import audit
from app.core.db import get_db
from app.core.deps import consumer_only
from app.modules.consent.models import Purpose
from app.modules.consent.service import has_consent
from app.modules.identity.models import User

from . import service as svc
from .analysis import analyse_wav
from .models import CaptureCheckIn

router = APIRouter(prefix="/capture", tags=["capture"])


class CheckInIn(BaseModel):
    """A check-in with no file (simulated recording)."""

    video: bool = False
    keep: bool = False
    share: bool = False
    had_noise: bool = False
    seconds: int = Field(default=0, ge=0, le=600)
    questions: int = Field(default=0, ge=0, le=10)


class SharePatch(BaseModel):
    shared: bool


async def _create(db: AsyncSession, user: User, opts: CheckInIn, file: UploadFile | None) -> dict:
    if not await has_consent(db, user.id, Purpose.audio):
        raise HTTPException(403, "Voice check-ins need your permission to record audio. Turn it on to continue.")
    if opts.video and not await has_consent(db, user.id, Purpose.video):
        raise HTTPException(403, "Video needs its own permission. Turn it on, or carry on with voice only.")

    data: bytes | None = None
    fmt: str | None = None
    if file is not None and file.filename:
        fmt = svc.media_format(file.filename, file.content_type)
        if fmt is None:
            raise HTTPException(415, "Please send a WAV, WebM or Ogg audio file.")
        data = await file.read(svc.MAX_BYTES + 1)
        await file.close()
        if len(data) > svc.MAX_BYTES:
            raise HTTPException(413, "That recording is too long. Please keep it under 5 MB (about a minute).")
        if not data:
            data, fmt = None, None

    share = opts.share and await has_consent(db, user.id, Purpose.clinical_sharing)
    c = CaptureCheckIn(
        user_id=user.id,
        kind="video" if opts.video else "audio",
        simulated=data is None,
        media_format=fmt,
        quality={"had_noise": opts.had_noise, "seconds": opts.seconds},
        keep_media=opts.keep and data is not None,
        shared=share,
        questions=opts.questions,
    )
    db.add(c)
    await db.flush()

    if data is not None:
        feats = await asyncio.to_thread(analyse_wav, data) if fmt == "wav" else None
        c.analysed = feats is not None
        c.features = feats or {"status": "not analysed"}
        if c.keep_media:
            svc.store_media(c, data, fmt)
        # Otherwise the bytes were only ever in memory and are dropped here.
        del data

    await audit(db, "capture.created", actor_id=user.id, actor_role=user.role.value,
                target_type="capture", target_id=c.id,
                meta={"kind": c.kind, "simulated": c.simulated, "kept": c.keep_media, "shared": share})
    if share:
        await audit(db, "capture.shared", actor_id=user.id, actor_role=user.role.value,
                    target_type="capture", target_id=c.id)
    await db.commit()
    return await svc.review(db, c)


@router.post("/check-ins", status_code=201)
async def create_simulated(body: CheckInIn, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    """A check-in without a file (the app's simulated recording)."""
    await svc.purge_expired(db)
    return await _create(db, user, body, None)


@router.post("/check-ins/upload", status_code=201)
async def create_upload(
    file: UploadFile | None = File(default=None),
    video: bool = Form(False),
    keep: bool = Form(False),
    share: bool = Form(False),
    had_noise: bool = Form(False),
    seconds: int = Form(0),
    questions: int = Form(0),
    user: User = Depends(consumer_only),
    db: AsyncSession = Depends(get_db),
):
    """Multipart: an optional short audio file (WAV, WebM or Ogg, up to 5 MB).
    Only WAV is measured; other formats are stored as "not analysed"."""
    await svc.purge_expired(db)
    opts = CheckInIn(video=video, keep=keep, share=share, had_noise=had_noise,
                     seconds=max(0, min(seconds, 600)), questions=max(0, min(questions, 10)))
    return await _create(db, user, opts, file)


@router.get("/check-ins")
async def list_check_ins(user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    await svc.purge_expired(db)
    await db.commit()
    rows = (await db.execute(
        select(CaptureCheckIn).where(CaptureCheckIn.user_id == user.id).order_by(CaptureCheckIn.created_at.desc())
    )).scalars().all()
    return {"check_ins": [
        {"id": str(c.id), "kind": c.kind, "created_at": c.created_at.isoformat(), "simulated": c.simulated,
         "analysed": c.analysed, "shared": c.shared, "recording_kept": c.media_path is not None}
        for c in rows
    ]}


@router.get("/check-ins/{check_in_id}")
async def get_review(check_in_id: uuid.UUID, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    await svc.purge_expired(db)
    await db.commit()
    return await svc.review(db, await svc.own(db, user, check_in_id))


@router.patch("/check-ins/{check_in_id}")
async def set_share(check_in_id: uuid.UUID, body: SharePatch, user: User = Depends(consumer_only),
                    db: AsyncSession = Depends(get_db)):
    """Share the summary (never the recording) with the person's professional."""
    c = await svc.own(db, user, check_in_id)
    if body.shared and not await has_consent(db, user.id, Purpose.clinical_sharing):
        raise HTTPException(403, "To share this summary, please allow sharing with your professional first.")
    if body.shared != c.shared:
        c.shared = body.shared
        await audit(db, "capture.shared" if body.shared else "capture.unshared", actor_id=user.id,
                    actor_role=user.role.value, target_type="capture", target_id=c.id)
    await db.commit()
    return await svc.review(db, c)


@router.delete("/check-ins/{check_in_id}/recording")
async def delete_recording(check_in_id: uuid.UUID, user: User = Depends(consumer_only),
                           db: AsyncSession = Depends(get_db)):
    """Deletes the kept recording now; the summary stays."""
    c = await svc.own(db, user, check_in_id)
    if c.media_path:
        svc.remove_media(c)
        await audit(db, "capture.recording_deleted", actor_id=user.id, actor_role=user.role.value,
                    target_type="capture", target_id=c.id)
    await db.commit()
    return await svc.review(db, c)


@router.delete("/check-ins/{check_in_id}", status_code=204)
async def delete_check_in(check_in_id: uuid.UUID, user: User = Depends(consumer_only),
                          db: AsyncSession = Depends(get_db)):
    c = await svc.own(db, user, check_in_id)
    svc.remove_media(c)
    await db.delete(c)
    await audit(db, "capture.deleted", actor_id=user.id, actor_role=user.role.value,
                target_type="capture", target_id=check_in_id)
    await db.commit()
