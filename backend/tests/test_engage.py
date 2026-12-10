"""Engagement: welcome path, milestones, recap, reflection, programmes and
gentle reminders. Nothing here may create guilt or pressure: no streaks, a
daily cap, quiet hours, quiet after a crisis, consent and pause respected."""

from datetime import date, datetime, timedelta, timezone

from sqlalchemy import select

from app.modules.engage import nudges as N
from app.modules.engage import programmes as P
from app.modules.engage import service as S

MON = date(2026, 12, 7)  # a Monday


# ── pure rules ──────────────────────────────────────────────────────────────
def test_quiet_hours_wrap_midnight():
    from datetime import time

    assert N.in_quiet_hours(time(23, 0), "22:30", "07:00")
    assert N.in_quiet_hours(time(6, 59), "22:30", "07:00")
    assert not N.in_quiet_hours(time(7, 0), "22:30", "07:00")
    assert N.in_quiet_hours(time(13, 0), "12:00", "14:00")


def test_due_slot_only_within_its_window_and_outside_quiet_hours():
    prefs = N.prefs_of(type("U", (), {"profile": {}})())
    at = datetime(2026, 12, 8, 8, 30)
    assert N.due_slot(prefs, at) == "morning"
    assert N.due_slot(prefs, at.replace(hour=11)) is None  # missed by more than 2 hours
    assert N.due_slot(prefs, at.replace(hour=13, minute=5)) is None  # midday is off by default
    assert N.due_slot(prefs, at.replace(hour=22, minute=20)) == "wind_down"
    prefs["quiet_hours"]["start"] = "22:00"
    assert N.due_slot(prefs, at.replace(hour=22, minute=20)) is None


def _st(**kw):
    return {"checked_in": False, "plan_left": None, "practised": 0, "last_active": MON, **kw}


def _choose(slot, st, **kw):
    base = dict(day=MON, joined=MON - timedelta(days=30), weekday=MON.weekday(), programme=None,
                recap_ready=False, insights_on=True, recent=set())
    return N.choose(slot, st, **{**base, **kw})


def test_choose_only_nudges_when_it_still_helps():
    assert _choose("morning", _st()) == "morning"
    assert _choose("morning", _st(plan_left=0)) is None  # the day's plan is done
    assert _choose("morning", _st(practised=1)) is None
    assert _choose("morning", _st(), programme={"day": 2}) == "programme"
    assert _choose("evening", _st()) == "checkin"
    assert _choose("evening", _st(checked_in=True)) is None
    assert _choose("evening", _st(checked_in=True), weekday=6, recap_ready=True) == "recap"
    assert _choose("evening", _st(), weekday=6, recap_ready=True, insights_on=False) == "checkin"
    assert _choose("wind_down", _st(plan_left=0)) is None


def test_welcome_back_is_gentle_and_rare():
    away = _st(last_active=MON - timedelta(days=9))
    assert _choose("evening", away) == "welcome_back"
    assert _choose("evening", away, recent={"welcome_back"}) is None  # once a month at most
    # A new account isn't "away".
    assert _choose("evening", _st(last_active=None), joined=MON - timedelta(days=2)) == "checkin"


def test_no_text_mentions_streaks_or_loss():
    import json
    from pathlib import Path

    en = json.loads((Path(__file__).parents[1] / "app/locales/en.json").read_text(encoding="utf-8"))
    for k, v in en.items():
        if k.startswith("engage."):
            low = v.lower()
            assert "streak" not in low and "miss" not in low and "lose" not in low and "don't forget" not in low, k


def test_recap_week_shows_sunday_to_tuesday():
    sun = MON - timedelta(days=1)
    assert S.recap_week(sun) == (sun - timedelta(days=6), sun)
    assert S.recap_week(MON + timedelta(days=1)) == (sun - timedelta(days=6), sun)
    assert S.recap_week(MON + timedelta(days=2)) is None


