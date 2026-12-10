import uuid
from datetime import timedelta

from sqlalchemy import select, update


async def _actions(db, user_id) -> list[str]:
    from app.core.audit import AuditEntry
    rows = (await db.execute(select(AuditEntry.action).where(AuditEntry.actor_id == user_id))).scalars().all()
    return list(rows)


async def test_export_flow(client, db, make_user):
    uid, h = await make_user(first_name="Ira")
    await client.post("/checkins", json={"mood": 4, "note": "a calm day"}, headers=h)
    await client.put("/consents/trends", json={"granted": True}, headers=h)

    r = await client.post("/privacy/exports", headers=h)
    assert r.status_code == 202, r.text
    assert r.json()["status"] == "preparing"
    export_id = r.json()["id"]

    # The background task has run by the time the request returns in tests.
    lst = (await client.get("/privacy/exports", headers=h)).json()
    assert lst["open"]["id"] == export_id and lst["open"]["status"] == "ready"
    assert lst["open"]["expires_at"] is not None
    keys = {i["key"] for i in lst["open"]["included"]}
    assert {"profile", "consents", "check_ins"} <= keys
    assert "insights_shares" not in {i["key"] for i in lst["open"]["not_included"]}

    # One open request at a time.
    again = await client.post("/privacy/exports", headers=h)
    assert again.status_code == 409

    dl = await client.get(f"/privacy/exports/{export_id}/download", headers=h)
    assert dl.status_code == 200
    assert "attachment" in dl.headers["content-disposition"]
    doc = dl.json()
    assert doc["data"]["profile"]["first_name"] == "Ira"
    assert doc["data"]["check_ins"][0]["note"] == "a calm day"
    assert doc["data"]["consents"]["current"]["trends"] is True
    assert "password_hash" not in str(doc)
    assert not any(x["key"] == "insights_shares" for x in doc["not_included_yet"])

    acts = await _actions(db, uid)
    assert "privacy.export_requested" in acts and "privacy.export_downloaded" in acts

    c = await client.post(f"/privacy/exports/{export_id}/cancel", headers=h)
    assert c.json()["status"] == "cancelled"
    gone = await client.get(f"/privacy/exports/{export_id}/download", headers=h)
    assert gone.status_code == 409
    assert (await client.post("/privacy/exports", headers=h)).status_code == 202


async def test_export_expires_after_seven_days(client, db, make_user):
    from app.modules.privacy.models import DataExport
    _, h = await make_user()
    export_id = (await client.post("/privacy/exports", headers=h)).json()["id"]
    await db.execute(update(DataExport).where(DataExport.id == uuid.UUID(export_id))
                     .values(expires_at=DataExport.ready_at - timedelta(days=1)))
    await db.commit()
    got = (await client.get(f"/privacy/exports/{export_id}", headers=h)).json()
    assert got["status"] == "expired"
    assert (await client.get(f"/privacy/exports/{export_id}/download", headers=h)).status_code == 410
    assert (await db.get(DataExport, uuid.UUID(export_id), populate_existing=True)).payload is None


async def test_export_is_private_to_its_owner(client, make_user):
    _, h1 = await make_user()
    _, h2 = await make_user()
    export_id = (await client.post("/privacy/exports", headers=h1)).json()["id"]
    assert (await client.get(f"/privacy/exports/{export_id}", headers=h2)).status_code == 404
    assert (await client.get(f"/privacy/exports/{export_id}/download", headers=h2)).status_code == 404
    assert (await client.post(f"/privacy/exports/{export_id}/cancel", headers=h2)).status_code == 404


async def test_holdings_retention_and_plan(client, make_user):
    _, h = await make_user()
    await client.post("/checkins", json={"mood": 3}, headers=h)
    items = {i["key"]: i for i in (await client.get("/privacy/holdings", headers=h)).json()["items"]}
    assert items["profile"]["count"] == 1
    assert items["check_ins"]["count"] == 1 and items["check_ins"]["summary"] == "1 entry"
    assert items["recordings"]["count"] == 0

    rules = (await client.get("/privacy/retention", headers=h)).json()["rules"]
    assert {"recordings", "account", "exports"} <= {r["key"] for r in rules}

    plan = (await client.get("/privacy/plan", headers=h)).json()
    assert plan["plan"] == "free" and plan["safety_always_free"] is True
    assert (await client.get("/privacy/plan")).status_code == 401


async def test_grants_list_active_professional_access(client, db, make_user):
    from app.modules.care.models import Appointment, SharingGrant
    from app.core.db import utcnow
    cid, h = await make_user()
    pid, _ = await make_user(role="professional", full_name="Dr. Test Person")
    assert (await client.get("/privacy/grants", headers=h)).json()["items"] == []

    a = Appointment(code=f"apt-{uuid.uuid4().hex[:8]}", client_id=cid, professional_id=pid,
                    start=utcnow() + timedelta(days=2), status="upcoming", payment_state="paid")
    db.add(a)
    await db.flush()
    db.add(SharingGrant(appointment_id=a.id, client_id=cid, professional_id=pid,
                        categories=["screening_results"], status="active",
                        expires_at=utcnow() + timedelta(days=60)))
    await db.commit()
    await client.put("/consents/clinical_sharing", json={"granted": True}, headers=h)

    items = (await client.get("/privacy/grants", headers=h)).json()["items"]
    assert len(items) == 1
    assert items[0]["name"] == "Dr. Test Person"
    assert items[0]["categories"] == ["screening_results"] and items[0]["state"] == "active"
    assert items[0]["appointment_code"] == a.code

    # Turning the consent off pauses what they can see.
    await client.put("/consents/clinical_sharing", json={"granted": False}, headers=h)
    items = (await client.get("/privacy/grants", headers=h)).json()["items"]
    assert items[0]["state"] == "paused" and items[0]["categories"] == []


