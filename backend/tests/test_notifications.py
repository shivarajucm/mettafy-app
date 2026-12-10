async def _seed(db, uid, n=3):
    from app.modules.notifications.service import notify
    for i in range(n):
        await notify(db, uid, kind=["care", "routine", "weird"][i % 3], title=f"Note {i}", body="b", route="/home")
    await db.commit()


async def test_list_and_mark_read(client, db, make_user):
    uid, h = await make_user()
    await _seed(db, uid)
    r = (await client.get("/notifications", headers=h)).json()
    assert r["unread"] == 3 and len(r["items"]) == 3
    assert {x["kind"] for x in r["items"]} == {"care", "routine", "system"}  # unknown kinds → system
    first = r["items"][0]["id"]
    one = await client.post(f"/notifications/{first}/read", headers=h)
    assert one.status_code == 200 and one.json()["unread"] is False
    assert (await client.get("/notifications", headers=h)).json()["unread"] == 2
    unread = (await client.get("/notifications", params={"unread_only": True}, headers=h)).json()
    assert len(unread["items"]) == 2


async def test_mark_all_read(client, db, make_user):
    uid, h = await make_user()
    await _seed(db, uid)
    r = await client.post("/notifications/read-all", headers=h)
    assert r.json()["marked"] == 3
    assert (await client.get("/notifications", headers=h)).json()["unread"] == 0


async def test_cannot_touch_someone_elses(client, db, make_user):
    a, _ = await make_user()
    _, hb = await make_user()
    await _seed(db, a, 1)
    from sqlalchemy import select

    from app.modules.notifications.models import Notification
    nid = (await db.execute(select(Notification.id).where(Notification.user_id == a))).scalar_one()
    assert (await client.post(f"/notifications/{nid}/read", headers=hb)).status_code == 404
    assert (await client.get("/notifications", headers=hb)).json()["items"] == []
