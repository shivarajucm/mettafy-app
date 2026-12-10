"""Assessment media library (docs/ASSESSMENT_ENGINE.md, "Media").

Stimuli are Mettafy's own copies, in private storage, with provenance and
licence recorded per asset and immutable versions. Live assessments never
load anything from a third-party site.

Lifecycle: an asset is created as a draft with its provenance; files are
added as versions; an admin approves it only once its licence is cleared
for commercial use (and, for images or videos of people, a consent or model
release reference is recorded). Approved versions are grouped into a
collection, which is published as an immutable version that blueprints
reference. Retiring an asset never removes the files that past runs used."""

import io
import math
import struct
import uuid
import wave

from sqlalchemy import func, select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core import storage
from app.core.db import utcnow

from .engine_models import (
    AssessmentMediaAsset,
    AssessmentMediaCollection,
    AssessmentMediaVersion,
)

CATEGORIES = ("visual_stimulus", "facial_expression", "object_pattern", "audio_stimulus", "speech_sample",
              "video_stimulus", "interview_media", "model_file")
MEDIA_TYPES = ("image", "audio", "video", "text", "model")
CONTENT_TYPES = {
    "image": {"image/png", "image/webp", "image/jpeg"},
    "audio": {"audio/wav", "audio/x-wav", "audio/wave", "audio/mpeg", "audio/ogg"},
    "video": {"video/mp4", "video/webm"},
    "text": {"text/plain", "application/json"},
    "model": {"application/octet-stream"},
}
MAX_BYTES = {"image": 5 << 20, "audio": 10 << 20, "video": 100 << 20, "text": 1 << 20, "model": 500 << 20}
PEOPLE_CATEGORIES = {"facial_expression", "video_stimulus", "interview_media", "speech_sample"}
# Magic numbers: a declared type must match the bytes.
_MAGIC = {
    "image/png": [b"\x89PNG"], "image/jpeg": [b"\xff\xd8\xff"], "image/webp": [b"RIFF"],
    "audio/wav": [b"RIFF"], "audio/x-wav": [b"RIFF"], "audio/wave": [b"RIFF"], "audio/ogg": [b"OggS"],
    "audio/mpeg": [b"ID3", b"\xff\xfb", b"\xff\xf3", b"\xff\xf2"], "video/webm": [b"\x1a\x45\xdf\xa3"],
}


class MediaError(ValueError):
    pass


def check_file(media_type: str, content_type: str, data: bytes) -> None:
    if content_type not in CONTENT_TYPES.get(media_type, set()):
        raise MediaError(f"A {media_type} file must be one of: {', '.join(sorted(CONTENT_TYPES[media_type]))}")
    if not data:
        raise MediaError("The file is empty")
    if len(data) > MAX_BYTES[media_type]:
        raise MediaError("The file is too large")
    magic = _MAGIC.get(content_type)
    if magic and not any(data.startswith(m) for m in magic):
        raise MediaError("The file's contents do not match its type")
    if content_type == "video/mp4" and data[4:8] != b"ftyp":
        raise MediaError("The file's contents do not match its type")
    if content_type == "image/webp" and data[8:12] != b"WEBP":
        raise MediaError("The file's contents do not match its type")
    if content_type in ("audio/wav", "audio/x-wav", "audio/wave") and data[8:12] != b"WAVE":
        raise MediaError("The file's contents do not match its type")


def approval_blockers(a: AssessmentMediaAsset) -> list[str]:
    out = []
    if not a.commercial_use:
        out.append("commercial_use_not_permitted")
    if a.source_kind == "licensed" and not a.licence_cleared_by:
        out.append("licence_not_cleared")
    if a.category in PEOPLE_CATEGORIES and a.source_kind != "synthetic" and not a.consent_reference.strip():
        out.append("consent_reference_missing")
    if a.attribution.strip() == "" and a.source_kind == "licensed" and "attribution" in a.licence_type.lower():
        out.append("attribution_missing")
    return out


async def next_version(db: AsyncSession, asset_id: uuid.UUID) -> int:
    v = await db.scalar(select(func.max(AssessmentMediaVersion.version))
                        .where(AssessmentMediaVersion.asset_id == asset_id))
    return (v or 0) + 1


async def add_version(db: AsyncSession, a: AssessmentMediaAsset, data: bytes, content_type: str,
                      created_by: uuid.UUID | None, notes: str = "") -> AssessmentMediaVersion:
    check_file(a.media_type, content_type, data)
    n = await next_version(db, a.id)
    key = f"stimuli/{a.key}/v{n}"
    s = await storage.store().put(key, data, content_type)
    v = AssessmentMediaVersion(asset_id=a.id, version=n, content_type=content_type, provider=s.provider,
                               storage_key=s.key, resource_type=s.resource_type, fmt=s.fmt, size_bytes=s.size,
                               sha256=s.sha256, notes=notes, created_by=created_by)
    db.add(v)
    await db.flush()
    return v


