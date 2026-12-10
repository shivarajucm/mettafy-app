"""Assessment: deterministic scoring (clinical logic) and the API."""

import uuid
from datetime import datetime, timedelta, timezone

import pytest

from app.modules.assessment import registry
from app.modules.assessment.scoring import (
    ScoringError,
    band_for,
    is_safety_response,
    item_value,
    score,
)
from app.modules.assessment.service import suggest_next

PHQ9, GAD7, PSS10, ISI = registry.PHQ9, registry.GAD7, registry.PSS10, registry.ISI
BRS, UCLA3, WHO5, WB = registry.BRS, registry.UCLA3, registry.WHO5, registry.WELLBEING


def seq(*v):
    return dict(enumerate(v))


# ── Registry ────────────────────────────────────────────────────────────────
def test_registry_ids_and_shape():
    assert [i.id for i in registry.ALL] == [
        "wellbeing", "phq9", "gad7", "pss10", "isi", "brs", "ucla3", "who5", "dass21", "k10", "asrs", "pcptsd5",
        "mdq"]
    assert [len(i.items) for i in registry.ALL] == [16, 10, 8, 10, 7, 6, 3, 5, 21, 10, 6, 6, 15]
    for i in registry.FOCUSED:
        assert i.locked and i.count == len(i.items) and i.method != "bands"
    # Licensed wording never ships: placeholder only.
    for i in (*registry.CATALOGUE, *registry.FOCUSED):
        assert all(q.text == registry.LICENSED_TEXT and q.topic for q in i.items)
    assert all(q.skippable and q.domain for q in WB.items)
    # Only the unscored daily-life question may be skipped in a licensed check.
    assert all(not q.skippable or not q.scored for i in registry.CATALOGUE for q in i.items)
    assert [(i.id, n) for i in registry.ALL for n, q in enumerate(i.items) if not q.scored] == [
        ("phq9", 9), ("gad7", 7)]
    # Exactly one safety item: PHQ-9 item 9.
    assert [(i.id, n) for i in registry.ALL for n, q in enumerate(i.items) if q.safety] == [("phq9", 8)]


def test_neutral_band_labels():
    assert registry.BAND_LABELS == {"typical": "Typical", "mild": "Somewhat elevated", "elevated": "Elevated"}


# ── Item values and reverse scoring ─────────────────────────────────────────
def test_reverse_items_flip_within_their_own_range():
    # PSS-10 item 4 (index 3) is reversed on 0–4.
    assert item_value(PSS10, 3, 0) == 4 and item_value(PSS10, 3, 4) == 0 and item_value(PSS10, 3, 1) == 3
    assert item_value(PSS10, 0, 1) == 1  # not reversed
    # BRS reverse items run on 1–5.
    assert item_value(BRS, 1, 1) == 5 and item_value(BRS, 1, 5) == 1 and item_value(BRS, 1, 3) == 3
    # Wellbeing: positively worded item 1.
    assert item_value(WB, 0, 4) == 0 and item_value(WB, 1, 4) == 4


def test_pss10_reverse_items_change_total():
    all_two = score(PSS10, seq(*[2] * 10))
    assert all_two.score == 20 and all_two.band == "mild"
    # Agreeing strongly with every positive item lowers stress.
    a = seq(0, 0, 0, 4, 4, 0, 4, 4, 0, 0)
    r = score(PSS10, a)
    assert r.score == 0 and r.band == "typical"
    worst = score(PSS10, seq(4, 4, 4, 0, 0, 4, 0, 0, 4, 4))
    assert worst.score == 40 and worst.max_score == 40 and worst.band == "elevated"


# ── Bands and thresholds ────────────────────────────────────────────────────
@pytest.mark.parametrize("total,band", [(0, "typical"), (4, "typical"), (5, "mild"), (9, "mild"),
                                        (10, "elevated"), (27, "elevated")])
def test_phq9_band_edges(total, band):
    assert band_for(PHQ9, total) == band


def test_phq9_scores_and_review_threshold():
    r = score(PHQ9, seq(0, 1, 1, 1, 0, 0, 0, 0, 0))
    assert (r.score, r.band, r.outcome, r.min_score, r.max_score) == (3, "typical", "typical", 0, 27)
    r = score(PHQ9, seq(1, 1, 2, 2, 0, 0, 1, 0, 0))
    assert (r.score, r.band, r.outcome) == (7, "mild", "mild")
    r = score(PHQ9, seq(2, 2, 2, 2, 2, 2, 2, 0, 0))  # 14: elevated, below review
    assert (r.score, r.band, r.review_recommended, r.outcome) == (14, "elevated", False, "elevated")
    r = score(PHQ9, seq(2, 2, 2, 2, 2, 2, 2, 1, 0))  # 15: review threshold
    assert r.review_recommended and r.outcome == "review" and not r.safety_flag


