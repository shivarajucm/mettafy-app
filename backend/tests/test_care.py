"""Member care: discovery, slots, booking conflicts, payment placeholder,
cancel/reschedule window, join window, sharing consent, feedback, care plan."""

import uuid
from datetime import datetime, timedelta

from app.core.db import SessionLocal, utcnow

# ── helpers (also used by test_professional.py) ─────────────────────────────


async def make_pro(make_user, kind: str = "psychiatrist", name: str = "Dr. Test Pro", verified: bool = True):
    """A verified professional who works all day, every day (no notice)."""
    from app.modules.care.models import AvailabilityRule, ProfessionalProfile

    uid, h = await make_user(role="professional", first_name=name.split()[-1], full_name=name)
    slug = f"pro-{uid.hex[:10]}"
    async with SessionLocal() as s:
        s.add(ProfessionalProfile(
            user_id=uid, slug=slug, kind=kind, credentials="MD", verified=verified,
            languages=["English", "Hindi"], modes=["video", "audio"], fees={"video": 1500, "audio": 900},
            fee_inr=1500, session_minutes=50, buffer_minutes=10, notice_hours=0, window_weeks=4,
            gender="woman", city="Bengaluru",
        ))
        for d in range(7):
            s.add(AvailabilityRule(professional_id=uid, weekday=d, start_min=0, end_min=24 * 60))
        await s.commit()
    return uid, h, slug


async def slot_after(client, h, slug, hours: float, until: float | None = None) -> str:
    rows = (await client.get(f"/care/professionals/{slug}/slots", params={"days": 5}, headers=h)).json()
    lo = utcnow() + timedelta(hours=hours)
    hi = utcnow() + timedelta(hours=until) if until else None
    for r in rows:
        t = datetime.fromisoformat(r["start"])
        if not r["taken"] and t >= lo and (hi is None or t <= hi):
            return r["start"]
    raise AssertionError("no slot")


async def consent(client, h, purpose="clinical_sharing", granted=True):
    r = await client.put(f"/consents/{purpose}", json={"granted": granted}, headers=h)
    assert r.status_code == 200, r.text


async def book_paid(client, h, slug, start, share=None, note=""):
    r = await client.post("/care/appointments", json={
        "professional": slug, "start": start, "mode": "video", "share": share or [], "note": note}, headers=h)
    assert r.status_code == 201, r.text
    code = r.json()["id"]
    p = await client.post(f"/care/appointments/{code}/payment", json={"outcome": "success"}, headers=h)
    assert p.status_code == 200 and p.json()["status"] == "upcoming", p.text
    return code


async def insert_appointment(client_id, pro_id, start, minutes=50, status="upcoming"):
    from app.modules.care.service import ensure_relationship
    from app.modules.care.models import Appointment

    async with SessionLocal() as s:
        code = f"apt-t{uuid.uuid4().hex[:6]}"
        s.add(Appointment(code=code, client_id=client_id, professional_id=pro_id, start=start, minutes=minutes,
                          status=status, payment_state="paid", fee_inr=1500))
        await ensure_relationship(s, pro_id, client_id)
        await s.commit()
        return code


# ── discovery ───────────────────────────────────────────────────────────────


async def test_discovery_scope_and_counsellor_is_not_a_clinician(client, make_user):
    _, h = await make_user()
    _, _, c_slug = await make_pro(make_user, kind="counsellor", name="Sara Counsel")
    _, _, hidden = await make_pro(make_user, kind="psychiatrist", name="Dr. Unverified", verified=False)
    r = await client.get("/care/professionals", params={"kind": "counsellor"}, headers=h)
    assert r.status_code == 200
    card = next(p for p in r.json() if p["id"] == c_slug)
    assert card["is_clinician"] is False
    assert "Not a clinician" in card["scope"]
    assert card["kind_label"] == "Counsellor"
    all_ids = [p["id"] for p in (await client.get("/care/professionals", headers=h)).json()]
    assert hidden not in all_ids
    assert (await client.get(f"/care/professionals/{hidden}", headers=h)).status_code == 404
    # Filters: language and fee
    r = await client.get("/care/professionals", params={"language": "Tamil"}, headers=h)
    assert c_slug not in [p["id"] for p in r.json()]
    r = await client.get("/care/professionals", params={"q": "counsel bengaluru", "fee_max": 2000}, headers=h)
    assert c_slug in [p["id"] for p in r.json()]


