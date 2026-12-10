"""Assessment guidance: change since the last check, stepped care, recheck
days, the daily plan and reminders."""

import uuid
from dataclasses import dataclass, field
from datetime import date, datetime, timedelta, timezone

import pytest

from app.modules.assessment import guidance, registry
from app.modules.assessment.scoring import score
from app.modules.assessment.service import build_result, suggest_next

IST = timezone(timedelta(hours=5, minutes=30))
NOW = datetime(2026, 12, 8, 12, 0, tzinfo=IST)


@dataclass
class Res:
    instrument_id: str
    band: str | None = "typical"
    outcome: str = "typical"
    score: int | None = None
    reported: dict | None = None
    completed_at: datetime = NOW
    scoring_version: str = "v1.2"
    safety_flag: bool = False
    min_score: int = 0
    max_score: int | None = None
    domains: list = field(default_factory=list)
    id: uuid.UUID = field(default_factory=uuid.uuid4)


def tot(v, mx=27):
    return {"value": v, "min": 0, "max": mx, "unit": "total"}


# ── Change ──────────────────────────────────────────────────────────────────
@pytest.mark.parametrize("before,after,direction,meaningful", [
    (14, 9, "better", True),    # 5 points: meaningful on PHQ-9
    (14, 10, "same", False),    # 4 points: within week-to-week variation
    (9, 14, "worse", True),
    (9, 9, "same", False),
])
def test_phq9_change_uses_five_points(before, after, direction, meaningful):
    prev = Res("phq9", reported=tot(before), completed_at=NOW - timedelta(days=14))
    cur = Res("phq9", reported=tot(after))
    c = guidance.compare(prev, cur)
    assert (c.direction, c.meaningful, c.basis, c.by, c.threshold) == (
        direction, meaningful, "points", abs(after - before), 5)


def test_gad7_and_isi_thresholds():
    assert guidance.compare(Res("gad7", reported=tot(12, 21)), Res("gad7", reported=tot(8, 21))).meaningful
    assert not guidance.compare(Res("isi", reported=tot(16, 28)), Res("isi", reported=tot(11, 28))).meaningful


def test_who5_higher_is_better():
    pct = lambda v: {"value": v, "min": 0, "max": 100, "unit": "percent"}  # noqa: E731
    c = guidance.compare(Res("who5", reported=pct(40)), Res("who5", reported=pct(52)))
    assert (c.direction, c.meaningful) == ("better", True)
    c = guidance.compare(Res("who5", reported=pct(60)), Res("who5", reported=pct(52)))
    assert (c.direction, c.meaningful) == ("same", False)  # 8 points: below 10


def test_checks_without_a_published_value_compare_ranges():
    c = guidance.compare(Res("pss10", band="mild"), Res("pss10", band="typical"))
    assert (c.basis, c.direction, c.meaningful) == ("range", "better", True)
    c = guidance.compare(Res("ucla3", band="mild"), Res("ucla3", band="mild"))
    assert (c.direction, c.meaningful) == ("same", False)


def test_different_scoring_rules_are_not_compared():
    old = Res("brs", band="elevated", scoring_version="v1.2", reported=tot(12, 30))
    new = Res("brs", band="mild", scoring_version="v2.0",
              reported={"value": 2.5, "min": 1, "max": 5, "unit": "mean"})
    assert guidance.compare(old, new) is None
    assert guidance.compare(Res("phq9"), Res("gad7")) is None


def test_wellbeing_change_by_area():
    prev = Res("wellbeing", domains=[{"name": "Sleep", "band": "elevated"}, {"name": "Mood", "band": "typical"}])
    cur = Res("wellbeing", domains=[{"name": "Sleep", "band": "mild"}, {"name": "Mood", "band": "typical"}])
    c = guidance.compare(prev, cur)
    assert c.basis == "areas" and c.direction == "better"
    assert c.areas == [{"name": "Sleep", "direction": "better"}, {"name": "Mood", "direction": "same"}]
    cur.domains[1]["band"] = "mild"
    assert guidance.compare(prev, cur).direction == "worse"  # any area worse comes first