def test_isi_mixed_option_sets():
    r = score(ISI, seq(3, 3, 2, 3, 1, 2, 2))
    assert (r.score, r.max_score, r.band, r.outcome) == (16, 28, "elevated", "elevated")
    assert score(ISI, seq(4, 4, 4, 4, 2, 2, 2)).outcome == "review"  # 22


def test_higher_is_better_instruments_band_on_difficulty():
    # WHO-5: all 5s = best wellbeing → typical; all 0s → elevated.
    best = score(WHO5, seq(5, 5, 5, 5, 5))
    assert (best.score, best.max_score, best.band) == (25, 25, "typical")
    assert score(WHO5, seq(0, 0, 0, 0, 0)).band == "elevated"
    assert score(WHO5, seq(2, 2, 2, 2, 2)).band == "mild"  # difficulty 15
    # BRS: strong bounce-back answers (reverse items low) → typical.
    strong = score(BRS, seq(5, 1, 5, 1, 5, 1))
    assert (strong.score, strong.min_score, strong.max_score, strong.band) == (30, 6, 30, "typical")
    assert (strong.reported.value, strong.reported.unit) == (5.0, "mean")
    # The BRS has one "low" range (average below 3): never "elevated".
    assert score(BRS, seq(1, 5, 1, 5, 1, 5)).band == "mild"


def test_ucla3_starts_at_one():
    r = score(UCLA3, seq(1, 1, 1))
    assert (r.score, r.min_score, r.max_score, r.band) == (3, 3, 9, "typical")
    assert score(UCLA3, seq(2, 2, 2)).band == "mild"
    assert score(UCLA3, seq(2, 2, 3)).band == "elevated"


def test_same_answers_always_same_result():
    a = seq(1, 2, 0, 3, 1, 0, 2, 1, 0)
    assert score(PHQ9, a).to_dict() == score(PHQ9, dict(reversed(list(a.items())))).to_dict()


# ── Incomplete and skips ────────────────────────────────────────────────────
def test_incomplete_gives_no_score_or_band():
    r = score(PHQ9, seq(1, 1, 1))
    assert not r.complete and r.score is None and r.band is None and r.outcome == "incomplete"
    assert (r.answered, r.total) == (3, 10)  # the daily-life question applies once a problem is reported


def test_skips_only_where_allowed():
    with pytest.raises(ScoringError):
        score(PHQ9, seq(0, 0, 0, 0, 0, 0, 0, 0), skipped={8})
    with pytest.raises(ScoringError):
        score(PHQ9, {0: 7})  # not an option
    with pytest.raises(ScoringError):
        score(PHQ9, {10: 0})  # no such item


def test_wellbeing_skips_and_area_minimum():
    # Seeded Nov 22 check: sleep elevated, others typical.
    r = score(WB, seq(3, 1, 3, 3, 1, 3, 3, 2, 1, 3, 1, 3, 3, 1, 4, 1))
    assert r.complete and r.band == "elevated" and r.outcome == "elevated"
    assert {d.name: d.band for d in r.domains} == {
        "Mood": "typical", "Sleep": "elevated", "Stress": "typical", "Connection": "typical"}
    assert r.score is None  # area checks give per-area bands, not a total
    # One skip per area still scores every area (3 of 4 answered).
    a = seq(3, 1, 3, 3, 1, 3, 3, 2, 1, 3, 1, 3, 3, 1, 4, 1)
    for i in (0, 4, 8, 12):
        del a[i]
    r = score(WB, a, skipped={0, 4, 8, 12})
    assert r.complete and r.skipped == 4 and all(d.band for d in r.domains)
    # Two skips in sleep: too few answers to say anything about sleep.
    a2 = dict(a)
    del a2[5]
    r = score(WB, a2, skipped={0, 4, 5, 8, 12})
    sleep = next(d for d in r.domains if d.name == "Sleep")
    assert sleep.band is None and sleep.answered == 2 and r.complete and r.band == "typical"


def test_wellbeing_not_finished_until_every_item_visited():
    r = score(WB, seq(3, 1, 3, 2, 1, 3))
    assert not r.complete and r.outcome == "incomplete"