def test_milestones_count_total_effort():
    f = {"practices": 12, "checkins": 7, "minutes": 70, "variety": 2, "finished": ["calm-mind-10"]}
    got = S.reached(f)
    assert {"practices:1", "practices:5", "practices:10", "checkins:7", "minutes:60",
            "programme:calm-mind-10"} <= set(got)
    assert "practices:25" not in got and "variety:5" not in got
    assert S.milestone_text("practices:1", "en")["title"] == "Your first practice"
    assert S.milestone_text("checkins:30", "en")["title"] == "30 check-ins"


def test_programmes_are_complete_and_use_real_practices():
    from app.modules.wellness.catalog import ACTIVITIES

    slugs = {a["slug"] for a in ACTIVITIES}
    for p in P.ALL:
        assert p.length == len(p.days) >= 5
        assert p.review_status == P.DRAFT  # not offered in production until reviewed
        for d in p.days:
            assert d.activity in slugs, (p.id, d.activity)
            assert d.title and d.intro and d.reflect


def test_programmes_need_clinical_approval_in_production(monkeypatch):
    from app.core.config import settings

    monkeypatch.setattr(settings, "env", "production")
    assert not P.offered(P.SLEEP)
    monkeypatch.setattr(settings, "env", "development")
    assert P.offered(P.SLEEP)


def test_recommend_prefers_checks_then_goals():
    out = S.recommend(["sleep"], {"calm": "worry stood out"})
    assert out == {"calm-mind-10": "check", "better-sleep-7": "goal"}


# ── through the API ─────────────────────────────────────────────────────────
async def test_home_welcome_path_and_first_milestone(client, make_user):
    _, h = await make_user()
    out = (await client.get("/engage/home", headers=h)).json()
    w = out["welcome"]
    assert w["day"] == 1 and w["done"] == 0 and w["total"] == 6 and w["next"]["key"] == "checkin"
    assert out["milestone"] is None and out["programme"] is None

    await client.post("/checkins", json={"mood": 4}, headers=h)
    out = (await client.get("/engage/home", headers=h)).json()
    assert out["welcome"]["done"] == 1 and out["welcome"]["next"]["key"] == "breathe"
    assert out["milestone"]["key"] == "checkins:1"
    r = await client.post("/engage/milestones/seen", json={"key": "checkins:1"}, headers=h)
    assert r.status_code == 204
    assert (await client.get("/engage/home", headers=h)).json()["milestone"] is None


async def test_reflection_after_check_in(client, make_user):
    _, h = await make_user()
    await client.put("/consents/trends", json={"granted": True}, headers=h)
    await client.post("/checkins", json={"mood": 2, "stress": 2}, headers=h)
    r = (await client.get("/engage/reflection", headers=h)).json()
    assert r["title"] == "Thanks for checking in"
    assert r["lines"][0].startswith("Your first check-in")
    assert r["suggestion"]["slug"] and r["suggestion"]["reason"]

    await client.put("/consents/trends", json={"granted": False}, headers=h)
    r = (await client.get("/engage/reflection", headers=h)).json()
    assert r["compared"] is False
    assert r["suggestion"]["slug"] == "breathing-reset"  # today's high stress still guides it
    assert not any("usual" in line for line in r["lines"])


async def _pro(db, uid):
    """Programmes past day 1 come with Mettafy Pro (see test_free_plan_*)."""
    from app.modules.billing.service import activate

    await activate(db, uid, "monthly")
    await db.commit()