# ── Stepped care ────────────────────────────────────────────────────────────
def test_support_levels():
    assert guidance.support_level(Res("phq9")) == "self_care"
    assert guidance.support_level(Res("phq9", band="mild", outcome="mild")) == "guided_self_help"
    assert guidance.support_level(Res("phq9", band="elevated", outcome="elevated")) == "talk_to_professional"
    assert guidance.support_level(Res("phq9", band="elevated", outcome="review")) == "professional_review"
    assert guidance.support_level(Res("phq9", outcome="review", safety_flag=True)) == "urgent_support"


# ── Recheck days ────────────────────────────────────────────────────────────
@pytest.mark.parametrize("iid,flagged,typical", [
    ("phq9", 14, 28), ("gad7", 14, 28), ("isi", 14, 28), ("who5", 14, 28),
    ("pss10", 30, 60), ("brs", 60, 90), ("ucla3", 60, 90), ("wellbeing", 14, 30),
])
def test_recheck_follows_the_checks_timeframe(iid, flagged, typical):
    day = NOW.date()
    assert guidance.recheck_on(Res(iid, band="mild", outcome="mild")) == day + timedelta(days=flagged)
    assert guidance.recheck_on(Res(iid)) == day + timedelta(days=typical)


def test_focused_checks_are_rechecked_by_a_professional():
    for iid in ("asrs", "pcptsd5", "mdq"):
        assert guidance.recheck_on(Res(iid, band="elevated", outcome="review")) is None


# ── Daily plan ──────────────────────────────────────────────────────────────
def test_plan_goals_from_recent_results_that_stood_out():
    latest = {
        "isi": Res("isi", band="elevated", outcome="elevated"),
        "gad7": Res("gad7", band="mild", outcome="mild", completed_at=NOW - timedelta(days=3)),
        "phq9": Res("phq9"),  # typical: nothing to add
        "ucla3": Res("ucla3", band="elevated", completed_at=NOW - timedelta(days=60)),  # too old
        "wellbeing": Res("wellbeing", completed_at=NOW - timedelta(days=5),
                         domains=[{"name": "Stress", "band": "mild"}, {"name": "Mood", "band": "typical"}]),
    }
    goals = guidance.plan_goals(latest, NOW.date())
    assert list(goals) == ["sleep", "calm", "stress"]
    assert goals["sleep"] == "Suggested because sleep stood out in your recent check."


def test_planner_explains_a_choice_from_a_check():
    from app.modules.wellness import recommender as rec

    ctx = rec.Context(screening_goals={"sleep": guidance.GOAL_REASON["sleep"]})
    a = {"slug": "body-scan-sleep", "category": "sleep", "minutes": 10, "tags": []}
    _, why = rec.score(a, "before_sleep", ctx)
    assert why == "Suggested because sleep stood out in your recent check."
    # A goal the person chose keeps its own reason.
    ctx = rec.Context(goals=["sleep"], screening_goals={"sleep": guidance.GOAL_REASON["sleep"]})
    assert rec.score(a, "before_sleep", ctx)[1] == rec.GOALS["sleep"]["why"]


# ── Suggested next ──────────────────────────────────────────────────────────
def test_suggest_recheck_when_due_and_nothing_in_progress():
    wb = Res("wellbeing", completed_at=NOW - timedelta(days=40), domains=[{"name": "Mood", "band": "typical"}])
    phq = Res("phq9", band="mild", outcome="mild", completed_at=NOW - timedelta(days=15))
    s = suggest_next([phq, wb], set(), NOW)
    assert s["instrument_id"] == "wellbeing" and s["rule"] == "recheck_due"  # due 10 days ago
    assert "since your wellbeing check" in s["reason"]
    assert suggest_next([phq, wb], {"gad7"}, NOW) is None
    # Not offered (release gate): never suggested.
    s = suggest_next([phq, wb], set(), NOW, offered={"phq9"})
    assert s["instrument_id"] == "phq9"