def test_wellbeing_all_skipped_is_incomplete():
    r = score(WB, {}, skipped=set(range(16)))
    assert not r.complete and r.band is None


def test_wellbeing_three_elevated_areas_suggests_review():
    worst = {i: (0 if WB.items[i].reverse else 4) for i in range(16)}
    r = score(WB, worst)
    assert r.band == "elevated" and r.review_recommended and r.outcome == "review"


# ── Safety item ─────────────────────────────────────────────────────────────
def test_safety_item_detection():
    assert not is_safety_response(PHQ9, 8, 0)
    assert all(is_safety_response(PHQ9, 8, v) for v in (1, 2, 3))
    assert not is_safety_response(PHQ9, 7, 3)
    assert not any(is_safety_response(GAD7, i, 3) for i in range(7))


def test_safety_response_forces_professional_review_even_when_typical():
    r = score(PHQ9, seq(0, 0, 0, 0, 0, 0, 0, 0, 1))
    assert r.band == "typical" and r.safety_flag and r.outcome == "review"
    # Sticky: a later change to 0 does not clear a flag raised in the session.
    r = score(PHQ9, seq(0, 0, 0, 0, 0, 0, 0, 0, 0), safety_flag=True)
    assert r.outcome == "review"
    # Incomplete stays incomplete but keeps the flag.
    r = score(PHQ9, {8: 2})
    assert r.outcome == "incomplete" and r.safety_flag


# ── Suggested next (deterministic rule) ─────────────────────────────────────
class _R:
    def __init__(self, iid, at, domains=None):
        self.instrument_id, self.completed_at, self.domains = iid, at, domains or []


def test_suggest_next_rule():
    now = datetime(2026, 12, 6, tzinfo=timezone.utc)
    assert suggest_next([], set(), now)["instrument_id"] == "wellbeing"
    assert suggest_next([], {"wellbeing"}, now) is None
    wb = _R("wellbeing", datetime(2026, 11, 22, 14, 35, tzinfo=timezone.utc),
            [{"name": "Mood", "band": "typical"}, {"name": "Sleep", "band": "elevated"},
             {"name": "Stress", "band": "mild"}])
    s = suggest_next([wb], set(), now)
    assert s["instrument_id"] == "isi" and "sleep stood out" in s["reason"] and "22 Nov" in s["reason"]
    # Sleep check taken recently → next area that stood out.
    s = suggest_next([wb, _R("isi", now - timedelta(days=3))], set(), now)
    assert s["instrument_id"] == "pss10"
    # In progress counts too; nothing else stands out → no suggestion.
    assert suggest_next([wb, _R("isi", now - timedelta(days=3))], {"pss10"}, now) is None
    # Old sleep result does not block it.
    assert suggest_next([wb, _R("isi", now - timedelta(days=40))], set(), now)["instrument_id"] == "isi"


# ── API ─────────────────────────────────────────────────────────────────────
CONSENTS = {"screening_ack": True, "processing": True}


async def _start(client, h, iid, **extra):
    r = await client.post("/assessment/sessions", json={"instrument_id": iid, "consents": CONSENTS, **extra},
                          headers=h)
    assert r.status_code == 201, r.text
    return r.json()["session"]


async def test_instruments_catalogue(client, make_user):
    _, h = await make_user()
    r = (await client.get("/assessment/instruments", headers=h)).json()
    assert r["catalogue"] == ["phq9", "gad7", "pss10", "isi", "brs", "ucla3", "who5", "dass21", "k10"]
    locked = {i["id"] for i in r["instruments"] if i["locked"]}
    assert locked == {"asrs", "pcptsd5", "mdq"}
    phq = (await client.get("/assessment/instruments/phq9", headers=h)).json()
    # PHQ-9 is public domain: its English wording ships with the migrations.
    assert phq["items"][8]["safety"] is True and phq["items"][0]["text"] == "Little interest or pleasure in doing things"
    pss = (await client.get("/assessment/instruments/pss10", headers=h)).json()
    assert pss["items"][0]["text"] == "[LICENSED ITEM TEXT]"  # needs permission: never shipped
    assert phq["scale"][3] == {"label": "Nearly every day", "value": 3}
    isi = (await client.get("/assessment/instruments/isi", headers=h)).json()
    assert isi["items"][3]["options"][0]["label"] == "Very satisfied"
    assert "items" not in (await client.get("/assessment/instruments/asrs", headers=h)).json()
    assert (await client.get("/assessment/instruments/nope", headers=h)).status_code == 404
    assert (await client.get("/assessment/instruments")).status_code == 401