# ── booking ────────────────────────────────────────────────────────────────


async def test_slot_taken_returns_409(client, make_user):
    _, slug = (await make_pro(make_user))[::2]
    _, a = await make_user(first_name="A")
    _, b = await make_user(first_name="B")
    start = await slot_after(client, a, slug, 30)
    first = await client.post("/care/appointments", json={"professional": slug, "start": start}, headers=a)
    assert first.status_code == 201
    assert first.json()["status"] == "pending_payment"  # held while paying
    second = await client.post("/care/appointments", json={"professional": slug, "start": start}, headers=b)
    assert second.status_code == 409
    assert "just booked" in second.json()["detail"]
    slots = (await client.get(f"/care/professionals/{slug}/slots", params={"days": 5}, headers=b)).json()
    mine = (await client.get(f"/care/professionals/{slug}/slots", params={"days": 5}, headers=a)).json()
    assert next(s for s in slots if s["start"] == start)["taken"] is True
    assert next(s for s in mine if s["start"] == start)["mine"] is True
    # A time that isn't a slot at all
    bad = await client.post("/care/appointments", json={"professional": slug, "start": "2026-01-01T03:17:00+05:30"},
                            headers=b)
    assert bad.status_code == 400


async def test_payment_pending_then_confirmed(client, make_user):
    _, _, slug = await make_pro(make_user)
    _, h = await make_user()
    start = await slot_after(client, h, slug, 30)
    code = (await client.post("/care/appointments", json={"professional": slug, "start": start}, headers=h)).json()["id"]
    r = await client.post(f"/care/appointments/{code}/payment", json={"outcome": "pending"}, headers=h)
    assert r.json()["status"] == "pending_payment" and r.json()["payment_state"] == "pending"
    r = await client.post(f"/care/appointments/{code}/payment", json={"outcome": "failed"}, headers=h)
    assert r.json()["payment_state"] == "failed"
    r = await client.post(f"/care/appointments/{code}/payment", json={"outcome": "success"}, headers=h)
    assert r.json()["status"] == "upcoming" and r.json()["payment_state"] == "paid"
    # Free member: the listed fee, through a demo billing order (see test_billing for Pro).
    assert r.json()["pricing"]["you_pay_inr"] == r.json()["fee_inr"] == 1500
    listed = (await client.get("/care/appointments", headers=h)).json()
    assert [a["id"] for a in listed] == [code]
    assert listed[0]["professional"]["id"] == slug


async def test_payment_that_clears_after_the_start_is_refunded(client, make_user, monkeypatch):
    """A pending payment (UPI, say) that only clears once the session time
    has begun: the booking is cancelled, the money refunded, the member told."""
    from sqlalchemy import select

    from app.modules.care import service as svc
    from app.modules.notifications.models import Notification

    _, _, slug = await make_pro(make_user)
    uid, h = await make_user()
    start = await slot_after(client, h, slug, 30)
    code = (await client.post("/care/appointments", json={"professional": slug, "start": start}, headers=h)).json()["id"]
    r = await client.post(f"/care/appointments/{code}/payment", json={"outcome": "pending"}, headers=h)
    assert r.json()["payment_state"] == "pending"

    later = datetime.fromisoformat(start) + timedelta(minutes=5)
    monkeypatch.setattr(svc, "now", lambda: later)
    r = await client.post(f"/care/appointments/{code}/payment/check", headers=h)  # demo: pending clears now
    assert r.status_code == 200
    assert r.json()["status"] == "cancelled" and r.json()["payment_state"] == "refunded"
    order = next(o for o in (await client.get("/billing/orders", headers=h)).json()["items"] if o["reference"] == code)
    assert order["status"] == "refunded"
    async with SessionLocal() as s:
        titles = (await s.execute(select(Notification.title).where(Notification.user_id == uid))).scalars().all()
    assert svc.LATE_TITLE in titles
    # It can't be joined, and paying again is refused.
    assert (await client.get(f"/care/appointments/{code}/join", headers=h)).status_code == 409
    assert (await client.post(f"/care/appointments/{code}/payment", json={"outcome": "success"},
                              headers=h)).status_code == 409


