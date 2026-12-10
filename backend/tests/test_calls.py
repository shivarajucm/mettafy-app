"""Video consultations: demo mode, access and window, the publish → peer →
subscribe flow against a fake Cloudflare, chat channels, leave and end.
Cloudflare is never called for real."""

import json
from datetime import timedelta

import httpx
import pytest

from app.core.db import utcnow
from app.modules.calls import cloudflare as cf

from .test_care import insert_appointment, make_pro

SDP = "v=0\r\no=- 1 2 IN IP4 127.0.0.1\r\ns=-\r\n"


class FakeCloudflare:
    def __init__(self):
        self.calls: list[tuple[str, str, dict | None]] = []
        self.n = 0
        self.closed: list[tuple[str, list[str]]] = []

    def handler(self, request: httpx.Request) -> httpx.Response:
        body = json.loads(request.content) if request.content else None
        path = str(request.url).removeprefix(cf.API)
        self.calls.append((request.method, path, body))
        assert request.headers["authorization"].startswith("Bearer ")
        if path.startswith("/turn/"):
            assert request.headers["authorization"] == "Bearer turn-token"
            return httpx.Response(201, json={"iceServers": [
                {"urls": ["stun:stun.cloudflare.com:3478"]},
                {"urls": ["turn:turn.cloudflare.com:3478?transport=udp"], "username": "u", "credential": "c"}]})
        assert request.headers["authorization"] == "Bearer app-token"
        assert path.startswith("/apps/app-id/")
        path = path.removeprefix("/apps/app-id")
        if path == "/sessions/new":
            self.n += 1
            return httpx.Response(201, json={"sessionId": f"sess{self.n}"})
        sid = path.split("/")[2]
        if path.endswith("/tracks/new"):
            tracks = body["tracks"]
            if tracks[0]["location"] == "local":
                return httpx.Response(200, json={
                    "requiresImmediateRenegotiation": False,
                    "sessionDescription": {"type": "answer", "sdp": f"answer-{sid}"},
                    "tracks": [{"mid": t["mid"], "trackName": t["trackName"]} for t in tracks]})
            return httpx.Response(200, json={
                "requiresImmediateRenegotiation": True,
                "sessionDescription": {"type": "offer", "sdp": f"offer-{sid}"},
                "tracks": [{"mid": str(i + 2), "trackName": t["trackName"], "sessionId": t["sessionId"]}
                           for i, t in enumerate(tracks)]})
        if path.endswith("/renegotiate"):
            return httpx.Response(200, json={})
        if path.endswith("/tracks/close"):
            self.closed.append((sid, [t["mid"] for t in body["tracks"]]))
            return httpx.Response(200, json={"tracks": []})
        if path.endswith("/datachannels/establish"):
            return httpx.Response(200, json={"requiresImmediateRenegotiation": True,
                                             "sessionDescription": {"type": "offer", "sdp": "dc-offer"},
                                             "dataChannel": {"dataChannelName": "server-events", "id": 0}})
        if path.endswith("/datachannels/new"):
            ch = body["dataChannels"][0]
            return httpx.Response(200, json={"dataChannels": [
                ch | {"id": 3 if ch["location"] == "local" else 4}]})
        return httpx.Response(404, json={"errorCode": "nope"})

    def bodies(self, suffix: str) -> list[dict]:
        return [b for m, p, b in self.calls if p.endswith(suffix)]


@pytest.fixture
def cloudflare(monkeypatch):
    from app.core.config import settings

    for k, v in {"cf_realtime_app_id": "app-id", "cf_realtime_app_token": "app-token",
                 "cf_turn_key_id": "turn-id", "cf_turn_key_token": "turn-token"}.items():
        monkeypatch.setattr(settings, k, v)
    fake = FakeCloudflare()
    monkeypatch.setattr(cf, "_http", lambda: httpx.AsyncClient(transport=httpx.MockTransport(fake.handler)))
    return fake


@pytest.fixture(autouse=True)
def no_network(monkeypatch, request):
    """Tests never use the keys in .env. Outside the cloudflare fixture there
    are none (demo mode), and any call to Cloudflare fails the test."""
    if "cloudflare" in request.fixturenames:
        return
    from app.core.config import settings

    for k in ("cf_realtime_app_id", "cf_realtime_app_token", "cf_turn_key_id", "cf_turn_key_token"):
        monkeypatch.setattr(settings, k, "")

    def boom(*_a, **_kw):
        raise AssertionError("Cloudflare must never be called in demo mode or tests")

    monkeypatch.setattr(cf, "_http", boom)