async def test_deletion_status_and_cancel(client, db, make_user):
    uid, h = await make_user()
    st = (await client.get("/privacy/deletion", headers=h)).json()
    assert st["pending"] is False and st["delete_on"] is None
    assert (await client.post("/privacy/deletion/cancel", headers=h)).status_code == 409

    assert (await client.post("/me/delete", json={"reason": "requested"}, headers=h)).status_code == 204
    st = (await client.get("/privacy/deletion", headers=h)).json()
    assert st["pending"] is True and st["can_cancel"] is True
    assert st["delete_on"] > st["requested_at"]

    back = await client.post("/privacy/deletion/cancel", headers=h)
    assert back.status_code == 200 and back.json()["status"] == "active"
    assert "account.deletion_cancelled" in await _actions(db, uid)


async def test_under_age_deletes_at_once(client, db, make_user):
    from app.modules.identity.models import User
    uid, h = await make_user()
    assert (await client.post("/me/delete", json={"reason": "under_age"}, headers=h)).status_code == 204
    assert await db.get(User, uid) is None


async def test_purge_is_admin_only(client, make_user):
    _, h = await make_user()
    assert (await client.post("/privacy/purge", headers=h)).status_code == 403
    _, ah = await make_user(role="admin")
    r = await client.post("/privacy/purge?dry_run=true", headers=ah)
    assert r.status_code == 200 and r.json()["dry_run"] is True and r.json()["deleted"] == 0


async def test_purge_due(client, db, make_user):
    from app.core.db import utcnow
    from app.modules.identity.models import AccountStatus, User
    from app.modules.privacy.service import purge_due

    now = utcnow()
    old_pending, _ = await make_user()       # asked 31 days ago → deleted
    new_pending, _ = await make_user()       # asked 2 days ago → kept
    stale_signup, _ = await make_user()      # never finished, 2 days old → deleted
    fresh_signup, _ = await make_user()      # never finished, 1 hour old → kept
    stale_with_data, h = await make_user()   # never finished but has a check-in → kept
    await client.post("/checkins", json={"mood": 3}, headers=h)
    ok_user, _ = await make_user()           # active and onboarded → kept

    async def set_(uid, **values):
        await db.execute(update(User).where(User.id == uid).values(**values))

    await set_(old_pending, status=AccountStatus.pending_deletion, updated_at=now - timedelta(days=31))
    await set_(new_pending, status=AccountStatus.pending_deletion, updated_at=now - timedelta(days=2))
    await set_(stale_signup, onboarded=False, created_at=now - timedelta(days=2))
    await set_(fresh_signup, onboarded=False, created_at=now - timedelta(hours=1))
    await set_(stale_with_data, onboarded=False, created_at=now - timedelta(days=2))
    await db.commit()

    dry = await purge_due(db, now, dry_run=True)
    assert dry["would_delete"] >= 2 and dry["deleted"] == 0
    assert await db.get(User, old_pending) is not None

    out = await purge_due(db, now)
    assert out["deleted"] >= 2
    db.expire_all()
    exists = {u: await db.get(User, u) is not None for u in
              (old_pending, new_pending, stale_signup, fresh_signup, stale_with_data, ok_user)}
    assert exists == {old_pending: False, new_pending: True, stale_signup: False, fresh_signup: True,
                      stale_with_data: True, ok_user: True}
    # The finished deletion went to cold storage; the empty sign-up did not.
    from app.modules.archive.models import ColdArchive
    archived = set((await db.execute(select(ColdArchive.user_id))).scalars())
    assert old_pending in archived and stale_signup not in archived


async def test_preferences_are_validated_and_stored(client, make_user):
    _, h = await make_user()
    d = (await client.get("/privacy/preferences", headers=h)).json()
    assert d["accessibility"]["text_scale"] == 1.0 and d["notifications"]["slots"]["morning"]["on"] is True

    prefs = {"pause_all": True,
             "slots": {"morning": {"on": True, "time": "07:30"}, "evening": {"on": False, "time": "18:30"}},
             "quiet_hours": {"on": True, "start": "23:00", "end": "06:30"},
             "topics": {"appointments": True, "companion": False}}
    r = await client.put("/privacy/preferences/notifications", json=prefs, headers=h)
    assert r.status_code == 200, r.text
    me = (await client.get("/me", headers=h)).json()
    assert me["profile"]["notifications"]["slots"]["morning"]["time"] == "07:30"
    assert me["profile"]["notifications"]["pause_all"] is True

    bad = dict(prefs, quiet_hours={"on": True, "start": "25:00", "end": "06:30"})
    assert (await client.put("/privacy/preferences/notifications", json=bad, headers=h)).status_code == 422
    assert (await client.put("/privacy/preferences/accessibility", json={"text_scale": 9}, headers=h)).status_code == 422
    assert (await client.put("/privacy/preferences/other", json={}, headers=h)).status_code == 404

    a = await client.put("/privacy/preferences/accessibility",
                         json={"text_scale": 1.3, "reduce_motion": True, "high_contrast": True}, headers=h)
    assert a.json()["value"]["text_scale"] == 1.3 and a.json()["value"]["captions"] is True
    me = (await client.get("/me", headers=h)).json()
    assert me["profile"]["accessibility"]["reduce_motion"] is True
    assert "notifications" in me["profile"]  # other keys are kept
