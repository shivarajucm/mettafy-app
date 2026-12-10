from datetime import date, timedelta

import pytest

from app.modules.insights import engine as E
from app.modules.insights import rules

T = date(2026, 12, 6)  # a Sunday


def day(**kw) -> E.Day:
    return E.Day(checked_in=True, **kw)


# ── baseline math ───────────────────────────────────────────────────────────
def test_percentile_and_line_baseline():
    assert E.percentile([1, 2, 3, 4], 0.5) == 2.5
    assert E.percentile([1, 2, 3, 4, 5], 0.25) == 2.0
    b = E.line_baseline([3.0] * 7 + [4.0] * 7)
    assert b.ready and b.median == 3.5 and b.low == 3.0 and b.high == 4.0 and b.days == 14
    forming = E.line_baseline([3.0] * 13)
    assert not forming.ready and forming.median is None and forming.out("mood")["progress"] == "13 of 14 days"


def test_baseline_uses_the_four_weeks_before_this_week():
    start, end = E.baseline_window(T)
    assert (start, end) == (T - timedelta(days=34), T - timedelta(days=7))
    data = E.Data(days={start + timedelta(days=i): day(mood=2.0) for i in range(20)})
    data.days.update({T - timedelta(days=i): day(mood=5.0) for i in range(7)})  # ignored by the baseline
    b = E.baseline_for("mood", data, T)
    assert b.ready and b.median == 2.0 and b.days == 20


def test_weekly_baseline_for_practice_and_checkins():
    start, _ = E.baseline_window(T)
    days = E.days_between(start, start + timedelta(days=27))
    data = E.Data(days={d: day(mood=3.0) for d in days[:16]}, practice={d: 10 for d in days})
    p = E.baseline_for("practice", data, T)
    assert p.ready and p.per == "week" and p.median == 70 and p.low == 70
    c = E.baseline_for("checkins", data, T)
    assert c.ready and c.low == 0 and c.high == 7


def test_data_states():
    ready = E.line_baseline([3.0] * 14)
    forming = E.line_baseline([3.0] * 3)
    assert E.data_state(0, 0, forming) == "empty"
    assert E.data_state(2, 0, forming) == "building_baseline"
    assert E.data_state(0, 3, forming) == "building_baseline"
    assert E.data_state(30, 0, ready) == "ready"


def test_series_shapes_and_no_gap_filling():
    data = E.Data(days={T: day(mood=4.0), T - timedelta(days=2): day(mood=2.0)})
    s = E.series("mood", "week", data, T)
    assert len(s.values) == 7 and s.values[-1] == 4.0 and s.values[-3] == 2.0 and s.values[-2] is None
    assert s.point_labels[-1] == "Sun"
    assert len(E.series("mood", "month", data, T).values) == 28
    assert len(E.series("practice", "month", data, T).values) == 4
    q = E.series("mood", "quarter", data, T)
    assert len(q.values) == 13 and q.values[-1] == 3.0 and q.point_labels[-1] == "6 Dec"
    assert len(E.heatmap("checkins", "quarter", data, T)) == 84


def test_comparison_is_neutral():
    b = E.line_baseline([6.0] * 7 + [7.0] * 7)
    assert E.comparison("sleep", 5.0, b).startswith("A little shorter than your usual")
    assert E.comparison("sleep", 6.5, b).startswith("Close to your usual")
    assert E.comparison("mood", 3.0, E.line_baseline([1.0])) == "Your usual range is still forming."


# ── rules ───────────────────────────────────────────────────────────────────
def _with_baseline(metric: str, value: float, n: int = 20) -> E.Data:
    start, _ = E.baseline_window(T)
    return E.Data(days={start + timedelta(days=i): day(**{metric: value + (i % 2) * 0.5}) for i in range(n)})


def test_sleep_below_usual_fires_and_does_not():
    data = _with_baseline("sleep", 7.0)  # usual 7–7.5 h
    for i in range(3):
        data.days[T - timedelta(days=i)] = day(sleep=5.0)
    b = E.baseline_for("sleep", data, T)
    c = rules.sleep_below_usual(data, T, b)
    assert c and c["rule"] == "sleep_below_usual" and "3 of the last 7 days" in c["body"]
    for k in ("data_used", "collected_when", "may_mean", "cannot_tell", "next_step"):
        assert c[k]
    data.days[T - timedelta(days=2)] = day(sleep=7.0)  # only 2 short nights
    assert rules.sleep_below_usual(data, T, b) is None
    # No baseline yet: no comparison, no card.
    assert rules.sleep_below_usual(data, T, E.line_baseline([])) is None


