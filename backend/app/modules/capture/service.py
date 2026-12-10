"""Capture check-ins: store simple measurements, write cautious wording,
delete raw media straight after processing (or after 7 days if kept)."""

import os
import uuid
from datetime import timedelta
from pathlib import Path

from fastapi import HTTPException
from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.db import utcnow
from app.modules.identity.models import User

from .models import CaptureCheckIn

MAX_BYTES = 5 * 1024 * 1024
KEEP_DAYS = 7
FORMATS = {"wav": "wav", "wave": "wav", "x-wav": "wav", "webm": "webm", "ogg": "ogg", "opus": "ogg"}
MEDIA_DIR = Path(os.environ.get("CAPTURE_MEDIA_DIR", "/tmp/mettafy-capture"))

NOT_A_DIAGNOSIS = "This is not a diagnosis. Only a qualified professional can diagnose or recommend treatment."
LIMITS = [
    "Experimental, and not validated as a clinical tool.",
    "Affected by background noise, the microphone, a cold, and the language you speak.",
    "Never shown as a score or a probability, and never used alone to suggest a result.",
]


def media_format(filename: str | None, content_type: str | None) -> str | None:
    ext = (filename or "").rsplit(".", 1)[-1].lower() if filename and "." in filename else ""
    if ext in FORMATS:
        return FORMATS[ext]
    sub = (content_type or "").split(";")[0].split("/")[-1].lower()
    return FORMATS.get(sub)


async def own(db: AsyncSession, user: User, check_in_id: uuid.UUID) -> CaptureCheckIn:
    c = await db.get(CaptureCheckIn, check_in_id)
    if c is None or c.user_id != user.id:
        raise HTTPException(404, "We couldn't find that check-in")
    return c


def remove_media(c: CaptureCheckIn) -> None:
    if c.media_path:
        try:
            Path(c.media_path).unlink(missing_ok=True)
        except OSError:
            pass
        c.media_path = None
        c.media_deleted_at = utcnow()


async def purge_expired(db: AsyncSession) -> None:
    rows = (await db.execute(
        select(CaptureCheckIn).where(CaptureCheckIn.media_path.is_not(None),
                                     CaptureCheckIn.media_expires_at < utcnow())
    )).scalars().all()
    for c in rows:
        remove_media(c)


def store_media(c: CaptureCheckIn, data: bytes, fmt: str) -> None:
    """Only called when the person chose to keep the recording."""
    folder = MEDIA_DIR / str(c.user_id)
    folder.mkdir(parents=True, exist_ok=True)
    path = folder / f"{c.id}.{fmt}"
    path.write_bytes(data)
    c.media_path = str(path)
    c.media_expires_at = utcnow() + timedelta(days=KEEP_DAYS)


async def _baseline(db: AsyncSession, c: CaptureCheckIn) -> list[dict]:
    rows = (await db.execute(
        select(CaptureCheckIn.features).where(
            CaptureCheckIn.user_id == c.user_id, CaptureCheckIn.analysed.is_(True),
            CaptureCheckIn.id != c.id, CaptureCheckIn.created_at < c.created_at,
        ).order_by(CaptureCheckIn.created_at.desc()).limit(5)
    )).scalars().all()
    return list(rows)


def _features_out(f: dict) -> list[dict]:
    return [
        {"label": "Length", "value": f"{f['duration_s']:.0f} seconds",
         "explain": "How long the recording was."},
        {"label": "Average loudness", "value": f"{f['loudness_dbfs']:.0f} dB",
         "explain": "How loud the recording was overall, relative to the loudest a file can be. "
                    "Depends a lot on the microphone and how close you were."},
        {"label": "Quiet time", "value": f"{round(f['pause_ratio'] * 100)}%",
         "explain": "The share of the recording that was quiet, including natural pauses."},
    ]


async def review(db: AsyncSession, c: CaptureCheckIn) -> dict:
    noise = bool(c.quality.get("had_noise"))
    if c.simulated:
        noticed = "This check-in was simulated, so no sound was recorded or analysed."
        meaning = "There is nothing to read into here. Answering the questions can still be a useful pause in the day."
        certainty = "Nothing was measured, so there is nothing to be sure or unsure about."
        features: list[dict] = []
    elif not c.analysed:
        noticed = "We received your recording, but this format is not analysed yet, so there is nothing to report from the sound itself."
        meaning = "Nothing to read into. Recording again as WAV lets us show simple measurements."
        certainty = "Not analysed."
        features = []
    else:
        f = c.features
        base = await _baseline(db, c)
        features = _features_out(f)
        if base:
            avg_p = sum(b["pause_ratio"] for b in base) / len(base)
            avg_l = sum(b["loudness_dbfs"] for b in base) / len(base)
            parts = []
            if f["pause_ratio"] - avg_p > 0.08:
                parts.append("paused a little more")
            elif avg_p - f["pause_ratio"] > 0.08:
                parts.append("paused a little less")
            if f["loudness_dbfs"] - avg_l > 3:
                parts.append("spoke a little more loudly")
            elif avg_l - f["loudness_dbfs"] > 3:
                parts.append("spoke a little more quietly")
            noticed = (
                f"Compared with your earlier recordings, you {' and '.join(parts)} today."
                if parts else
                "Your recording sounded much like your earlier ones, with similar loudness and pauses."
            )
        else:
            noticed = (
                f"The recording was about {f['duration_s']:.0f} seconds long, and about "
                f"{round(f['pause_ratio'] * 100)}% of it was quiet, which includes natural pauses. "
                "This is your first analysed check-in, so there is nothing to compare it with yet."
            )
        meaning = "Tiredness, a long day, a quiet room, the microphone, or nothing at all. A voice sample cannot tell these apart."
        reasons = []
        if noise:
            reasons.append("there was some background noise")
        if f["loudness_dbfs"] < -45:
            reasons.append("the recording was very quiet")
        if f["duration_s"] < 10:
            reasons.append("the recording was short")
        reasons.append(f"there {'is' if len(base) == 1 else 'are'} only {len(base)} earlier recording"
                       f"{'' if len(base) == 1 else 's'} to compare with")
        certainty = ("Not very sure: " + ", ".join(reasons) + ". "
                     "Treat this as a prompt to notice, not a finding.")
    return {
        "id": str(c.id),
        "kind": c.kind,
        "title": "Video check-in" if c.kind == "video" else "Voice check-in",
        "created_at": c.created_at.isoformat(),
        "simulated": c.simulated,
        "analysed": c.analysed,
        "status": "analysed" if c.analysed else ("simulated" if c.simulated else "not analysed"),
        "observations": {"noticed": noticed, "meaning": meaning, "certainty": certainty},
        "features": features,
        "had_noise": noise,
        "limits": LIMITS,
        "not_a_diagnosis": NOT_A_DIAGNOSIS,
        "video_note": "Video is never analysed for emotion." if c.kind == "video" else None,
        "recording": {
            "kept": c.media_path is not None,
            "expires_at": c.media_expires_at.isoformat() if c.media_path and c.media_expires_at else None,
            "note": ("You chose to keep the recording. It is deleted automatically after 7 days."
                     if c.media_path else
                     ("No recording was made." if c.simulated else "The recording was deleted as soon as it was processed.")),
        },
        "shared": c.shared,
        "experimental": True,
    }