async def test_start_needs_both_required_ticks_and_respects_locks(client, make_user):
    _, h = await make_user()
    r = await client.post("/assessment/sessions", json={"instrument_id": "gad7",
                                                        "consents": {"screening_ack": True}}, headers=h)
    assert r.status_code == 422
    r = await client.post("/assessment/sessions", json={"instrument_id": "asrs", "consents": CONSENTS}, headers=h)
    assert r.status_code == 403
    _, ph = await make_user(role="professional")
    r = await client.post("/assessment/sessions", json={"instrument_id": "gad7", "consents": CONSENTS}, headers=ph)
    assert r.status_code == 403


async def test_session_resumes_and_finishes(client, make_user, db):
    uid, h = await make_user()
    s = await _start(client, h, "gad7")
    again = await client.post("/assessment/sessions", json={"instrument_id": "gad7", "consents": CONSENTS},
                              headers=h)
    assert again.json()["resumed"] is True and again.json()["session"]["id"] == s["id"]
    sid = s["id"]
    for i, v in enumerate([1, 2, 1]):
        r = await client.put(f"/assessment/sessions/{sid}/answers/{i}", json={"value": v, "position": i + 1},
                             headers=h)
        assert r.status_code == 200 and r.json()["safety"] is None
    listed = (await client.get("/assessment/sessions", headers=h)).json()["sessions"]
    assert listed[0]["answered"] == 3 and listed[0]["position"] == 3 and listed[0]["answers"] == {"0": 1, "1": 2, "2": 1}
    # Bad answer, no skipping on licensed checks, not finished yet.
    assert (await client.put(f"/assessment/sessions/{sid}/answers/3", json={"value": 9}, headers=h)).status_code == 422
    assert (await client.post(f"/assessment/sessions/{sid}/skip/3", headers=h)).status_code == 422
    early = await client.post(f"/assessment/sessions/{sid}/finish", headers=h)
    assert early.status_code == 409 and "3 of 7" in early.json()["detail"]  # the optional question is not counted
    for i, v in enumerate([1, 2, 1, 2], start=3):
        await client.put(f"/assessment/sessions/{sid}/answers/{i}", json={"value": v}, headers=h)
    # Changing an answer replaces it.
    await client.put(f"/assessment/sessions/{sid}/answers/0", json={"value": 3}, headers=h)
    res = await client.post(f"/assessment/sessions/{sid}/finish", headers=h)
    assert res.status_code == 201, res.text
    j = res.json()
    assert j["score"] == 12 and j["band"] == "elevated" and j["outcome"] == "elevated"
    assert j["review_status"] == "screening_result_not_diagnosis" and j["status_note"].startswith("A screening")
    assert j["instrument_version"] == "2026.2" and j["scoring_version"] == "v1.2"
    assert j["raw_responses"]["0"] == 3 and j["skipped_items"] == [] and j["safety"] is None
    assert (await client.get("/assessment/sessions", headers=h)).json()["sessions"] == []
    # Someone else can't see it.
    _, other = await make_user()
    assert (await client.get(f"/assessment/results/{j['id']}", headers=other)).status_code == 404
    assert (await client.post(f"/assessment/sessions/{sid}/finish", headers=other)).status_code == 404


async def test_wellbeing_skip_and_discard(client, make_user):
    _, h = await make_user()
    s = await _start(client, h, "wellbeing")
    sid = s["id"]
    await client.put(f"/assessment/sessions/{sid}/answers/0", json={"value": 2}, headers=h)
    r = await client.post(f"/assessment/sessions/{sid}/skip/0", json={"position": 1}, headers=h)
    assert r.json()["session"]["skipped"] == [0] and r.json()["session"]["answers"] == {}
    r = await client.put(f"/assessment/sessions/{sid}/answers/0", json={"value": 1}, headers=h)
    assert r.json()["session"]["skipped"] == []
    assert (await client.patch(f"/assessment/sessions/{sid}", json={"position": 5}, headers=h)).json()[
        "session"]["position"] == 5
    assert (await client.delete(f"/assessment/sessions/{sid}", headers=h)).status_code == 204
    assert (await client.get(f"/assessment/sessions/{sid}", headers=h)).status_code == 404
    # A fresh start after discarding begins empty.
    s2 = await _start(client, h, "wellbeing")
    assert s2["id"] != sid and s2["answered"] == 0