async def _pair(make_user, minutes_from_now: float = 2):
    pro_id, ph, _ = await make_pro(make_user)
    uid, h = await make_user()
    code = await insert_appointment(uid, pro_id, utcnow() + timedelta(minutes=minutes_from_now))
    return code, h, ph


def url(code: str, step: str) -> str:
    return f"/care/appointments/{code}/call/{step}"


async def _connect(client, code, h, kinds=("audio", "video")):
    r = await client.post(url(code, "join"), headers=h)
    assert r.status_code == 200, r.text
    tracks = [{"mid": str(i), "kind": k} for i, k in enumerate(kinds)]
    p = await client.post(url(code, "publish"), json={"sdp": SDP, "tracks": tracks}, headers=h)
    assert p.status_code == 200, p.text
    e = await client.post(url(code, "channel/establish"), headers=h)
    assert e.status_code == 200 and e.json()["type"] == "offer"
    assert (await client.put(url(code, "renegotiate"), json={"sdp": SDP}, headers=h)).status_code == 200
    c = await client.post(url(code, "channel/publish"), headers=h)
    assert c.status_code == 200 and c.json()["id"] == 3
    return r.json(), p.json()


# ── demo and access ─────────────────────────────────────────────────────────


async def test_demo_mode_needs_no_cloudflare(client, make_user):
    code, h, ph = await _pair(make_user)
    r = await client.post(url(code, "join"), headers=h)
    assert r.status_code == 200
    body = r.json()
    assert body["provider"] == "demo" and body["role"] == "member" and body["ice_servers"] == []
    assert (await client.post(url(code, "join"), headers=ph)).json()["role"] == "pro"


async def test_misconfigured_keys_refuse_to_join(client, make_user, monkeypatch):
    from app.core.config import settings

    monkeypatch.setattr(settings, "cf_realtime_app_id", "only-this-one")
    code, h, _ = await _pair(make_user)
    assert (await client.post(url(code, "join"), headers=h)).status_code == 503


async def test_turn_key_is_optional(client, make_user, cloudflare, monkeypatch):
    from app.core.config import settings

    monkeypatch.setattr(settings, "cf_turn_key_id", "")
    monkeypatch.setattr(settings, "cf_turn_key_token", "")
    code, h, _ = await _pair(make_user)
    r = await client.post(url(code, "join"), headers=h)
    assert r.status_code == 200 and r.json()["provider"] == "cloudflare"
    assert r.json()["ice_servers"] == cf.PUBLIC_STUN
    assert not any(p.startswith("/turn/") for _, p, _ in cloudflare.calls)
    # Half a TURN pair is a mistake, not "no TURN".
    monkeypatch.setattr(settings, "cf_turn_key_id", "turn-id")
    assert (await client.post(url(code, "join"), headers=h)).status_code == 503


async def test_strangers_and_the_window(client, make_user, cloudflare):
    code, h, _ = await _pair(make_user)
    _, stranger = await make_user()
    for step in ("join", "publish", "subscribe", "channel/publish", "leave", "end"):
        r = await client.post(url(code, step), json={"sdp": SDP, "tracks": [{"mid": "0", "kind": "audio"}]},
                              headers=stranger)
        assert r.status_code == 404, step
    assert (await client.get(url(code, "peer"), headers=stranger)).status_code == 404
    later, h2, _ = await _pair(make_user, minutes_from_now=180)
    r = await client.post(url(later, "join"), headers=h2)
    assert r.status_code == 409 and "10 minutes before" in r.json()["detail"]
    # Publishing before joining is refused.
    r = await client.post(url(code, "publish"), json={"sdp": SDP, "tracks": [{"mid": "0", "kind": "audio"}]},
                          headers=h)
    assert r.status_code == 409


async def test_paused_flag_blocks_new_joins(client, make_user, cloudflare):
    from app.core.db import SessionLocal
    from app.modules.admin import service as admin_svc

    code, h, _ = await _pair(make_user)
    async with SessionLocal() as s:
        await admin_svc.set_flag(s, "video_calls", False, None)
        await s.commit()
    try:
        r = await client.post(url(code, "join"), headers=h)
        assert r.status_code == 409 and "paused" in r.json()["detail"]
    finally:
        async with SessionLocal() as s:
            await admin_svc.set_flag(s, "video_calls", True, None)
            await s.commit()


