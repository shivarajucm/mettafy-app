"""A thin client for the Cloudflare Realtime SFU and TURN APIs.

    call_mode() -> "cloudflare" | "demo" | "misconfigured"

Tests swap `_http` for a mock transport; they never call Cloudflare."""

import logging

import httpx
from fastapi import HTTPException

from app.core.config import settings

log = logging.getLogger("mettafy.calls")

API = "https://rtc.live.cloudflare.com/v1"
UNREACHABLE = "We couldn't reach the video service. Please try joining again in a moment."
REFUSED = "The video service couldn't set up the call. Please try joining again."


def _keys() -> tuple[str, str, str, str]:
    return (
        settings.cf_realtime_app_id.strip(),
        settings.cf_realtime_app_token.strip(),
        settings.cf_turn_key_id.strip(),
        settings.cf_turn_key_token.strip(),
    )


# Used when no TURN key is set: works on most home and office networks, but
# not behind strict firewalls or some mobile carriers (those need TURN).
PUBLIC_STUN = [{"urls": ["stun:stun.cloudflare.com:3478", "stun:stun.cloudflare.com:53"]}]


def call_mode() -> str:
    """cloudflare when the SFU app keys are set (the TURN key is optional but
    each pair must be complete), demo when nothing is set, misconfigured
    otherwise."""
    app_id, app_token, turn_id, turn_token = _keys()
    if not any((app_id, app_token, turn_id, turn_token)):
        return "demo"
    if app_id and app_token and bool(turn_id) == bool(turn_token):
        return "cloudflare"
    return "misconfigured"


def has_turn() -> bool:
    _, _, turn_id, turn_token = _keys()
    return bool(turn_id and turn_token)


if call_mode() == "misconfigured":
    log.error("Video calls are not started: set CF_REALTIME_APP_ID and CF_REALTIME_APP_TOKEN, and "
              "either both or neither of CF_TURN_KEY_ID and CF_TURN_KEY_TOKEN (all empty = demo calls).")
elif call_mode() == "cloudflare" and not has_turn():
    log.warning("Video calls run without TURN (CF_TURN_KEY_ID / CF_TURN_KEY_TOKEN empty): "
                "people behind strict firewalls may not connect.")


def _http() -> httpx.AsyncClient:
    return httpx.AsyncClient(timeout=15)


async def _request(method: str, url: str, token: str, json: dict | None = None) -> dict:
    try:
        async with _http() as c:
            r = await c.request(method, url, json=json, headers={"Authorization": f"Bearer {token}"})
    except httpx.HTTPError:
        raise HTTPException(502, UNREACHABLE) from None
    if r.status_code >= 400:
        log.warning("cloudflare %s %s -> %s", method, url.split("/apps/")[-1].split("/", 1)[-1], r.status_code)
        raise HTTPException(502, REFUSED)
    data = r.json() if r.content else {}
    errors = [data.get("errorCode")] + [
        t.get("errorCode") for t in (data.get("tracks") or []) + (data.get("dataChannels") or [])
    ]
    if any(errors):
        # Codes only: never the SDP.
        log.warning("cloudflare %s refused: %s", method, [e for e in errors if e])
        raise HTTPException(502, REFUSED)
    return data


async def _sfu(method: str, path: str, json: dict | None = None) -> dict:
    app_id, token, _, _ = _keys()
    return await _request(method, f"{API}/apps/{app_id}{path}", token, json)


# ── sessions and tracks ─────────────────────────────────────────────────────


async def new_session() -> str:
    return (await _sfu("POST", "/sessions/new"))["sessionId"]


async def push_tracks(session_id: str, sdp: str, tracks: list[dict]) -> dict:
    """Publishes local tracks from the app's offer. tracks: [{mid, trackName}].
    Returns the SFU's answer {type, sdp}."""
    data = await _sfu("POST", f"/sessions/{session_id}/tracks/new", {
        "sessionDescription": {"type": "offer", "sdp": sdp},
        "tracks": [{"location": "local", "mid": t["mid"], "trackName": t["trackName"]} for t in tracks],
    })
    return data["sessionDescription"]


async def pull_tracks(session_id: str, peer_session_id: str, names: list[str]) -> dict:
    """Subscribes to the peer's tracks. Returns {sessionDescription,
    requiresImmediateRenegotiation, tracks}."""
    return await _sfu("POST", f"/sessions/{session_id}/tracks/new", {
        "tracks": [{"location": "remote", "sessionId": peer_session_id, "trackName": n} for n in names],
    })


async def renegotiate(session_id: str, sdp: str) -> None:
    await _sfu("PUT", f"/sessions/{session_id}/renegotiate", {"sessionDescription": {"type": "answer", "sdp": sdp}})


async def close_tracks(session_id: str, mids: list[str]) -> None:
    if mids:
        await _sfu("PUT", f"/sessions/{session_id}/tracks/close",
                   {"tracks": [{"mid": m} for m in mids], "force": True})


# ── data channels ───────────────────────────────────────────────────────────


async def establish_channels(session_id: str) -> dict:
    """Adds the data-channel transport. Returns the SFU's offer, which the app
    answers through renegotiate()."""
    data = await _sfu("POST", f"/sessions/{session_id}/datachannels/establish",
                      {"dataChannel": {"location": "remote", "dataChannelName": "server-events"}})
    return data["sessionDescription"]


async def publish_channel(session_id: str, name: str) -> int:
    data = await _sfu("POST", f"/sessions/{session_id}/datachannels/new",
                      {"dataChannels": [{"location": "local", "dataChannelName": name}]})
    return int(data["dataChannels"][0]["id"])


async def subscribe_channel(session_id: str, peer_session_id: str, name: str) -> int:
    data = await _sfu("POST", f"/sessions/{session_id}/datachannels/new", {"dataChannels": [
        {"location": "remote", "sessionId": peer_session_id, "dataChannelName": name},
    ]})
    return int(data["dataChannels"][0]["id"])


# ── TURN ────────────────────────────────────────────────────────────────────


async def ice_servers(ttl_seconds: int) -> list[dict]:
    """Short-lived STUN/TURN servers for one participant (STUN only when no
    TURN key is set)."""
    if not has_turn():
        return PUBLIC_STUN
    _, _, key_id, key_token = _keys()
    data = await _request("POST", f"{API}/turn/keys/{key_id}/credentials/generate-ice-servers",
                          key_token, {"ttl": ttl_seconds})
    return data.get("iceServers") or []