async def test_wellbeing_with_skips_gives_area_bands(client, make_user):
    _, h = await make_user()
    sid = (await _start(client, h, "wellbeing"))["id"]
    answers = [3, 1, 3, 3, 1, 3, 3, 2, 1, 3, 1, 3, 3, 1, 4, 1]
    for i, v in enumerate(answers):
        if i == 12:
            await client.post(f"/assessment/sessions/{sid}/skip/{i}", headers=h)
        else:
            await client.put(f"/assessment/sessions/{sid}/answers/{i}", json={"value": v}, headers=h)
    j = (await client.post(f"/assessment/sessions/{sid}/finish", headers=h)).json()
    assert j["skipped"] == 1 and j["skipped_items"] == [12] and j["score"] is None
    assert {d["name"]: d["band_label"] for d in j["domains"]}["Sleep"] == "Elevated"
    assert j["band"] == "elevated"


async def test_safety_item_triggers_on_save(client, make_user, db):
    from sqlalchemy import select

    from app.core.audit import verify_chain
    from app.modules.safety.models import SafetyEvent

    uid, h = await make_user()
    sid = (await _start(client, h, "phq9"))["id"]
    for i in range(8):
        r = await client.put(f"/assessment/sessions/{sid}/answers/{i}", json={"value": 0}, headers=h)
        assert r.json()["safety"] is None
    r = await client.put(f"/assessment/sessions/{sid}/answers/8", json={"value": 1}, headers=h)
    j = r.json()
    assert j["safety"]["tier"] == 1 and any(x["number"] == "14416" for x in j["safety"]["resources"])
    assert j["safety"]["event_id"] and j["session"]["safety_flag"] is True
    events = (await db.execute(select(SafetyEvent).where(SafetyEvent.user_id == uid))).scalars().all()
    assert len(events) == 1 and events[0].source == "assessment" and events[0].trigger == "phq9_item9"
    assert events[0].tier == 1
    # Same answer again: resources shown again, no duplicate event.
    r = await client.put(f"/assessment/sessions/{sid}/answers/8", json={"value": 2}, headers=h)
    assert r.json()["safety"]["tier"] == 1
    # Changing it back does not clear the flag; the result goes to review.
    await client.put(f"/assessment/sessions/{sid}/answers/8", json={"value": 0}, headers=h)
    res = (await client.post(f"/assessment/sessions/{sid}/finish", headers=h)).json()
    assert res["band"] == "typical" and res["outcome"] == "review" and res["safety_flag"] is True
    assert "safety_item_endorsed" in res["flags"] and res["safety"]["tier"] == 1
    await db.rollback()
    events = (await db.execute(select(SafetyEvent).where(SafetyEvent.user_id == uid))).scalars().all()
    assert len(events) == 1
    ok, _ = await verify_chain(db)
    assert ok


async def _complete(client, h, iid, values):
    sid = (await _start(client, h, iid))["id"]
    for i, v in enumerate(values):
        await client.put(f"/assessment/sessions/{sid}/answers/{i}", json={"value": v}, headers=h)
    r = await client.post(f"/assessment/sessions/{sid}/finish", headers=h)
    assert r.status_code == 201, r.text
    return r.json()


async def test_history_filter_delete_and_suggestion(client, make_user, db):
    from sqlalchemy import select

    from app.core.audit import AuditEntry

    uid, h = await make_user()
    assert (await client.get("/assessment/suggested", headers=h)).json()["suggestion"]["instrument_id"] == "wellbeing"
    wb = await _complete(client, h, "wellbeing", [3, 1, 3, 3, 1, 3, 3, 2, 1, 3, 1, 3, 3, 1, 4, 1])
    s = (await client.get("/assessment/suggested", headers=h)).json()["suggestion"]
    assert s["instrument_id"] == "isi" and s["reason"].startswith("Suggested because sleep stood out")
    isi = await _complete(client, h, "isi", [1, 1, 1, 1, 1, 1, 1])
    assert (await client.get("/assessment/suggested", headers=h)).json()["suggestion"] is None
    all_ = (await client.get("/assessment/results", headers=h)).json()["results"]
    assert [r["id"] for r in all_] == [isi["id"], wb["id"]]
    sleep = (await client.get("/assessment/results", params={"area": "sleep"}, headers=h)).json()["results"]
    assert [r["id"] for r in sleep] == [isi["id"]]
    assert (await client.get("/assessment/results", params={"area": "nope"}, headers=h)).status_code == 422
    assert (await client.delete(f"/assessment/results/{isi['id']}", headers=h)).status_code == 204
    assert (await client.get(f"/assessment/results/{isi['id']}", headers=h)).status_code == 404
    acts = (await db.execute(select(AuditEntry.action).where(AuditEntry.target_id == isi["id"]))).scalars().all()
    assert "assessment.result_deleted" in acts and "assessment.result_created" in acts