# ── the call ────────────────────────────────────────────────────────────────


async def test_full_call_flow(client, make_user, cloudflare):
    code, h, ph = await _pair(make_user)
    joined, answer = await _connect(client, code, h)
    assert joined["provider"] == "cloudflare" and joined["ice_servers"][1]["username"] == "u"
    assert answer == {"type": "answer", "sdp": "answer-sess1"}
    published = cloudflare.bodies("/tracks/new")[0]
    assert [t["trackName"] for t in published["tracks"]] == ["member-audio", "member-video"]
    # The member waits: the professional isn't here yet.
    peer = (await client.get(url(code, "peer"), headers=h)).json()
    assert peer["present"] is False and peer["published"] is False
    assert (await client.post(url(code, "subscribe"), headers=h)).status_code == 409

    await _connect(client, code, ph)
    peer = (await client.get(url(code, "peer"), headers=h)).json()
    assert peer == {"present": True, "published": True, "chat": True, "kinds": ["audio", "video"],
                    "version": 1, "left": False, "ended": False}
    assert "sess" not in json.dumps(peer)  # the other session ID never leaves the server

    s = await client.post(url(code, "subscribe"), headers=h)
    assert s.status_code == 200
    assert s.json() == {"version": 1, "renegotiate": True, "type": "offer", "sdp": "offer-sess1"}
    pull = cloudflare.bodies("/tracks/new")[-1]["tracks"]
    assert {(t["sessionId"], t["trackName"]) for t in pull} == {("sess2", "pro-audio"), ("sess2", "pro-video")}
    assert (await client.put(url(code, "renegotiate"), json={"sdp": SDP}, headers=h)).status_code == 200
    ch = await client.post(url(code, "channel/subscribe"), headers=h)
    assert ch.status_code == 200 and ch.json()["id"] == 4
    assert cloudflare.bodies("/datachannels/new")[-1]["dataChannels"][0]["sessionId"] == "sess2"

    # Rejoining (a dropped connection) is a new session and a new version.
    await _connect(client, code, ph)
    assert (await client.get(url(code, "peer"), headers=h)).json()["version"] == 2
    assert ("sess2", ["0", "1"]) in cloudflare.closed

    # The member leaves; the professional sees it.
    assert (await client.post(url(code, "leave"), headers=h)).status_code == 200
    assert (await client.get(url(code, "peer"), headers=ph)).json()["left"] is True
    assert ("sess1", ["0", "1"]) in cloudflare.closed


async def test_only_the_professional_ends_the_call(client, make_user, cloudflare):
    code, h, ph = await _pair(make_user)
    await _connect(client, code, h)
    await _connect(client, code, ph)
    assert (await client.post(url(code, "end"), headers=h)).status_code == 403
    assert (await client.post(url(code, "end"), headers=ph)).status_code == 200
    assert (await client.get(url(code, "peer"), headers=h)).json()["ended"] is True
    r = await client.post(url(code, "join"), headers=h)
    assert r.status_code == 409 and "ended" in r.json()["detail"]


async def test_no_sdp_in_the_audit_log(client, make_user, cloudflare):
    from sqlalchemy import select

    from app.core.audit import AuditEntry
    from app.core.db import SessionLocal

    code, h, _ = await _pair(make_user)
    await _connect(client, code, h)
    await client.post(url(code, "leave"), headers=h)
    async with SessionLocal() as s:
        rows = (await s.execute(select(AuditEntry).where(AuditEntry.target_id == code))).scalars().all()
    assert {r.action for r in rows} >= {"care.consultation.joined", "care.consultation.left"}
    assert all("v=0" not in json.dumps(r.meta) for r in rows)


async def test_cloudflare_errors_become_plain_sentences(client, make_user, cloudflare, monkeypatch):
    code, h, _ = await _pair(make_user)
    await client.post(url(code, "join"), headers=h)

    def refuse(_req):
        return httpx.Response(200, json={"errorCode": "invalid_sdp", "errorDescription": "bad"})

    monkeypatch.setattr(cf, "_http", lambda: httpx.AsyncClient(transport=httpx.MockTransport(refuse)))
    r = await client.post(url(code, "publish"), json={"sdp": SDP, "tracks": [{"mid": "0", "kind": "audio"}]},
                          headers=h)
    assert r.status_code == 502 and "video service" in r.json()["detail"]