async def test_paying_after_the_start_is_refused(client, make_user, monkeypatch):
    from app.modules.care import service as svc

    _, _, slug = await make_pro(make_user)
    _, h = await make_user()
    start = await slot_after(client, h, slug, 30)
    code = (await client.post("/care/appointments", json={"professional": slug, "start": start}, headers=h)).json()["id"]
    monkeypatch.setattr(svc, "now", lambda: datetime.fromisoformat(start) + timedelta(minutes=1))
    r = await client.post(f"/care/appointments/{code}/payment", json={"outcome": "success"}, headers=h)
    assert r.status_code == 409 and "has passed" in r.json()["detail"]
    apt = (await client.get(f"/care/appointments/{code}", headers=h)).json()
    assert apt["status"] == "cancelled" and apt["payment_state"] == "unpaid"
    order = [o for o in (await client.get("/billing/orders", headers=h)).json()["items"] if o["reference"] == code]
    assert all(o["status"] != "paid" for o in order)


async def test_cancel_window_and_reschedule(client, make_user):
    _, _, slug = await make_pro(make_user)
    _, h = await make_user()
    far = await book_paid(client, h, slug, await slot_after(client, h, slug, 48))
    near = await book_paid(client, h, slug, await slot_after(client, h, slug, 2, 20))
    # Reschedule: free outside 24 h; inside 24 h only once.
    new = await slot_after(client, h, slug, 72)
    r = await client.post(f"/care/appointments/{far}/reschedule", json={"start": new}, headers=h)
    assert r.status_code == 200 and r.json()["start"] == new
    near2 = await slot_after(client, h, slug, 2, 20)
    r = await client.post(f"/care/appointments/{near}/reschedule", json={"start": near2}, headers=h)
    assert r.status_code == 200
    taken = await client.post(f"/care/appointments/{near}/reschedule", json={"start": new}, headers=h)
    assert taken.status_code == 409  # `new` is held by `far`
    r = await client.post(f"/care/appointments/{near}/reschedule",
                          json={"start": await slot_after(client, h, slug, 80)}, headers=h)
    assert r.status_code == 409 and "once" in r.json()["detail"]
    # Cancel: free (refund) outside 24 h, no refund inside.
    r = await client.post(f"/care/appointments/{far}/cancel", headers=h)
    assert r.status_code == 200 and r.json()["refund"] is True and r.json()["status"] == "cancelled"
    r = await client.post(f"/care/appointments/{near}/cancel", headers=h)
    assert r.json()["refund"] is False
    assert (await client.post(f"/care/appointments/{near}/cancel", headers=h)).status_code == 409


async def test_join_window(client, make_user):
    pro_id, ph, _ = await make_pro(make_user)
    uid, h = await make_user()
    _, stranger = await make_user()
    soon = await insert_appointment(uid, pro_id, utcnow() + timedelta(minutes=5))
    later = await insert_appointment(uid, pro_id, utcnow() + timedelta(hours=3))
    done = await insert_appointment(uid, pro_id, utcnow() - timedelta(hours=3))
    ok = await client.get(f"/care/appointments/{soon}/join", headers=h)
    assert ok.status_code == 200 and ok.json()["room"].endswith(soon)
    assert (await client.get(f"/care/appointments/{soon}/join", headers=ph)).status_code == 200
    closed = await client.get(f"/care/appointments/{later}/join", headers=h)
    assert closed.status_code == 409 and "10 minutes before" in closed.json()["detail"]
    assert (await client.get(f"/care/appointments/{done}/join", headers=h)).status_code == 409
    assert (await client.get(f"/care/appointments/{soon}/join", headers=stranger)).status_code == 404
    apt = (await client.get(f"/care/appointments/{soon}", headers=h)).json()
    assert apt["join_open"] is True