async def test_sharing_requires_consent(client, make_user, db):
    from app.modules.assessment.service import shared_results_for

    uid, h = await make_user()
    pid, _ = await make_user(role="professional", full_name="Dr. Test Pro")
    other_pid, _ = await make_user(role="professional")
    res = await _complete(client, h, "gad7", [0, 0, 1, 0, 0, 1, 0])
    url = f"/assessment/results/{res['id']}/share"
    assert (await client.post(url, json={"professional_id": str(pid), "confirm": False}, headers=h)).status_code == 422
    r = await client.post(url, json={"professional_id": str(pid), "confirm": True}, headers=h)
    assert r.status_code == 403
    await client.put("/consents/clinical_sharing", json={"granted": True, "source": "assessment"}, headers=h)
    bad = await client.post(url, json={"professional_id": str(uuid.uuid4()), "confirm": True}, headers=h)
    assert bad.status_code == 404
    r = await client.post(url, json={"professional_id": str(pid), "confirm": True}, headers=h)
    assert r.status_code == 200 and r.json()["shared_with"]["name"] == "Dr. Test Pro"
    listed = (await client.get(f"/assessment/results/{res['id']}", headers=h)).json()
    assert listed["shared_with"]["professional_id"] == str(pid)
    shared = await shared_results_for(db, uid, pid)
    assert [x["id"] for x in shared] == [res["id"]] and "raw_responses" not in shared[0]
    assert await shared_results_for(db, uid, other_pid) == []
    r = await client.delete(url, headers=h)
    assert r.json()["shared_with"] is None
    await db.rollback()
    assert await shared_results_for(db, uid, pid) == []


async def test_share_ticked_at_start(client, make_user, db):
    from app.modules.assessment.service import shared_results_for

    uid, h = await make_user()
    pid, _ = await make_user(role="professional", full_name="Dr. Intro")
    body = {"instrument_id": "ucla3", "consents": {**CONSENTS, "share": True}, "share_with": str(pid)}
    assert (await client.post("/assessment/sessions", json=body, headers=h)).status_code == 403
    await client.put("/consents/clinical_sharing", json={"granted": True}, headers=h)
    r = await client.post("/assessment/sessions", json=body, headers=h)
    sid = r.json()["session"]["id"]
    for i in range(3):
        await client.put(f"/assessment/sessions/{sid}/answers/{i}", json={"value": 3}, headers=h)
    res = (await client.post(f"/assessment/sessions/{sid}/finish", headers=h)).json()
    assert res["shared_with"]["name"] == "Dr. Intro" and res["band"] == "elevated"
    assert [x["id"] for x in await shared_results_for(db, uid, pid)] == [res["id"]]


async def test_expired_session_is_dropped(client, make_user, db):
    from app.modules.assessment.models import AssessmentSession

    _, h = await make_user()
    sid = (await _start(client, h, "who5"))["id"]
    s = await db.get(AssessmentSession, uuid.UUID(sid))
    s.last_activity_at = s.last_activity_at - timedelta(days=8)
    await db.commit()
    assert (await client.get("/assessment/sessions", headers=h)).json()["sessions"] == []
    assert (await client.put(f"/assessment/sessions/{sid}/answers/0", json={"value": 1}, headers=h)).status_code == 404


async def test_seed_matches_app(db, make_user):
    from sqlalchemy import select

    from app.modules.assessment import seed as seed_mod
    from app.modules.assessment.models import AssessmentResult, AssessmentSession
    from app.modules.identity.models import User

    uid, _ = await make_user(first_name="Maya")
    maya = await db.get(User, uid)
    await seed_mod.seed(db, {"maya": maya})
    await db.commit()
    rows = (await db.execute(select(AssessmentResult).where(AssessmentResult.user_id == uid)
                             .order_by(AssessmentResult.completed_at.desc()))).scalars().all()
    assert [(r.instrument_id, r.outcome) for r in rows] == [
        ("phq9", "typical"), ("pss10", "mild"), ("wellbeing", "elevated"), ("phq9", "mild"), ("isi", "elevated")]
    s = (await db.execute(select(AssessmentSession).where(AssessmentSession.user_id == uid))).scalar_one()
    assert s.instrument_id == "wellbeing" and len(s.answers) == 6 and s.position == 6
