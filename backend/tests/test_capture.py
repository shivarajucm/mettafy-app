import io
import math
import struct
import wave
from pathlib import Path


def _wav(seconds=3.0, rate=8000, silent_every=2) -> bytes:
    """A tone with a silent half-second after every `silent_every` seconds."""
    buf = io.BytesIO()
    with wave.open(buf, "wb") as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(rate)
        frames = bytearray()
        for i in range(int(seconds * rate)):
            t = i / rate
            quiet = (t % silent_every) > silent_every - 0.5
            v = 0 if quiet else int(8000 * math.sin(2 * math.pi * 220 * t))
            frames += struct.pack("<h", v)
        w.writeframes(bytes(frames))
    return buf.getvalue()


async def _grant(client, h, *purposes):
    for p in purposes:
        r = await client.put(f"/consents/{p}", json={"granted": True, "source": "capture"}, headers=h)
        assert r.status_code == 200


async def test_needs_audio_consent(client, make_user):
    _, h = await make_user()
    r = await client.post("/capture/check-ins", json={}, headers=h)
    assert r.status_code == 403 and "permission" in r.json()["detail"]
    await _grant(client, h, "audio")
    r = await client.post("/capture/check-ins", json={"video": True}, headers=h)
    assert r.status_code == 403 and "Video" in r.json()["detail"]
    await _grant(client, h, "video")
    r = await client.post("/capture/check-ins", json={"video": True}, headers=h)
    assert r.status_code == 201 and r.json()["kind"] == "video"


async def test_simulated_review_is_cautious(client, make_user):
    _, h = await make_user()
    await _grant(client, h, "audio")
    r = await client.post("/capture/check-ins", json={"had_noise": True, "seconds": 40}, headers=h)
    body = r.json()
    assert body["simulated"] is True and body["status"] == "simulated"
    assert "not a diagnosis" in body["not_a_diagnosis"]
    assert body["recording"]["kept"] is False
    got = await client.get(f"/capture/check-ins/{body['id']}", headers=h)
    assert got.status_code == 200 and got.json()["observations"]["noticed"]


async def test_wav_is_measured_and_deleted(client, make_user):
    _, h = await make_user()
    await _grant(client, h, "audio")
    r = await client.post("/capture/check-ins/upload", headers=h,
                          files={"file": ("check.wav", _wav(), "audio/wav")}, data={"seconds": "3"})
    assert r.status_code == 201, r.text
    body = r.json()
    assert body["analysed"] is True and body["recording"]["kept"] is False
    labels = {f["label"]: f["value"] for f in body["features"]}
    assert labels["Length"] == "3 seconds"
    assert "Not very sure" in body["observations"]["certainty"]
    # No score, no probability anywhere in the wording.
    assert "score" not in body["observations"]["noticed"].lower()
    # A second recording is compared with the first.
    r2 = await client.post("/capture/check-ins/upload", headers=h,
                           files={"file": ("again.wav", _wav(silent_every=1), "audio/wav")})
    assert "earlier recordings" in r2.json()["observations"]["noticed"]


async def test_other_formats_not_analysed_and_limits(client, make_user):
    _, h = await make_user()
    await _grant(client, h, "audio")
    r = await client.post("/capture/check-ins/upload", headers=h,
                          files={"file": ("a.webm", b"\x1a\x45\xdf\xa3fake", "audio/webm")})
    assert r.status_code == 201 and r.json()["status"] == "not analysed"
    bad = await client.post("/capture/check-ins/upload", headers=h,
                            files={"file": ("a.mp3", b"ID3", "audio/mpeg")})
    assert bad.status_code == 415
    big = await client.post("/capture/check-ins/upload", headers=h,
                            files={"file": ("a.wav", b"0" * (5 * 1024 * 1024 + 10), "audio/wav")})
    assert big.status_code == 413


async def test_keep_then_delete_recording_and_check_in(client, make_user, db):
    from sqlalchemy import select

    from app.core.audit import AuditEntry
    from app.modules.capture.models import CaptureCheckIn
    uid, h = await make_user()
    await _grant(client, h, "audio")
    r = await client.post("/capture/check-ins/upload", headers=h, data={"keep": "true"},
                          files={"file": ("k.wav", _wav(1), "audio/wav")})
    body = r.json()
    assert body["recording"]["kept"] is True and body["recording"]["expires_at"]
    row = await db.get(CaptureCheckIn, __import__("uuid").UUID(body["id"]))
    path = Path(row.media_path)
    assert path.exists()
    # Someone else can't see or delete it.
    _, other = await make_user()
    assert (await client.get(f"/capture/check-ins/{body['id']}", headers=other)).status_code == 404
    gone = await client.delete(f"/capture/check-ins/{body['id']}/recording", headers=h)
    assert gone.json()["recording"]["kept"] is False and not path.exists()
    assert (await client.delete(f"/capture/check-ins/{body['id']}", headers=h)).status_code == 204
    assert (await client.get(f"/capture/check-ins/{body['id']}", headers=h)).status_code == 404
    actions = (await db.execute(select(AuditEntry.action).where(AuditEntry.actor_id == uid))).scalars().all()
    assert {"capture.recording_deleted", "capture.deleted"} <= set(actions)


async def test_expired_media_is_purged(client, make_user, db):
    from datetime import timedelta

    from app.core.db import utcnow
    from app.modules.capture.models import CaptureCheckIn
    _, h = await make_user()
    await _grant(client, h, "audio")
    body = (await client.post("/capture/check-ins/upload", headers=h, data={"keep": "true"},
                              files={"file": ("k.wav", _wav(1), "audio/wav")})).json()
    row = await db.get(CaptureCheckIn, __import__("uuid").UUID(body["id"]))
    path = Path(row.media_path)
    row.media_expires_at = utcnow() - timedelta(minutes=1)
    await db.commit()
    r = await client.get(f"/capture/check-ins/{body['id']}", headers=h)
    assert r.json()["recording"]["kept"] is False and not path.exists()


async def test_share_needs_clinical_sharing(client, make_user):
    _, h = await make_user()
    await _grant(client, h, "audio")
    cid = (await client.post("/capture/check-ins", json={"share": True}, headers=h)).json()
    assert cid["shared"] is False  # asked, but no sharing consent yet
    r = await client.patch(f"/capture/check-ins/{cid['id']}", json={"shared": True}, headers=h)
    assert r.status_code == 403
    await _grant(client, h, "clinical_sharing")
    r = await client.patch(f"/capture/check-ins/{cid['id']}", json={"shared": True}, headers=h)
    assert r.status_code == 200 and r.json()["shared"] is True
    lst = (await client.get("/capture/check-ins", headers=h)).json()["check_ins"]
    assert lst[0]["shared"] is True