async def test_programme_days_in_order_then_finished(client, make_user, db):
    uid, h = await make_user()
    await _pro(db, uid)
    items = (await client.get("/engage/programmes", headers=h)).json()["items"]
    assert {i["id"] for i in items} == {"better-sleep-7", "calm-mind-10", "stress-reset-5"}

    assert (await client.post("/engage/programmes/stress-reset-5/days", json={"day": 1},
                              headers=h)).status_code == 409  # not started
    p = (await client.post("/engage/programmes/stress-reset-5/start", headers=h)).json()
    assert p["enrolment"]["next_day"] == 1 and p["day_list"][1]["open"] is False

    home = (await client.get("/engage/home", headers=h)).json()
    assert home["programme"]["day"] == 1 and home["programme"]["label"] == "Day 1 of 5"

    assert (await client.post("/engage/programmes/stress-reset-5/days", json={"day": 2},
                              headers=h)).status_code == 409  # one after another
    today = date.today()
    for n in range(1, 6):
        r = await client.post("/engage/programmes/stress-reset-5/days",
                              json={"day": n, "on": (today + timedelta(days=n)).isoformat()}, headers=h)
        assert r.status_code == 200
    p = r.json()
    assert p["enrolment"]["status"] == "finished" and p["enrolment"]["done"] == 5

    # Starting another programme pauses out nothing now; finishing is celebrated once.
    home = (await client.get("/engage/home", headers=h)).json()
    assert home["programme"] is None
    assert home["milestone"]["key"] == "programme:stress-reset-5"


async def test_only_one_programme_at_a_time(client, make_user):
    _, h = await make_user()
    await client.post("/engage/programmes/better-sleep-7/start", headers=h)
    await client.post("/engage/programmes/calm-mind-10/start", headers=h)
    out = (await client.get("/engage/programmes", headers=h)).json()
    assert out["active"] == "calm-mind-10"
    assert (await client.get("/engage/programmes/nope", headers=h)).status_code == 404


async def test_programme_day_done_today_quiets_the_home_card(client, make_user, db):
    uid, h = await make_user()
    await _pro(db, uid)
    await client.post("/engage/programmes/better-sleep-7/start", headers=h)
    before = (await client.get("/engage/home", headers=h)).json()
    assert before["programme"]["day"] == 1 and before["tomorrow"] is None
    await client.post("/engage/programmes/better-sleep-7/days", json={"day": 1}, headers=h)
    home = (await client.get("/engage/home", headers=h)).json()
    assert home["programme"] is None
    # …and a quiet look at the next day takes its place.
    assert home["tomorrow"]["day"] == 2 and home["tomorrow"]["label"] == "Day 2 of 7"
    assert home["tomorrow"]["title"] and home["tomorrow"]["programme"] == "better-sleep-7"


async def test_no_tomorrow_after_the_last_day(client, make_user, db):
    uid, h = await make_user()
    await _pro(db, uid)
    await client.post("/engage/programmes/stress-reset-5/start", headers=h)
    for n in range(1, 6):
        await client.post("/engage/programmes/stress-reset-5/days", json={"day": n}, headers=h)
    home = (await client.get("/engage/home", headers=h)).json()
    assert home["programme"] is None and home["tomorrow"] is None


async def test_free_plan_gets_day_one_then_an_honest_stop(client, make_user):
    _, h = await make_user()
    items = (await client.get("/engage/programmes", headers=h)).json()["items"]
    assert all(i["pro"] and i["locked"] and i["free_days"] == 1 for i in items)
    p = (await client.post("/engage/programmes/better-sleep-7/start", headers=h)).json()
    day1, day2 = p["day_list"][0], p["day_list"][1]
    assert day1["open"] and not day1["locked"] and day1["intro"]
    assert day2["locked"] and day2["title"] and day2["intro"] is None and day2["activity"] is None
    r = await client.post("/engage/programmes/better-sleep-7/days", json={"day": 1}, headers=h)
    assert r.status_code == 200 and r.json()["enrolment"]["waiting_for_pro"] is True
    r = await client.post("/engage/programmes/better-sleep-7/days", json={"day": 2}, headers=h)
    assert r.status_code == 402 and "Day 1 is free" in r.json()["detail"]
    # Home stays free of upgrade prompts: no card for a day they can't open.
    home = (await client.get("/engage/home", headers=h)).json()
    assert home["programme"] is None and home["tomorrow"] is None


