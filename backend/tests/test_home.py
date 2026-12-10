from datetime import date, timedelta

from app.modules.home.service import Assessment, Lead, Signals, choose_lead, hours_label

T = date(2026, 12, 6)


def test_lead_rules():
    s = lambda **kw: Signals(**({"today": T, "joined": T, "checkins": 0, "last_checkin": None} | kw))  # noqa: E731
    assert choose_lead(s()) == (Lead.newUser, "joined_recently_no_checkins")
    assert choose_lead(s(joined=T - timedelta(days=30)))[0] == Lead.inactive
    assert choose_lead(s(checkins=4, last_checkin=T - timedelta(days=1)))[0] == Lead.returning
    assert choose_lead(s(checkins=4, last_checkin=T - timedelta(days=8)))[0] == Lead.inactive
    assert choose_lead(s(checkins=4, last_checkin=T, appointment_soon=True))[0] == Lead.appointment
    assert choose_lead(s(assessment=Assessment.in_progress))[0] == Lead.incomplete
    assert choose_lead(s(assessment=Assessment.completed))[0] == Lead.completed
    # A professional-review suggestion comes first.
    assert choose_lead(s(appointment_soon=True, assessment=Assessment.review))[0] == Lead.review


def test_hours_label():
    assert hours_label(6.8333) == "6 h 50 m"
    assert hours_label(None) is None


async def test_summary_new_member(client, make_user):
    _, h = await make_user(first_name="Asha")
    r = await client.get("/home/summary", headers=h)
    assert r.status_code == 200, r.text
    j = r.json()
    assert j["lead"] == "newUser" and j["rule"] == "joined_recently_no_checkins"
    assert j["first_name"] == "Asha"
    assert j["week"]["check_ins"] == 0 and j["week"]["average_sleep"] is None
    assert j["today_mood"] is None


async def test_summary_after_checkins(client, make_user):
    _, h = await make_user()
    today = date.today()
    await client.put(f"/checkins/{today.isoformat()}", json={"mood": 4, "sleep": 3}, headers=h)
    await client.put(f"/checkins/{(today - timedelta(days=1)).isoformat()}", json={"mood": 2, "sleep": 1}, headers=h)
    await client.put(f"/checkins/{(today - timedelta(days=10)).isoformat()}", json={"mood": 3}, headers=h)
    j = (await client.get("/home/summary", params={"day": today.isoformat()}, headers=h)).json()
    assert j["lead"] == "returning"
    w = j["week"]
    assert w["check_ins"] == 2 and w["days"] == 7 and w["practice_minutes"] == 0
    assert w["average_sleep_hours"] == round((7.75 + 6.0) / 2, 2)
    assert [m["mood"] for m in w["mood"]][-2:] == [2, 4] and len(w["mood"]) == 7
    assert j["today_mood"] == 4 and j["today_checkin"]["mood"] == 4


async def test_summary_hints(client, make_user):
    _, h = await make_user()
    # Appointments now come from the care module; a hint can't invent one.
    j = (await client.get("/home/summary", params={"appointment_soon": True}, headers=h)).json()
    assert j["signals"]["appointment_source"] == "server" and j["lead"] != "appointment"
    # Screening state now comes from the assessment module; a hint can't
    # override real data.
    j = (await client.get("/home/summary", params={"assessment": "review"}, headers=h)).json()
    assert j["signals"]["assessment_source"] == "server" and j["lead"] != "review"


async def test_summary_uses_real_screening_state(client, make_user):
    _, h = await make_user()
    ins = (await client.post("/assessment/sessions", json={
        "instrument_id": "phq9", "consents": {"screening_ack": True, "processing": True}}, headers=h))
    assert ins.status_code < 400, ins.text
    j = (await client.get("/home/summary", headers=h)).json()
    assert j["lead"] == "incomplete"


async def test_summary_members_only(client, make_user):
    _, h = await make_user(role="admin")
    assert (await client.get("/home/summary", headers=h)).status_code == 403