# ── API ─────────────────────────────────────────────────────────────────────
async def _result(db, uid, iid, answers, days_ago, **extra):
    ins = registry.get(iid)
    r = build_result(uid, ins, answers, set(), score(ins, answers),
                     completed_at=datetime.now(timezone.utc) - timedelta(days=days_ago))
    for k, v in extra.items():
        setattr(r, k, v)
    db.add(r)
    await db.commit()
    return r


async def test_results_carry_change_support_and_recheck(client, make_user, db):
    uid, h = await make_user()
    await _result(db, uid, "phq9", dict(enumerate([2, 2, 2, 2, 2, 1, 1, 0, 0])), 15)  # 12
    sid = (await client.post("/assessment/sessions", json={"instrument_id": "phq9",
           "consents": {"screening_ack": True, "processing": True}}, headers=h)).json()["session"]["id"]
    for i, v in enumerate([1, 1, 1, 1, 1, 1, 1, 0, 0]):  # 7
        await client.put(f"/assessment/sessions/{sid}/answers/{i}", json={"value": v}, headers=h)
    res = (await client.post(f"/assessment/sessions/{sid}/finish", headers=h)).json()
    g = res["guidance"]
    assert g["support_level"] == "guided_self_help" and g["change"]["direction"] == "better"
    assert g["change"]["by"] == 5 and g["change"]["meaningful"] and g["recheck_on"]
    listed = (await client.get("/assessment/results", params={"instrument_id": "phq9"}, headers=h)).json()
    assert listed["results"][0]["guidance"]["change"]["direction"] == "better"
    assert listed["results"][1]["guidance"]["change"] is None  # the first one has nothing before it

    ov = (await client.get("/assessment/overview", headers=h)).json()
    assert [c["instrument_id"] for c in ov["checks"]] == ["phq9"]
    c = ov["checks"][0]
    assert c["taken"] == 2 and c["support_level"] == "guided_self_help" and c["due"] is False
    assert ov["support_level"] == "guided_self_help" and ov["guidance_status"].startswith("placeholder")


async def test_overview_marks_due_rechecks(client, make_user, db):
    uid, h = await make_user()
    await _result(db, uid, "gad7", dict(enumerate([2, 2, 1, 1, 1, 0, 0])), 20)  # mild → 14 days
    c = (await client.get("/assessment/overview", headers=h)).json()["checks"][0]
    assert c["due"] is True and c["change"] is None
    s = (await client.get("/assessment/suggested", headers=h)).json()["suggestion"]
    assert s["instrument_id"] == "wellbeing"  # never had the broad check: that comes first


async def test_shared_change_only_among_shared_results(make_user, db):
    from app.modules.assessment.service import create_share, shared_results_for

    uid, _ = await make_user()
    pid, _ = await make_user(role="professional")
    a = await _result(db, uid, "phq9", dict(enumerate([2] * 7 + [0, 0])), 30)
    await _result(db, uid, "phq9", dict(enumerate([3] * 7 + [0, 0])), 15)  # not shared
    c = await _result(db, uid, "phq9", dict(enumerate([1] * 7 + [0, 0])), 1)
    await create_share(db, a, pid, "result")
    await create_share(db, c, pid, "result")
    await db.commit()
    shared = await shared_results_for(db, uid, pid)
    newest = next(x for x in shared if x["id"] == str(c.id))
    assert newest["guidance"]["change"]["previous_id"] == str(a.id)  # not the unshared one


# ── Reminders ───────────────────────────────────────────────────────────────
async def _notes(db, uid):
    from sqlalchemy import select

    from app.modules.notifications.models import Notification

    return (await db.execute(select(Notification).where(Notification.user_id == uid))).scalars().all()


