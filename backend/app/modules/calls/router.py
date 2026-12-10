"""/care/appointments/{code}/call/*: the signalling side of a consultation.

Order, for each participant (the app does this in CallController):

    POST join                 new Cloudflare session + TURN servers
    POST publish   {sdp}      offer for audio+video → answer
    POST channel/establish    → offer; app answers with PUT renegotiate
    POST channel/publish      → id of this person's `chat` channel
    GET  peer                 poll until the other person has published
    POST subscribe            → offer for their tracks; PUT renegotiate
    POST channel/subscribe    → id of their `chat` channel
    POST leave | end          (end: the professional closes the call)

Only the appointment's member and professional get anywhere; the other
person's Cloudflare session ID never leaves the server."""

from datetime import timedelta

from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.audit import audit
from app.core.db import get_db
from app.core.deps import current_user
from app.modules.admin import service as admin_svc
from app.modules.care import service as care
from app.modules.care.models import Appointment
from app.modules.identity.models import User

from . import cloudflare as cf
from .models import CallParticipant
from .schemas import AnswerIn, PublishIn

router = APIRouter(prefix="/care/appointments/{code}/call", tags=["calls"])

CHAT = "chat"
PAUSED = ("Video consultations are paused for a short while. Your appointment isn't affected: "
          "your professional will be in touch about how to meet.")


def _role(a: Appointment, user: User) -> str:
    return "pro" if user.id == a.professional_id else "member"


async def _row(db: AsyncSession, a: Appointment, user_id) -> CallParticipant | None:
    return await db.scalar(select(CallParticipant).where(
        CallParticipant.appointment_id == a.id, CallParticipant.user_id == user_id))


async def _peer_row(db: AsyncSession, a: Appointment, user: User) -> CallParticipant | None:
    other = a.client_id if user.id == a.professional_id else a.professional_id
    return await _row(db, a, other)


async def _mine(db: AsyncSession, code: str, user: User) -> tuple[Appointment, CallParticipant]:
    """The appointment and this person's live call row (after join)."""
    a = await care.joinable(db, code, user)
    row = await _row(db, a, user.id)
    if row is None or row.cf_session_id is None or row.state in ("left", "ended"):
        raise HTTPException(409, "Join the consultation first.")
    return a, row


def _peer_json(peer: CallParticipant | None, me: CallParticipant | None) -> dict:
    ended = any(r is not None and r.state == "ended" for r in (peer, me))
    if peer is None:
        return {"present": False, "published": False, "chat": False, "version": 0, "left": False, "ended": ended}
    return {
        "present": peer.state in ("joined", "published"),
        "published": peer.state == "published" and bool(peer.tracks),
        "chat": peer.state == "published" and peer.chat,
        "kinds": sorted(peer.tracks or {}),
        "version": peer.version,
        "left": peer.state == "left",
        "ended": ended,
    }


async def _close_mine(row: CallParticipant) -> None:
    """Best effort: an unreachable SFU drops idle tracks on its own."""
    if row.cf_session_id and row.tracks:
        try:
            await cf.close_tracks(row.cf_session_id, [t["mid"] for t in row.tracks.values()])
        except HTTPException:
            pass


