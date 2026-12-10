"""Deleted accounts go to cold storage and can be restored."""

from datetime import timedelta

from sqlalchemy import func, select


async def _register(client, email):
    r = await client.post("/auth/register", json={
        "email": email, "password": "a-long-password-1", "first_name": "Noor", "confirm_adult": True})
    assert r.status_code == 201, r.text
    return {"Authorization": f"Bearer {r.json()['access_token']}"}


async def _archive_now(db, email):
    """What the hourly job does once the 30-day window ends (that path is
    covered by test_privacy.test_purge_due)."""
    from app.modules.archive.service import archive_user
    from app.modules.identity.models import User

    u = await db.scalar(select(User).where(User.email == email))
    uid = u.id
    await archive_user(db, u, reason="deletion_window_ended")
    await db.commit()
    db.expire_all()
    return uid


async def test_delete_archive_sign_in_restore(client, db):
    from app.modules.archive.models import ColdArchive
    from app.modules.checkins.models import CheckIn
    from app.modules.identity.models import User

    email = "restore-me@mettafy.test"
    h = await _register(client, email)
    await client.post("/me/onboarding", json={}, headers=h)
    assert (await client.post("/checkins", json={"mood": 4, "note": "kept safe"}, headers=h)).status_code < 300
    await client.put("/consents/trends", json={"granted": True}, headers=h)
    assert (await client.post("/me/delete", json={"reason": "other"}, headers=h)).status_code == 204

    uid = await _archive_now(db, email)
    assert await db.get(User, uid) is None
    assert await db.scalar(select(func.count()).select_from(CheckIn).where(CheckIn.user_id == uid)) == 0
    arc = await db.scalar(select(ColdArchive).where(ColdArchive.user_id == uid))
    assert arc is not None and arc.row_count >= 3

    # Same email can't make a second account while the first is restorable.
    again = await client.post("/auth/register", json={
        "email": email, "password": "another-password-2", "first_name": "X", "confirm_adult": True})
    assert again.status_code == 409

    wrong = await client.post("/auth/login", json={"email": email, "password": "nope-nope-nope"})
    assert wrong.status_code == 401
    r = await client.post("/auth/login", json={"email": email, "password": "a-long-password-1"})
    assert r.status_code == 200, r.text
    body = r.json()
    assert body["restore_available"] is True and body["access_token"] is None

    r = await client.post("/auth/restore", json={"ticket": body["restore_ticket"]})
    assert r.status_code == 200, r.text
    h2 = {"Authorization": f"Bearer {r.json()['access_token']}"}
    me = (await client.get("/me", headers=h2)).json()
    assert me["id"] == str(uid) and me["first_name"] == "Noor"
    db.expire_all()
    note = await db.scalar(select(CheckIn.note).where(CheckIn.user_id == uid))
    assert note == "kept safe"
    assert (await db.get(User, uid)).status.value == "active"
    assert await db.scalar(select(func.count()).select_from(ColdArchive).where(ColdArchive.user_id == uid)) == 0
    consents = (await client.get("/consents", headers=h2)).json()
    assert "trends" in str(consents)

    # The ticket is single use: the bundle is gone.
    assert (await client.post("/auth/restore", json={"ticket": body["restore_ticket"]})).status_code == 404


async def test_staff_can_list_restore_and_erase(client, db, make_user):
    from app.modules.archive.models import ColdArchive

    _, admin = await make_user("admin")
    _, consumer = await make_user()
    email = "erase-me@mettafy.test"
    h = await _register(client, email)
    await client.post("/me/delete", json={"reason": "other"}, headers=h)
    uid = await _archive_now(db, email)

    assert (await client.get("/admin/archives", headers=consumer)).status_code == 403
    items = (await client.get(f"/admin/archives?email={email}", headers=admin)).json()["items"]
    assert len(items) == 1 and items[0]["user_id"] == str(uid)

    short = await client.post(f"/admin/archives/{items[0]['id']}/erase", json={"reason": "x"}, headers=admin)
    assert short.status_code == 422
    r = await client.post(f"/admin/archives/{items[0]['id']}/erase",
                          json={"reason": "Erasure request by email, ticket 42"}, headers=admin)
    assert r.status_code == 204
    db.expire_all()
    assert await db.scalar(select(func.count()).select_from(ColdArchive).where(ColdArchive.user_id == uid)) == 0
    # Erased for good: signing in no longer offers a restore.
    r = await client.post("/auth/login", json={"email": email, "password": "a-long-password-1"})
    assert r.status_code == 401


async def test_cold_storage_limit_expires_old_bundles(client, db, monkeypatch):
    from app.core.config import settings
    from app.core.db import utcnow
    from app.modules.archive import service
    from app.modules.archive.models import ColdArchive

    email = "expire-me@mettafy.test"
    h = await _register(client, email)
    await client.post("/me/delete", json={"reason": "other"}, headers=h)
    uid = await _archive_now(db, email)

    assert await service.expire(db, utcnow() + timedelta(days=5000)) == 0  # 0 = no limit
    monkeypatch.setattr(settings, "cold_storage_days", 365)
    assert await service.expire(db, utcnow() + timedelta(days=100)) == 0
    assert await service.expire(db, utcnow() + timedelta(days=366)) >= 1
    await db.commit()
    assert await db.scalar(select(func.count()).select_from(ColdArchive).where(ColdArchive.user_id == uid)) == 0
