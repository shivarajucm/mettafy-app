import os

import pyotp


async def test_register_and_me(client):
    r = await client.post("/auth/register", json={
        "email": "new.person@mettafy.test", "password": "a-long-password-1",
        "first_name": "Asha", "confirm_adult": True})
    assert r.status_code == 201, r.text
    tok = r.json()["access_token"]
    me = await client.get("/me", headers={"Authorization": f"Bearer {tok}"})
    assert me.json()["first_name"] == "Asha"
    assert me.json()["onboarded"] is False


async def test_adults_only(client):
    r = await client.post("/auth/register", json={
        "email": "minor@mettafy.test", "password": "a-long-password-1",
        "first_name": "X", "confirm_adult": False})
    assert r.status_code == 422


async def test_professional_needs_code(client, db):
    from app.core.security import hash_password
    from app.modules.identity.models import Role, User
    secret = pyotp.random_base32()
    db.add(User(email="doc@mettafy.test", password_hash=hash_password("doctor-password-1"),
                role=Role.professional, first_name="D", full_name="Dr D", totp_secret=secret, mfa_enabled=True))
    await db.commit()
    r = await client.post("/auth/login", json={"email": "doc@mettafy.test", "password": "doctor-password-1",
                                               "role": "professional"})
    assert r.json()["mfa_required"] is True and r.json()["access_token"] is None
    bad = await client.post("/auth/mfa", json={"ticket": r.json()["mfa_ticket"], "code": "000000"})
    assert bad.status_code == 401
    ok = await client.post("/auth/mfa", json={"ticket": r.json()["mfa_ticket"],
                                              "code": pyotp.TOTP(secret).now()})
    assert ok.status_code == 200 and ok.json()["user"]["role"] == "professional"
    # The member door doesn't open for a professional account.
    wrong = await client.post("/auth/login", json={"email": "doc@mettafy.test", "password": "doctor-password-1"})
    assert wrong.status_code == 401


async def test_consent_is_recorded_and_revocable(client, make_user):
    _, h = await make_user()
    await client.put("/consents/audio", json={"granted": True}, headers=h)
    await client.put("/consents/audio", json={"granted": False}, headers=h)
    r = (await client.get("/consents", headers=h)).json()
    assert r["current"]["audio"] is False
    assert [x["granted"] for x in r["history"] if x["purpose"] == "audio"] == [False, True]


async def test_audit_chain_intact(client, db, make_user):
    from app.core.audit import verify_chain
    _, h = await make_user()
    await client.put("/consents/trends", json={"granted": True}, headers=h)
    ok, n = await verify_chain(db)
    assert ok and n > 0


async def test_crisis_resources_need_no_sign_in(client):
    r = await client.get("/safety/resources")
    assert r.status_code == 200
    assert any(x["number"] == "14416" for x in r.json()["resources"])


def test_safety_screen():
    from app.ai.safety import screen
    assert screen("I want to end my life").tier == 1
    assert screen("I feel hopeless lately").tier == 2
    assert screen("I slept badly but I'm okay").tier == 0


async def test_under_age_account_is_removed(client, db):
    from app.modules.identity.models import User
    r = await client.post("/auth/register", json={
        "email": "young@mettafy.test", "password": "a-long-password-1",
        "first_name": "Y", "confirm_adult": True})
    h = {"Authorization": f"Bearer {r.json()['access_token']}"}
    assert (await client.post("/me/delete", json={"reason": "under_age"}, headers=h)).status_code == 204
    assert await db.get(User, __import__("uuid").UUID(r.json()["user"]["id"])) is None
    assert (await client.get("/me", headers=h)).status_code == 401


async def test_refresh_allowed_while_deletion_pending(client, make_user):
    _, h = await make_user()
    login = (await client.get("/me", headers=h)).json()
    assert login["status"] == "active" and login["created_at"]
    reg = await client.post("/auth/register", json={
        "email": "pending@mettafy.test", "password": "Long-enough-pass-1", "first_name": "Pat", "confirm_adult": True})
    tok = reg.json()
    hh = {"Authorization": f"Bearer {tok['access_token']}"}
    assert (await client.post("/me/delete", json={"reason": "requested"}, headers=hh)).status_code == 204
    r = await client.post("/auth/refresh", json={"refresh_token": tok["refresh_token"]})
    assert r.status_code == 200
    assert (await client.get("/me", headers=hh)).json()["status"] == "pending_deletion"


async def test_mfa_setup_guard_and_disable(client, make_user):
    import pyotp
    _, h = await make_user()
    sec = (await client.post("/me/mfa/setup", headers=h)).json()["secret"]
    assert (await client.post("/me/mfa/confirm", json={"code": pyotp.TOTP(sec).now()}, headers=h)).status_code == 200
    assert (await client.post("/me/mfa/setup", headers=h)).status_code == 409
    assert (await client.post("/me/mfa/disable", json={"code": "000000"}, headers=h)).status_code == 400
    r = await client.post("/me/mfa/disable", json={"code": pyotp.TOTP(sec).now()}, headers=h)
    assert r.status_code == 200 and r.json()["mfa_enabled"] is False


async def test_mfa_disable_refused_for_professional(client, make_user):
    _, h = await make_user(role="professional")
    assert (await client.post("/me/mfa/disable", json={"code": "1"}, headers=h)).status_code == 403


async def test_audit_chain_survives_concurrent_writers(db):
    """Many audit writers at once still produce one unbroken chain."""
    import asyncio
    from app.core.audit import audit, verify_chain
    from app.core.db import SessionLocal

    async def one(i):
        async with SessionLocal() as s:
            await audit(s, "test.concurrent", meta={"i": i})
            await asyncio.sleep(0.01)
            await s.commit()

    await asyncio.gather(*(one(i) for i in range(12)))
    intact, n = await verify_chain(db)
    assert intact and n >= 12