def test_stress_above_usual():
    data = _with_baseline("stress", 1.0)
    for i in range(4):
        data.days[T - timedelta(days=i)] = day(stress=5.0)
    assert rules.stress_above_usual(data, T, E.baseline_for("stress", data, T))
    data = _with_baseline("stress", 1.0)
    data.days[T] = day(stress=5.0)
    assert rules.stress_above_usual(data, T, E.baseline_for("stress", data, T)) is None


def test_mood_weekday_pattern():
    days = E.days_between(T - timedelta(days=27), T)
    data = E.Data(days={d: day(mood=2.0 if d.weekday() == 3 else 4.0) for d in days})
    c = rules.mood_weekday_pattern(data, T)
    assert c and c["title"] == "Mood tends to be lower on Thursdays"
    flat = E.Data(days={d: day(mood=3.0) for d in days})
    assert rules.mood_weekday_pattern(flat, T) is None


def test_practice_association_is_phrased_as_association():
    days = E.days_between(T - timedelta(days=27), T)
    data = E.Data(days={d: day(mood=4.0 if i % 2 else 3.0) for i, d in enumerate(days)},
                  practice={d: 10 if i % 2 else 0 for i, d in enumerate(days)})
    c = rules.practice_mood_association(data, T)
    assert c and "does not show that practice improves mood" in c["cannot_tell"]
    assert "because" not in (c["title"] + c["body"]).lower()
    same = E.Data(days=data.days, practice={d: 10 for d in days})  # no non-practice days
    assert rules.practice_mood_association(same, T) is None


def test_mood_near_usual():
    data = _with_baseline("mood", 3.0)
    for i in range(3):
        data.days[T - timedelta(days=i)] = day(mood=3.0)
    assert rules.mood_near_usual(data, T, E.baseline_for("mood", data, T))
    for i in range(3):
        data.days[T - timedelta(days=i)] = day(mood=1.0)
    assert rules.mood_near_usual(data, T, E.baseline_for("mood", data, T)) is None


def test_review_from_sleep_two_weeks():
    data = _with_baseline("sleep", 7.0)
    for i in range(8):
        data.days[T - timedelta(days=i)] = day(sleep=5.0)
    p = rules.review_from_sleep(data, T, E.baseline_for("sleep", data, T))
    assert p and p["next_step"]["route"] == "care"


def test_ai_headline_cannot_add_claims():
    from app.modules.insights.service import accept_warm

    rule = "Sleep has been a little shorter than your usual"
    assert accept_warm(rule, "Your nights have been a bit shorter lately") is not None
    assert accept_warm(rule, "Stress is causing shorter sleep") is None
    assert accept_warm(rule, "You slept 2 hours less") is None
    assert accept_warm(rule, "This may be depression") is None
    assert accept_warm(rule, "line one\nline two") is None


# ── API ─────────────────────────────────────────────────────────────────────
async def _consent(client, h, purpose="trends", granted=True):
    r = await client.put(f"/consents/{purpose}", json={"granted": granted}, headers=h)
    assert r.status_code == 200, r.text


async def _seed(db, uid, *, days=30, note_days=(), practice=True, sleep=2):
    from app.modules.checkins.models import CheckIn
    from app.modules.wellness.models import PracticeSession
    from app.core.db import utcnow

    for i in range(days):
        d = T - timedelta(days=i)
        db.add(CheckIn(user_id=uid, day=d, mood=4 if d.weekday() != 3 else 2, sleep=sleep, stress=1, energy=1,
                       note="Private words about my boss" if i in note_days else ""))
        if practice and i % 2:
            db.add(PracticeSession(user_id=uid, activity_slug="breathing-reset", started_at=utcnow(), day=d,
                                   seconds=600, completed=True, count_it=True))
    await db.commit()


async def test_consent_gate(client, make_user):
    _, h = await make_user()
    for path in ("/insights/overview", "/insights/metrics/mood", "/insights/report", "/insights/cards"):
        r = await client.get(path, headers=h)
        assert r.status_code == 403 and "trends" in r.json()["detail"], path
    _, ph = await make_user(role="professional")
    assert (await client.get("/insights/overview", headers=ph)).status_code == 403