async def test_sharing_needs_consent_and_is_revocable(client, make_user):
    _, _, slug = await make_pro(make_user)
    _, h = await make_user()
    start = await slot_after(client, h, slug, 30)
    r = await client.post("/care/appointments", json={"professional": slug, "start": start,
                                                      "share": ["screening_results"]}, headers=h)
    assert r.status_code == 403 and "privacy settings" in r.json()["detail"]
    await consent(client, h)
    code = await book_paid(client, h, slug, start, share=["screening_results", "trends"])
    a = (await client.get(f"/care/appointments/{code}", headers=h)).json()
    assert a["share"]["status"] == "active" and a["share"]["categories"] == ["screening_results", "trends"]
    r = await client.put(f"/care/appointments/{code}/sharing", json={"categories": ["trends"], "status": "paused"},
                         headers=h)
    assert r.json()["share"]["status"] == "paused"
    bad = await client.put(f"/care/appointments/{code}/sharing", json={"categories": ["voice"]}, headers=h)
    assert bad.status_code == 422


async def test_feedback_after_session_and_care_plan_tasks(client, make_user):
    from app.modules.care.models import CarePlan, CarePlanTask

    pro_id, _, _ = await make_pro(make_user)
    uid, h = await make_user()
    past = await insert_appointment(uid, pro_id, utcnow() - timedelta(days=2))
    future = await insert_appointment(uid, pro_id, utcnow() + timedelta(days=2))
    assert (await client.post(f"/care/appointments/{future}/feedback", json={"rating": "helpful"},
                              headers=h)).status_code == 409
    r = await client.post(f"/care/appointments/{past}/feedback",
                          json={"rating": "mixed", "comment": "Felt rushed", "concern": True}, headers=h)
    assert r.status_code == 201 and r.json()["concern_logged"] is True
    assert (await client.post(f"/care/appointments/{past}/feedback", json={"rating": "helpful"},
                              headers=h)).status_code == 409
    assert (await client.get("/care/plan", headers=h)).json() is None
    async with SessionLocal() as s:
        plan = CarePlan(client_id=uid, professional_id=pro_id, title="Sleep", shared=True)
        s.add(plan)
        await s.flush()
        mine = CarePlanTask(plan_id=plan.id, title="Wind-down", owner="client")
        theirs = CarePlanTask(plan_id=plan.id, title="Review", owner="clinician")
        hidden = CarePlanTask(plan_id=plan.id, title="Private", owner="clinician", visible_to_client=False)
        s.add_all([mine, theirs, hidden])
        await s.commit()
    plan = (await client.get("/care/plan", headers=h)).json()
    assert [t["title"] for t in plan["tasks"]] == ["Wind-down", "Review"]
    assert plan["author"]["is_clinician"] is True
    r = await client.post(f"/care/plan/tasks/{mine.id}/toggle", headers=h)
    assert r.json()["done"] is True
    assert (await client.post(f"/care/plan/tasks/{theirs.id}/toggle", headers=h)).status_code == 403
    assert (await client.post(f"/care/plan/tasks/{hidden.id}/toggle", headers=h)).status_code == 404


async def test_safety_screen_on_member_text(client, make_user):
    pro_id, _, slug = await make_pro(make_user)
    uid, h = await make_user()
    await insert_appointment(uid, pro_id, utcnow() + timedelta(days=3))
    r = await client.post(f"/care/messages/{slug}", json={"text": "I want to end my life"}, headers=h)
    assert r.status_code == 201
    assert r.json()["safety"]["tier"] == 1


async def test_next_appointment_for_home(client, db, make_user):
    from app.modules.care.service import next_appointment

    pro_id, _, slug = await make_pro(make_user)
    uid, h = await make_user()
    assert await next_appointment(db, uid) is None
    await insert_appointment(uid, pro_id, utcnow() - timedelta(days=1))
    code = await insert_appointment(uid, pro_id, utcnow() + timedelta(days=2))
    nxt = await next_appointment(db, uid)
    assert nxt["id"] == code and nxt["within_7_days"] is True
    assert nxt["professional_user_id"] == str(pro_id)