async def published_collection(db: AsyncSession, key: str, version: int | None = None
                               ) -> AssessmentMediaCollection | None:
    q = select(AssessmentMediaCollection).where(AssessmentMediaCollection.key == key)
    if version is None:
        q = q.where(AssessmentMediaCollection.status == "published")
    else:
        q = q.where(AssessmentMediaCollection.version == version,
                    AssessmentMediaCollection.status.in_(("published", "retired")))
    return (await db.execute(q)).scalars().first()


async def collection_items(db: AsyncSession, c: AssessmentMediaCollection) -> list[dict]:
    """[{"version_id", "role", "label", "asset_key"}] for a collection."""
    ids = [uuid.UUID(i["version_id"]) for i in c.items]
    if not ids:
        return []
    rows = (await db.execute(
        select(AssessmentMediaVersion, AssessmentMediaAsset)
        .join(AssessmentMediaAsset, AssessmentMediaAsset.id == AssessmentMediaVersion.asset_id)
        .where(AssessmentMediaVersion.id.in_(ids)))).all()
    by = {v.id: (v, a) for v, a in rows}
    out = []
    for i in c.items:
        v, a = by[uuid.UUID(i["version_id"])]
        out.append({"version_id": str(v.id), "role": i.get("role"), "label": (a.meta or {}).get("label"),
                    "asset_key": a.key})
    return out


async def publish_collection(db: AsyncSession, c: AssessmentMediaCollection, by: uuid.UUID | None) -> None:
    ids = [uuid.UUID(i["version_id"]) for i in c.items]
    if not ids:
        raise MediaError("A collection needs at least one item")
    rows = (await db.execute(
        select(AssessmentMediaVersion, AssessmentMediaAsset)
        .join(AssessmentMediaAsset, AssessmentMediaAsset.id == AssessmentMediaVersion.asset_id)
        .where(AssessmentMediaVersion.id.in_(ids)))).all()
    if len(rows) != len(set(ids)):
        raise MediaError("A collection item does not exist")
    bad = [a.key for _, a in rows if a.status != "approved"]
    if bad:
        raise MediaError(f"Only approved assets can be published: {', '.join(sorted(set(bad)))}")
    current = await published_collection(db, c.key)
    if current is not None and current.id != c.id:
        current.status = "retired"
        await db.flush()
    c.status = "published"
    c.published_by = by
    c.published_at = utcnow()


def media_link(version_id: uuid.UUID | str, ttl: int = 900) -> str:
    """A path the app can fetch without headers (audio players, images);
    signed and expiring. The API streams the file or redirects to the
    storage provider's own expiring URL."""
    q = storage.signed_query(f"mv:{version_id}", ttl)
    return f"/api/assessment/media/{version_id}?exp={q['exp']}&sig={q['sig']}"


# ── Built-in original stimuli ───────────────────────────────────────────────
def tone_wav(hz: float, ms: int = 300, rate: int = 22050, volume: float = 0.35) -> bytes:
    """A pure tone with 20 ms fades (no clicks). Generated by Mettafy:
    original, no third-party rights."""
    n = int(rate * ms / 1000)
    fade = int(rate * 0.02)
    frames = bytearray()
    for i in range(n):
        env = min(1.0, i / fade, (n - 1 - i) / fade)
        frames += struct.pack("<h", int(32767 * volume * env * math.sin(2 * math.pi * hz * i / rate)))
    buf = io.BytesIO()
    with wave.open(buf, "wb") as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(rate)
        w.writeframes(bytes(frames))
    return buf.getvalue()


BUILTIN_TONES = (("tone-low-500", "Low tone (500 Hz)", 500.0, "standard"),
                 ("tone-high-1000", "High tone (1000 Hz)", 1000.0, "target"))


async def ensure_builtin(db: AsyncSession) -> None:
    """Creates the original tone stimuli and the published "auditory-tones"
    collection if they are missing. Idempotent."""
    if await published_collection(db, "auditory-tones") is not None:
        return
    items = []
    for key, name, hz, role in BUILTIN_TONES:
        a = (await db.execute(select(AssessmentMediaAsset).where(AssessmentMediaAsset.key == key))).scalars().first()
        if a is None:
            a = AssessmentMediaAsset(
                key=key, name=name, category="audio_stimulus", media_type="audio", source_kind="original",
                source_name="Mettafy (generated pure tone)", licence_type="Mettafy original", commercial_use=True,
                redistribution=True, derivatives=True, status="approved", approved_at=utcnow(),
                licence_cleared_by="Mettafy original work", licence_cleared_at=utcnow(),
                meta={"hz": hz, "ms": 300, "role": role})
            db.add(a)
            await db.flush()
        v = (await db.execute(select(AssessmentMediaVersion).where(AssessmentMediaVersion.asset_id == a.id)
                              .order_by(AssessmentMediaVersion.version.desc()))).scalars().first()
        if v is None:
            v = await add_version(db, a, tone_wav(hz), "audio/wav", None, notes="generated by media.tone_wav")
        items.append({"version_id": str(v.id), "role": role})
    c = AssessmentMediaCollection(key="auditory-tones", version=1, name="Listening game tones",
                                  purpose="auditory_attention", items=items)
    db.add(c)
    await db.flush()
    await publish_collection(db, c, None)