async def test_recheck_reminder_once_and_only_with_consent(client, make_user, db):
    from app.modules.assessment import reminders

    uid, h = await make_user()
    await _result(db, uid, "gad7", dict(enumerate([2, 2, 1, 1, 1, 0, 0])), 15)
    at = datetime.now(timezone.utc)
    assert (await reminders.run(db, at, dry_run=True))["recheck"] >= 1
    assert await _notes(db, uid) == []  # dry run sends nothing
    await reminders.run(db, at)
    notes = await _notes(db, uid)
    assert len(notes) == 1 and notes[0].kind == "assess" and notes[0].route == "/assess/gad7"
    await reminders.run(db, at)
    assert len(await _notes(db, uid)) == 1  # once per result

    uid2, h2 = await make_user()
    await client.put("/consents/reminders", json={"granted": False}, headers=h2)
    await _result(db, uid2, "gad7", dict(enumerate([2, 2, 1, 1, 1, 0, 0])), 15)
    await reminders.run(db, at)
    assert await _notes(db, uid2) == []


async def test_reminder_skips_a_check_in_progress_and_old_results(client, make_user, db):
    from app.modules.assessment import reminders

    uid, h = await make_user()
    await _result(db, uid, "gad7", dict(enumerate([2, 2, 1, 1, 1, 0, 0])), 15)
    await client.post("/assessment/sessions", json={"instrument_id": "gad7",
                      "consents": {"screening_ack": True, "processing": True}}, headers=h)
    await _result(db, uid, "phq9", dict(enumerate([1] * 7 + [0, 0])), 100)  # due long ago
    await reminders.run(db, datetime.now(timezone.utc))
    assert await _notes(db, uid) == []


async def test_safety_follow_up_next_day_once(make_user, db):
    from app.modules.assessment import reminders

    uid, _ = await make_user()
    r = await _result(db, uid, "phq9", dict(enumerate([0] * 8 + [1])), 0)
    now = datetime.now(timezone.utc)
    await reminders.run(db, now)
    assert await _notes(db, uid) == []  # not on the same day
    await reminders.run(db, now + timedelta(hours=21))
    notes = await _notes(db, uid)
    assert len(notes) == 1 and notes[0].route == "/help-now"
    # Discreet wording: nothing about the answer itself.
    assert "suicid" not in (notes[0].title + notes[0].body).lower()
    await reminders.run(db, now + timedelta(hours=30))
    assert len(await _notes(db, uid)) == 1
    await db.refresh(r)
    assert r.safety_followup_at is not None


async def test_reminder_text_follows_the_persons_language(make_user, db):
    from app.modules.assessment import reminders
    from app.modules.identity.models import User

    uid, _ = await make_user()
    u = await db.get(User, uid)
    u.profile = {**(u.profile or {}), "language": "hi"}
    await db.commit()
    await _result(db, uid, "gad7", dict(enumerate([2, 2, 1, 1, 1, 0, 0])), 15)
    await reminders.run(db, datetime.now(timezone.utc))
    assert (await _notes(db, uid))[0].title == "जाँच का समय"


# ── Daily plan consent ──────────────────────────────────────────────────────
async def test_plan_uses_results_only_with_trends_consent(client, make_user, db):
    from app.modules.identity.models import User
    from app.modules.wellness.service import planner_context

    uid, h = await make_user()
    await _result(db, uid, "isi", dict(enumerate([3, 3, 2, 3, 1, 2, 2])), 2)  # elevated
    user = await db.get(User, uid)
    today = date.today()
    assert (await planner_context(db, user, today)).screening_goals == {}
    await client.put("/consents/trends", json={"granted": True}, headers=h)
    await db.rollback()
    user = await db.get(User, uid)
    assert "sleep" in (await planner_context(db, user, today)).screening_goals