async def test_overview_empty_and_building(client, make_user, db):
    uid, h = await make_user()
    await _consent(client, h)
    j = (await client.get("/insights/overview", params={"day": T.isoformat()}, headers=h)).json()
    assert j["state"] == "empty" and j["checkins_total"] == 0
    assert j["metrics"]["mood"]["baseline"]["ready"] is False
    await _seed(db, uid, days=3)
    j = (await client.get("/insights/overview", params={"day": T.isoformat()}, headers=h)).json()
    assert j["state"] == "building_baseline" and j["checkins_total"] == 3
    assert j["metrics"]["mood"]["comparison"] == "Your usual range is still forming."


async def test_overview_ready_and_notes_never_leak(client, make_user, db):
    uid, h = await make_user()
    await _consent(client, h)
    await _seed(db, uid, days=34, note_days=(1, 12))
    r = await client.get("/insights/overview", params={"day": T.isoformat(), "range": "month"}, headers=h)
    assert r.status_code == 200, r.text
    j = r.json()
    assert j["state"] == "ready"
    assert set(j["metrics"]) == {"mood", "sleep", "stress", "energy", "practice", "checkins"}
    assert j["summary"]["checkin_days"] == 28 and j["summary"]["average_sleep_hours"] == 7.0
    assert j["metrics"]["mood"]["baseline"]["median"] == 4.0
    marks = j["metrics"]["mood"]["markers"]
    assert [m["text"] for m in marks] == ["You added a note"] * 2
    assert "Private words" not in r.text
    d = await client.get("/insights/metrics/mood", params={"day": T.isoformat(), "range": "week"}, headers=h)
    assert d.status_code == 200 and "Private words" not in d.text
    dj = d.json()
    assert dj["compare"]["metric"] == "sleep" and dj["compare"]["units"]["compare"] == "sleep, hours"
    assert all(v is None or 1 <= v <= 5 for v in dj["compare"]["rescaled"])
    assert {"data_used", "collected_when", "may_mean", "cannot_tell", "next_step"} <= set(dj["explain"])
    assert (await client.get("/insights/metrics/practice", params={"compare": "mood"}, headers=h)).status_code == 422
    assert (await client.get("/insights/metrics/nope", headers=h)).status_code == 404


async def test_card_dismissal_and_screening_prompt(client, make_user, db):
    from app.core.db import utcnow
    from app.modules.assessment.models import AssessmentResult

    uid, h = await make_user()
    await _consent(client, h)
    await _seed(db, uid, days=30)
    db.add(AssessmentResult(user_id=uid, instrument_id="phq9", instrument_version="1", scoring_version="1",
                            interpretation_version="1", answered=9, question_count=9, score=16, outcome="review",
                            review_recommended=True, completed_at=utcnow()))
    await db.commit()
    j = (await client.get("/insights/cards", params={"day": T.isoformat()}, headers=h)).json()
    assert j["review_prompt"]["rule"] == "screening_review_recommended"
    assert "not a diagnosis" in j["review_prompt"]["body"]
    weekday = [c for c in j["cards"] if c["rule"] == "mood_weekday_pattern"]
    assert weekday
    for cid in (weekday[0]["id"], j["review_prompt"]["id"]):
        assert (await client.post(f"/insights/cards/{cid}/dismiss", headers=h)).status_code == 204
    j = (await client.get("/insights/cards", params={"day": T.isoformat()}, headers=h)).json()
    assert j["review_prompt"] is None and not [c for c in j["cards"] if c["rule"] == "mood_weekday_pattern"]


async def test_warm_headline_falls_back(client, make_user, db, fake_ai):
    uid, h = await make_user()
    await _consent(client, h)
    await _consent(client, h, "ai_processing")
    await _seed(db, uid, days=30)
    fake_ai.reply = "Thursdays are hard because of work"
    j = (await client.get("/insights/cards", params={"day": T.isoformat(), "warm": True}, headers=h)).json()
    assert all(c["headline_source"] == "rule" for c in j["cards"])
    fake_ai.reply = "Thursdays seem to feel a little heavier"
    j = (await client.get("/insights/cards", params={"day": T.isoformat(), "warm": True}, headers=h)).json()
    c = next(c for c in j["cards"] if c["rule"] == "mood_weekday_pattern")
    assert c["headline_source"] == "ai" and c["title"] == fake_ai.reply and c["rule_title"]