async def test_pro_opens_every_day(client, make_user, db):
    uid, h = await make_user()
    await _pro(db, uid)
    p = (await client.post("/engage/programmes/better-sleep-7/start", headers=h)).json()
    assert p["locked"] is False and not any(d["locked"] for d in p["day_list"])


# ── reminders job ───────────────────────────────────────────────────────────
def _morning_utc() -> datetime:
    """08:15 in India (the default offset), today."""
    d = datetime.now(timezone.utc).date()
    return datetime(d.year, d.month, d.day, 2, 45, tzinfo=timezone.utc)


async def _notes(db, uid):
    from app.modules.notifications.models import Notification

    return (await db.execute(select(Notification).where(Notification.user_id == uid))).scalars().all()


async def test_morning_nudge_once_a_day(make_user, db):
    uid, _ = await make_user()
    at = _morning_utc()
    assert (await N.run(db, at, dry_run=True)).get("morning", 0) >= 1
    assert await _notes(db, uid) == []
    await N.run(db, at)
    notes = await _notes(db, uid)
    assert len(notes) == 1 and notes[0].kind == "routine" and notes[0].route == "/explore/routine"
    await N.run(db, at + timedelta(minutes=50))
    assert len(await _notes(db, uid)) == 1


async def test_daily_cap_of_two(make_user, db):
    from app.modules.engage.models import NudgeSent
    from app.modules.identity.models import User

    uid, _ = await make_user()
    at = _morning_utc()
    u = await db.get(User, uid)
    day = S.local_today(u, at)
    db.add_all([NudgeSent(user_id=uid, key="checkin", day=day), NudgeSent(user_id=uid, key="midday", day=day)])
    await db.commit()
    await N.run(db, at)
    assert await _notes(db, uid) == []


async def test_no_nudges_when_paused_without_consent_or_after_a_crisis(client, make_user, db):
    from app.modules.safety.service import record_safety_event

    at = _morning_utc()
    paused, hp = await make_user()
    await client.put("/privacy/preferences/notifications", json={"pause_all": True}, headers=hp)
    no_consent, hc = await make_user()
    await client.put("/consents/reminders", json={"granted": False}, headers=hc)
    crisis, _ = await make_user()
    await record_safety_event(db, user_id=crisis, source="check_in", tier=1, trigger="keyword_screen")
    await db.commit()
    await N.run(db, at)
    for uid in (paused, no_consent, crisis):
        assert await _notes(db, uid) == []


async def test_weekly_recap_compares_with_the_week_before(client, make_user):
    _, h = await make_user()
    await client.put("/consents/trends", json={"granted": True}, headers=h)
    mon = MON - timedelta(days=7)  # recap week: Mon 30 Nov – Sun 6 Dec; shown on Mon 7 Dec
    for i in range(4):
        await client.post("/checkins", json={"mood": 2, "day": (mon - timedelta(days=7 - i)).isoformat()}, headers=h)
        await client.post("/checkins", json={"mood": 4, "day": (mon + timedelta(days=i)).isoformat()}, headers=h)
    out = (await client.get("/engage/home", params={"day": MON.isoformat()}, headers=h)).json()["recap"]
    assert out["week_start"] == mon.isoformat() and out["checkins"] == 4
    assert out["lines"][0].startswith("Check-ins: 4")
    assert "higher than the week before" in out["lines"][1]
    assert (await client.get("/engage/home", params={"day": (MON + timedelta(days=2)).isoformat()},
                             headers=h)).json()["recap"] is None


async def test_companion_follow_up_uses_the_last_open_conversation(make_user, db, client):
    from app.modules.companion.models import Conversation

    uid, h = await make_user()
    db.add(Conversation(user_id=uid, title="Switching off after work"))
    db.add(Conversation(user_id=uid, title="Something private", private=True))
    await db.commit()
    c = (await client.get("/engage/home", headers=h)).json()["companion"]
    assert c["topic"] == "Switching off after work"
    assert "Switching off after work" in c["text"]


