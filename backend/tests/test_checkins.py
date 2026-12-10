from datetime import date, timedelta


async def test_save_and_resave_same_day(client, make_user):
    _, h = await make_user()
    day = date.today().isoformat()
    r = await client.post("/checkins", json={"mood": 3, "sleep": 2, "day": day}, headers=h)
    assert r.status_code == 201, r.text
    assert r.json()["mood"] == 3 and r.json()["sleep_hours"] == 7.0 and r.json()["safety"] is None
    r2 = await client.post("/checkins", json={"mood": 4, "energy": 1, "note": "Nice walk", "day": day}, headers=h)
    assert r2.status_code == 200
    assert r2.json()["id"] == r.json()["id"]
    assert r2.json()["mood"] == 4 and r2.json()["sleep"] is None  # re-saving replaces the answers
    today = (await client.get("/checkins/today", params={"day": day}, headers=h)).json()
    assert today["note"] == "Nice walk"


async def test_today_is_null_without_checkin(client, make_user):
    _, h = await make_user()
    r = await client.get("/checkins/today", headers=h)
    assert r.status_code == 200 and r.json() is None


async def test_validation(client, make_user):
    _, h = await make_user()
    assert (await client.post("/checkins", json={"mood": 6}, headers=h)).status_code == 422
    assert (await client.post("/checkins", json={"mood": 3, "sleep": 4}, headers=h)).status_code == 422
    future = (date.today() + timedelta(days=5)).isoformat()
    assert (await client.post("/checkins", json={"mood": 3, "day": future}, headers=h)).status_code == 422


async def test_range_and_put(client, make_user):
    _, h = await make_user()
    today = date.today()
    for back, mood in [(0, 4), (2, 2), (9, 3)]:
        d = (today - timedelta(days=back)).isoformat()
        r = await client.put(f"/checkins/{d}", json={"mood": mood}, headers=h)
        assert r.status_code == 200, r.text
    r = (await client.get("/checkins", params={"days": 7, "until": today.isoformat()}, headers=h)).json()
    assert [x["mood"] for x in r["items"]] == [2, 4]  # oldest first, 9 days ago excluded
    r = (await client.get("/checkins", params={"days": 28}, headers=h)).json()
    assert len(r["items"]) == 3


async def test_tier1_note_records_safety_event_and_saves(client, db, make_user):
    from sqlalchemy import select

    from app.modules.safety.models import SafetyEvent
    uid, h = await make_user()
    r = await client.post("/checkins", json={"mood": 1, "note": "I want to end my life"}, headers=h)
    assert r.status_code == 201
    body = r.json()
    assert body["safety"]["tier"] == 1
    assert any(x["number"] == "14416" for x in body["safety"]["resources"])
    assert body["note"] == "I want to end my life"  # still saved
    # Saving the same words again doesn't raise a second event.
    await client.post("/checkins", json={"mood": 2, "note": "I want to end my life"}, headers=h)
    events = (await db.execute(select(SafetyEvent).where(SafetyEvent.user_id == uid))).scalars().all()
    assert len(events) == 1 and events[0].source == "check_in" and events[0].tier == 1


async def test_people_only_see_their_own(client, make_user):
    _, a = await make_user()
    _, b = await make_user()
    await client.post("/checkins", json={"mood": 5, "note": "mine"}, headers=a)
    r = (await client.get("/checkins", params={"days": 7}, headers=b)).json()
    assert r["items"] == []


async def test_members_only(client, make_user):
    _, pro = await make_user(role="professional")
    assert (await client.get("/checkins/today", headers=pro)).status_code == 403
    assert (await client.get("/checkins/today")).status_code == 401


async def test_delete_checkins(client, make_user):
    _, h = await make_user()
    await client.put("/checkins/2026-12-01", json={"mood": 3}, headers=h)
    await client.put("/checkins/2026-12-02", json={"mood": 4}, headers=h)
    assert (await client.delete("/checkins/2026-12-01", headers=h)).status_code == 204
    assert (await client.delete("/checkins/2026-12-01", headers=h)).status_code == 404
    assert (await client.delete("/checkins", headers=h)).status_code == 204
    r = (await client.get("/checkins", params={"start": "2026-11-01", "end": "2026-12-31"}, headers=h)).json()
    assert not r.get("items", r.get("days", []))