async def test_report_and_sharing_respect_sections(client, make_user, db):
    uid, h = await make_user(first_name="Maya")
    pid, ph = await make_user(role="professional", first_name="Rahul")
    await _seed(db, uid, days=20, note_days=(2,))
    await _consent(client, h)
    r = await client.get("/insights/report", params={"period": "week", "day": T.isoformat()}, headers=h)
    assert r.status_code == 200, r.text
    rep = r.json()
    assert rep["went_well"] and rep["worth_noticing"] and rep["suggestion"]["title"]
    assert [s["key"] for s in rep["sections"] if s["default"]] == ["mood_stress", "sleep", "practice", "checkins"]
    assert "Private words" not in r.text

    body = {"period": "week", "sections": ["sleep", "checkins"], "professional_id": str(pid), "day": T.isoformat()}
    assert (await client.post("/insights/report/shares", json=body, headers=h)).status_code == 403  # no sharing consent
    await _consent(client, h, "clinical_sharing")
    assert (await client.post("/insights/report/shares", json=body | {"sections": []}, headers=h)).status_code == 422
    assert (await client.post("/insights/report/shares", json=body | {"sections": ["x"]}, headers=h)).status_code == 422
    r = await client.post("/insights/report/shares", json=body, headers=h)
    assert r.status_code == 201, r.text
    share = r.json()
    assert share["sections"] == ["sleep", "checkins"] and share["professional_name"] == "Rahul"

    from app.modules.insights.service import shared_reports_for

    got = await shared_reports_for(db, uid, pid)
    assert len(got) == 1
    snap = got[0]["snapshot"]
    assert set(snap["sections"]) == {"sleep", "checkins"} and "notes" in snap["not_included"]
    assert "Private words" not in str(snap)
    from uuid import UUID

    assert await shared_reports_for(db, uid, UUID(int=0)) == []

    # Withdraw: audited, gone from the professional's view.
    r = await client.delete(f"/insights/report/shares/{share['id']}", headers=h)
    assert r.status_code == 200 and r.json()["active"] is False
    db.expire_all()
    assert await shared_reports_for(db, uid, pid) == []
    from sqlalchemy import select

    from app.core.audit import AuditEntry

    actions = (await db.execute(select(AuditEntry.action).where(AuditEntry.target_id == share["id"]))).scalars().all()
    assert set(actions) == {"insights.report_shared", "insights.report_share_withdrawn"}
    lst = (await client.get("/insights/report/shares", headers=h)).json()["items"]
    assert lst[0]["id"] == share["id"] and lst[0]["active"] is False
    # Someone else can't withdraw or read it.
    _, h2 = await make_user()
    assert (await client.delete(f"/insights/report/shares/{share['id']}", headers=h2)).status_code == 404


async def test_notes_only_when_chosen(client, make_user, db):
    uid, h = await make_user()
    await _consent(client, h)
    await _seed(db, uid, days=10, note_days=(1,))
    q = {"period": "week", "day": T.isoformat()}
    j = (await client.get("/insights/report/export", params=q, headers=h)).json()
    assert "notes" not in j["sections"] and "screenings" not in j["sections"]
    assert "Private words" not in str(j)
    j = (await client.get("/insights/report/export", params=q | {"sections": ["notes"]}, headers=h)).json()
    assert list(j["sections"]) == ["notes"]
    assert j["sections"]["notes"]["notes"][0]["text"] == "Private words about my boss"


@pytest.mark.parametrize("rng", ["week", "month", "quarter"])
async def test_ranges(client, make_user, db, rng):
    uid, h = await make_user()
    await _consent(client, h)
    await _seed(db, uid, days=40)
    if rng == "quarter":  # the 3-month view comes with Mettafy Pro (see test_billing)
        from app.modules.billing.service import activate
        await activate(db, uid, "monthly")
        await db.commit()
    j = (await client.get("/insights/overview", params={"range": rng, "day": T.isoformat()}, headers=h)).json()
    n = {"week": 7, "month": 28, "quarter": 13}[rng]
    assert len(j["metrics"]["mood"]["values"]) == n
    assert len(j["heatmaps"]["practice"]) == E.HEATMAP_DAYS[rng]