async def test_home_stores_the_time_zone_for_reminders(client, make_user, db):
    from app.modules.identity.models import User

    uid, h = await make_user()
    await client.get("/engage/home", params={"utc_offset": 60}, headers=h)
    u = await db.get(User, uid)
    assert u.profile["utc_offset_minutes"] == 60
    assert S.offset_of(u) == timedelta(minutes=60)
    assert (await client.get("/engage/home", params={"utc_offset": 5000}, headers=h)).status_code == 422


async def test_existing_history_is_not_celebrated_all_at_once(client, make_user):
    _, h = await make_user()
    today = date.today()
    for i in range(8):  # a week of check-ins before the first visit
        await client.post("/checkins", json={"mood": 3, "day": (today - timedelta(days=i)).isoformat()}, headers=h)
    out = (await client.get("/engage/home", params={"day": today.isoformat()}, headers=h)).json()
    assert out["milestone"] is None


# ── Your sky, pattern, note to tomorrow-you, company ───────────────────────
def test_sky_counts_total_effort_towards_the_next_constellation():
    assert [S.sky_next(n) for n in (0, 9, 10, 24, 25, 99, 100, 149, 299, 499)] == [
        10, 10, 25, 25, 50, 100, 150, 150, 300, 500]
    assert [S.sky_next(n) for n in (500, 749, 750, 1000, 1234)] == [750, 750, 1000, 1250, 1250]
    assert S.sky({"practices": 7, "checkins": 5}) == {"moments": 12, "next": 25}


async def test_home_sky_and_pattern_need_trends_for_the_pattern(client, make_user):
    _, h = await make_user()
    today = date.today()
    for i in range(3):
        await client.post("/checkins", json={"mood": 3, "day": (today - timedelta(days=i)).isoformat()}, headers=h)
    out = (await client.get("/engage/home", params={"day": today.isoformat()}, headers=h)).json()
    assert out["sky"] == {"moments": 3, "next": 10}
    await client.put("/consents/trends", json={"granted": False}, headers=h)
    assert (await client.get("/engage/home", headers=h)).json()["pattern"] is None

    await client.put("/consents/trends", json={"granted": True}, headers=h)
    out = (await client.get("/engage/home", headers=h)).json()
    assert out["pattern"] == {"days": 3, "needed": 14, "ready": False}
    for i in range(3, 16):
        await client.post("/checkins", json={"mood": 3, "day": (today - timedelta(days=i)).isoformat()}, headers=h)
    out = (await client.get("/engage/home", headers=h)).json()
    assert out["pattern"] == {"days": 14, "needed": 14, "ready": True}  # capped at needed
    assert out["sky"]["moments"] == 16 and out["sky"]["next"] == 25