@router.post("/join")
async def join(code: str, user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    """Starts (or restarts, after a dropped connection) this person's side of
    the call. Each join is a fresh Cloudflare session."""
    a = await care.joinable(db, code, user)
    if not (await admin_svc.flags(db)).get("video_calls", True):
        raise HTTPException(409, PAUSED)
    mode = cf.call_mode()
    if mode == "misconfigured":
        raise HTTPException(503, "Video calls aren't set up correctly right now. Please tell your professional.")
    row = await _row(db, a, user.id)
    peer = await _peer_row(db, a, user)
    if (row and row.state == "ended") or (peer and peer.state == "ended"):
        raise HTTPException(409, "Your professional has ended this consultation.")
    end = a.start + timedelta(minutes=a.minutes)
    out = {"provider": mode, "role": _role(a, user), "starts_at": care.iso(a.start), "ends_at": care.iso(end)}
    if mode == "cloudflare":
        if row is not None:
            await _close_mine(row)
        session_id = await cf.new_session()
        ttl = max(600, int((end + timedelta(minutes=15) - care.now()).total_seconds()))
        out["ice_servers"] = await cf.ice_servers(ttl)
        if row is None:
            row = CallParticipant(appointment_id=a.id, user_id=user.id, role=out["role"])
            db.add(row)
        row.cf_session_id = session_id
        row.tracks = {}
        row.chat = False
        row.version = (row.version or 0) + 1
        row.state = "joined"
        row.joined_at = care.now()
        row.left_at = None
    else:
        out["ice_servers"] = []
    out["peer"] = _peer_json(peer, row)
    await audit(db, "care.consultation.joined", actor_id=user.id, actor_role=user.role.value,
                target_type="appointment", target_id=a.code, meta={"provider": mode})
    await db.commit()
    return out


@router.post("/publish")
async def publish(code: str, body: PublishIn, user: User = Depends(current_user),
                  db: AsyncSession = Depends(get_db)):
    """The app's offer for its microphone and camera → the SFU's answer."""
    a, row = await _mine(db, code, user)
    kinds = [t.kind for t in body.tracks]
    if len(set(kinds)) != len(kinds):
        raise HTTPException(422, "Send one audio and at most one video track.")
    names = {t.kind: f"{row.role}-{t.kind}" for t in body.tracks}
    answer = await cf.push_tracks(row.cf_session_id, body.sdp,
                                  [{"mid": t.mid, "trackName": names[t.kind]} for t in body.tracks])
    row.tracks = {t.kind: {"name": names[t.kind], "mid": t.mid} for t in body.tracks}
    row.state = "published"
    await db.commit()
    return {"type": answer.get("type", "answer"), "sdp": answer["sdp"]}


@router.put("/renegotiate")
async def renegotiate(code: str, body: AnswerIn, user: User = Depends(current_user),
                      db: AsyncSession = Depends(get_db)):
    """The app's answer to an offer from subscribe or channel/establish."""
    _, row = await _mine(db, code, user)
    await cf.renegotiate(row.cf_session_id, body.sdp)
    return {"ok": True}


@router.post("/channel/establish")
async def channel_establish(code: str, user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    _, row = await _mine(db, code, user)
    offer = await cf.establish_channels(row.cf_session_id)
    return {"type": offer.get("type", "offer"), "sdp": offer["sdp"]}


@router.post("/channel/publish")
async def channel_publish(code: str, user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    """This person's outgoing chat channel. Messages pass through the SFU to
    the other person and are never stored."""
    _, row = await _mine(db, code, user)
    channel_id = await cf.publish_channel(row.cf_session_id, CHAT)
    row.chat = True
    await db.commit()
    return {"id": channel_id}


@router.get("/peer")
async def peer(code: str, user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    """Whether the other person is here and has published (polled)."""
    a = await care.appointment_by_code(db, code)
    if a is None or user.id not in (a.client_id, a.professional_id):
        raise HTTPException(404, "We couldn't find that appointment")
    return _peer_json(await _peer_row(db, a, user), await _row(db, a, user.id))


async def _published_peer(db: AsyncSession, a: Appointment, user: User) -> CallParticipant:
    p = await _peer_row(db, a, user)
    if p is None or p.state != "published" or not p.cf_session_id:
        raise HTTPException(409, "The other person hasn't connected yet.")
    return p


@router.post("/subscribe")
async def subscribe(code: str, user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    """The other person's audio and video → an offer the app answers through
    renegotiate."""
    a, row = await _mine(db, code, user)
    p = await _published_peer(db, a, user)
    names = [t["name"] for t in p.tracks.values()]
    data = await cf.pull_tracks(row.cf_session_id, p.cf_session_id, names)
    offer = data.get("sessionDescription") or {}
    return {
        "version": p.version,
        "renegotiate": bool(data.get("requiresImmediateRenegotiation")),
        "type": offer.get("type", "offer"),
        "sdp": offer.get("sdp"),
    }


@router.post("/channel/subscribe")
async def channel_subscribe(code: str, user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    a, row = await _mine(db, code, user)
    p = await _published_peer(db, a, user)
    if not p.chat:
        raise HTTPException(409, "Chat isn't ready on the other side yet.")
    return {"id": await cf.subscribe_channel(row.cf_session_id, p.cf_session_id, CHAT), "version": p.version}


@router.post("/leave")
async def leave(code: str, user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    """Leaves the call. The appointment stays open: rejoining is allowed until
    it ends."""
    a = await care.appointment_by_code(db, code)
    if a is None or user.id not in (a.client_id, a.professional_id):
        raise HTTPException(404, "We couldn't find that appointment")
    row = await _row(db, a, user.id)
    if row is not None and row.state in ("joined", "published"):
        await _close_mine(row)
        row.state = "left"
        row.left_at = care.now()
    await audit(db, "care.consultation.left", actor_id=user.id, actor_role=user.role.value,
                target_type="appointment", target_id=a.code)
    await db.commit()
    return {"ok": True}


@router.post("/end")
async def end(code: str, user: User = Depends(current_user), db: AsyncSession = Depends(get_db)):
    """The professional ends the call for both people. Recording the outcome
    (completed, no-show) stays a separate step in the professional's notes."""
    a = await care.appointment_by_code(db, code)
    if a is None or user.id not in (a.client_id, a.professional_id):
        raise HTTPException(404, "We couldn't find that appointment")
    if user.id != a.professional_id:
        raise HTTPException(403, "Only the professional can end the consultation.")
    row = await _row(db, a, user.id)
    if row is None:
        row = CallParticipant(appointment_id=a.id, user_id=user.id, role="pro")
        db.add(row)
    await _close_mine(row)
    row.state = "ended"
    row.left_at = care.now()
    await audit(db, "care.consultation.ended", actor_id=user.id, actor_role=user.role.value,
                target_type="appointment", target_id=a.code)
    await db.commit()
    return {"ok": True}