async def test_note_to_tomorrow_is_read_the_next_day(client, make_user, db):
    from app.modules.identity.models import User

    uid, h = await make_user()
    d = date.today()
    r = await client.post("/engage/note", json={"text": "  You did well today.  ", "day": d.isoformat()}, headers=h)
    assert r.status_code == 200
    assert r.json() == {"for_day": (d + timedelta(days=1)).isoformat(), "safety": None}
    stored = (await db.get(User, uid)).profile["note_to_tomorrow"]
    assert stored["text"] == "You did well today." and stored["for_day"] == (d + timedelta(days=1)).isoformat()

    today = (await client.get("/engage/home", params={"day": d.isoformat()}, headers=h)).json()["note"]
    assert today == {"read": None, "saved_for_tomorrow": True}
    nxt = (await client.get("/engage/home", params={"day": (d + timedelta(days=1)).isoformat()}, headers=h)).json()
    assert nxt["note"]["read"]["text"] == "You did well today."
    assert datetime.fromisoformat(nxt["note"]["read"]["written_at"])
    assert nxt["note"]["saved_for_tomorrow"] is False
    later = (await client.get("/engage/home", params={"day": (d + timedelta(days=2)).isoformat()}, headers=h)).json()
    assert later["note"] == {"read": None, "saved_for_tomorrow": False}

    assert (await client.delete("/engage/note", headers=h)).status_code == 204
    nxt = (await client.get("/engage/home", params={"day": (d + timedelta(days=1)).isoformat()}, headers=h)).json()
    assert nxt["note"] == {"read": None, "saved_for_tomorrow": False}
    await db.refresh(await db.get(User, uid))
    assert "note_to_tomorrow" not in (await db.get(User, uid)).profile

    assert (await client.post("/engage/note", json={"text": "   "}, headers=h)).status_code == 422
    assert (await client.post("/engage/note", json={"text": "x" * 281}, headers=h)).status_code == 422
    assert (await client.post("/engage/note", json={"text": "x" * 280}, headers=h)).status_code == 200


async def test_note_is_screened_for_safety_and_still_saved(client, make_user, db):
    from app.modules.identity.models import User
    from app.modules.safety.models import SafetyEvent

    uid, h = await make_user()
    r = (await client.post("/engage/note", json={"text": "I want to end my life"}, headers=h)).json()
    assert r["safety"]["tier"] == 1
    assert any(x["number"] == "14416" for x in r["safety"]["resources"])
    events = (await db.execute(select(SafetyEvent).where(SafetyEvent.user_id == uid))).scalars().all()
    assert len(events) == 1 and events[0].source == "note" and events[0].tier == 1
    assert (await db.get(User, uid)).profile["note_to_tomorrow"]["text"] == "I want to end my life"


async def test_company_is_a_real_count_and_hidden_when_small(client, make_user, db, monkeypatch):
    from app.core.db import utcnow
    from app.modules.wellness.models import PracticeSession

    async def add(uid, minutes_ago):
        db.add(PracticeSession(user_id=uid, activity_slug="breathing-reset", day=date.today(),
                               started_at=utcnow() - timedelta(minutes=minutes_ago)))
        await db.commit()

    monkeypatch.setattr(S, "COMPANY_MIN", 10**6)
    assert await S.company(db) is None  # below the minimum: hidden, never invented
    monkeypatch.setattr(S, "COMPANY_MIN", 1)
    a, _ = await make_user()
    await add(a, 5)
    base = (await S.company(db))["count"]
    await add(a, 10)  # the same person twice counts once
    b, _ = await make_user()
    await add(b, 90)  # more than an hour ago
    assert (await S.company(db))["count"] == base
    await add(b, 1)
    assert (await S.company(db))["count"] == base + 1


async def test_home_company_hidden_below_twenty(client, make_user, db, monkeypatch):
    from app.core.db import utcnow
    from app.modules.wellness.models import PracticeSession

    assert S.COMPANY_MIN == 20
    _, h = await make_user()
    monkeypatch.setattr(S, "COMPANY_MIN", 1)
    real = ((await S.company(db)) or {"count": 0})["count"]
    monkeypatch.setattr(S, "COMPANY_MIN", 20)
    # Bring the real count to exactly 19 people (when this run has fewer).
    for _ in range(max(0, 19 - real)):
        uid, _ = await make_user()
        db.add(PracticeSession(user_id=uid, activity_slug="breathing-reset", day=date.today(), started_at=utcnow()))
    await db.commit()
    if real <= 19:
        assert (await client.get("/engage/home", headers=h)).json()["company"] is None
    uid, _ = await make_user()
    db.add(PracticeSession(user_id=uid, activity_slug="breathing-reset", day=date.today(), started_at=utcnow()))
    await db.commit()
    count = (await client.get("/engage/home", headers=h)).json()["company"]["count"]
    assert count == max(real, 19) + 1
