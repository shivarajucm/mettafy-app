"""Assessment scoring against each instrument's published scoring rules,
the approved-wording loader and the production release gate."""

import itertools
import json
import uuid
from dataclasses import replace
from fractions import Fraction

import pytest

from app.modules.assessment import registry, wording
from app.modules.assessment.scoring import applicable, applicable_count, band_for, score
from app.modules.assessment.service import build_result
from app.modules.assessment.wording import WordingError, WordingStore, parse

R = registry


def seq(*v):
    return dict(enumerate(v))


# ── Published severity ranges ───────────────────────────────────────────────
@pytest.mark.parametrize("ins,edges", [
    # (last typical, first somewhat elevated, last somewhat elevated, first elevated)
    (R.PHQ9, (4, 5, 9, 10)),   # minimal 0–4, mild 5–9, moderate 10+
    (R.GAD7, (4, 5, 9, 10)),   # minimal 0–4, mild 5–9, moderate 10+
    (R.PSS10, (13, 14, 26, 27)),  # low 0–13, moderate 14–26, high 27–40
    (R.ISI, (7, 8, 14, 15)),   # none 0–7, subthreshold 8–14, clinical 15+
    (R.UCLA3, (5, 6, 6, 7)),   # 3–5 not lonely, 6+ lonely
])
def test_band_edges_follow_published_ranges(ins, edges):
    t, m0, m1, e = edges
    assert band_for(ins, t) == "typical"
    assert band_for(ins, m0) == "mild" and band_for(ins, m1) == "mild"
    assert band_for(ins, e) == "elevated"


@pytest.mark.parametrize("ins,review_from", [(R.PHQ9, 15), (R.GAD7, 15), (R.ISI, 22)])
def test_review_from_the_published_severe_range(ins, review_from):
    """PHQ-9 15+ (moderately severe), GAD-7 15+ (severe), ISI 22+ (severe)."""
    assert ins.review_at == review_from


def test_phq9_and_gad7_ranges_and_scales():
    assert [o.label for o in R.FREQ4] == ["Not at all", "Several days", "More than half the days",
                                          "Nearly every day"]
    assert score(R.PHQ9, seq(*[3] * 9)).max_score == 27
    assert score(R.GAD7, seq(*[3] * 7)).max_score == 21


def test_pss10_reverse_items_are_4_5_7_8():
    assert [n + 1 for n, q in enumerate(R.PSS10.items) if q.reverse] == [4, 5, 7, 8]


def test_brs_reverse_items_are_2_4_6():
    assert [n + 1 for n, q in enumerate(R.BRS.items) if q.reverse] == [2, 4, 6]


def test_isi_item_options():
    assert [len(R.ISI.options_for(i)) for i in range(7)] == [5] * 7
    assert R.ISI.options_for(3)[0].label == "Very satisfied"
    assert score(R.ISI, seq(*[4] * 7)).max_score == 28


# ── BRS: average 1–5, "low" below 3.00 ──────────────────────────────────────
def test_brs_every_answer_set_bands_on_the_exact_average():
    for answers in itertools.product(range(1, 6), repeat=6):
        r = score(R.BRS, seq(*answers))
        total = sum(5 + 1 - v if R.BRS.items[i].reverse else v for i, v in enumerate(answers))
        mean = Fraction(total, 6)
        assert r.reported.unit == "mean" and r.reported.value == round(total / 6, 2)
        assert (r.reported.min, r.reported.max) == (1, 5)
        assert r.band == ("typical" if mean >= 3 else "mild")
        assert r.outcome != "elevated" and not r.review_recommended


def test_brs_band_edge_is_exactly_three():
    at_three = score(R.BRS, seq(3, 3, 3, 3, 3, 3))  # average 3.00 → normal range
    assert (at_three.reported.value, at_three.band) == (3.0, "typical")
    below = score(R.BRS, seq(3, 3, 3, 3, 3, 4))  # 17/6 = 2.83 → low
    assert (below.reported.value, below.band) == (2.83, "mild")


# ── WHO-5: percentage = raw × 4 ─────────────────────────────────────────────
def test_who5_every_answer_set_reports_percentage():
    for answers in itertools.product(range(6), repeat=5):
        raw = sum(answers)
        r = score(R.WHO5, seq(*answers))
        assert (r.score, r.reported.value, r.reported.unit) == (raw, raw * 4, "percent")
        # Over 50% typical; 28% or less is where a depression screening is advised.
        expected = "typical" if raw * 4 > 50 else "elevated" if raw * 4 <= 28 else "mild"
        assert r.band == expected


def test_sum_scored_checks_report_their_total():
    r = score(R.PHQ9, seq(1, 1, 1, 1, 1, 1, 1, 0, 0))
    assert (r.reported.value, r.reported.min, r.reported.max, r.reported.unit) == (7, 0, 27, "total")


# ── PC-PTSD-5 ───────────────────────────────────────────────────────────────
def test_pcptsd5_entry_question_no_ends_the_check():
    ins = R.PCPTSD5
    assert ins.items[0].gate and [o.value for o in ins.scale] == [0, 1]
    r = score(ins, {0: 0})
    assert r.complete and (r.answered, r.total) == (1, 1)
    assert (r.score, r.band, r.outcome, r.criteria) == (0, "typical", "typical", ["gate_closed"])
    # Answers left over from before the entry answer changed are ignored.
    r = score(ins, {0: 0, 1: 1, 2: 1, 3: 1})
    assert r.complete and r.score == 0 and r.outcome == "typical"


def test_pcptsd5_positive_at_three_yes():
    ins = R.PCPTSD5
    assert not score(ins, {0: 1, 1: 1}).complete
    two = score(ins, seq(1, 1, 1, 0, 0, 0))
    assert (two.score, two.max_score, two.band, two.outcome) == (2, 5, "typical", "typical")
    three = score(ins, seq(1, 1, 1, 1, 0, 0))
    assert (three.score, three.band, three.outcome) == (3, "elevated", "review")
    assert three.criteria == ["symptom_count_met"] and three.reported.unit == "count"


def test_pcptsd5_gate_keeps_only_applicable_answers_in_the_record():
    r = score(R.PCPTSD5, {0: 0, 1: 1, 2: 1})
    rec = build_result(uuid.uuid4(), R.PCPTSD5, {0: 0, 1: 1, 2: 1}, set(), r)
    assert rec.raw_responses == {"0": 0} and rec.question_count == 1 and rec.criteria == ["gate_closed"]
    assert applicable_count(R.PCPTSD5, {0: 1}) == 6


# ── PHQ-9 / GAD-7 daily-life question ───────────────────────────────────────
def test_daily_life_question_is_not_scored():
    q = R.PHQ9.items[9]
    assert not q.scored and q.ask_if_any and q.skippable
    assert [o.label for o in R.PHQ9.options_for(9)] == ["Not difficult at all", "Somewhat difficult",
                                                         "Very difficult", "Extremely difficult"]
    base = seq(1, 1, 1, 1, 1, 1, 1, 0, 0)
    without = score(R.PHQ9, base)
    with_it = score(R.PHQ9, {**base, 9: 3})
    assert without.complete and with_it.complete
    assert (without.score, without.max_score, without.band) == (with_it.score, with_it.max_score, with_it.band)
    assert (without.functional, with_it.functional) == (None, 3)
    assert with_it.max_score == 27 and R.GAD7.scored_items == list(range(7))


def test_daily_life_question_only_when_a_problem_is_reported():
    none = seq(*[0] * 9)
    assert 9 not in applicable(R.PHQ9, none) and 9 in applicable(R.PHQ9, {0: 1})
    r = score(R.PHQ9, {**none, 9: 2})  # left over from before the answers changed
    assert r.functional is None and r.complete and r.total == 9
    rec = build_result(uuid.uuid4(), R.PHQ9, {**none, 9: 2}, set(), r)
    assert "9" not in rec.raw_responses


async def test_api_daily_life_answer_on_the_result(client, make_user):
    _, h = await make_user()
    sid = (await client.post("/assessment/sessions", json={"instrument_id": "gad7", "consents": CONSENTS},
                             headers=h)).json()["session"]["id"]
    for i, v in enumerate([1, 1, 0, 0, 0, 0, 0, 2]):
        await client.put(f"/assessment/sessions/{sid}/answers/{i}", json={"value": v}, headers=h)
    res = (await client.post(f"/assessment/sessions/{sid}/finish", headers=h)).json()
    assert res["score"] == 2 and res["functional_difficulty"] == {"value": 2, "max": 3, "label": "Very difficult"}
    # Skipping it is fine.
    sid = (await client.post("/assessment/sessions", json={"instrument_id": "gad7", "consents": CONSENTS},
                             headers=h)).json()["session"]["id"]
    for i, v in enumerate([1, 1, 0, 0, 0, 0, 0]):
        await client.put(f"/assessment/sessions/{sid}/answers/{i}", json={"value": v}, headers=h)
    assert (await client.post(f"/assessment/sessions/{sid}/skip/7", headers=h)).status_code == 200
    res = (await client.post(f"/assessment/sessions/{sid}/finish", headers=h)).json()
    assert res["functional_difficulty"] is None and res["skipped_items"] == [7]


# ── MDQ: all three parts ────────────────────────────────────────────────────
def _mdq(yes: int, same_period: int, problem: int) -> dict[int, int]:
    return {**{i: (1 if i < yes else 0) for i in range(13)}, 13: same_period, 14: problem}


@pytest.mark.parametrize("yes,same,problem,positive", [
    (7, 1, 2, True),     # the minimum positive screen
    (13, 1, 3, True),
    (6, 1, 3, False),    # too few symptoms
    (13, 0, 3, False),   # not in the same period
    (13, 1, 1, False),   # only a minor problem
    (0, 0, 0, False),
])
def test_mdq_positive_needs_all_three_parts(yes, same, problem, positive):
    r = score(R.MDQ, _mdq(yes, same, problem))
    assert r.complete and r.score == yes and r.max_score == 13
    assert r.band == ("elevated" if positive else "typical")
    assert r.outcome == ("review" if positive else "typical")


def test_mdq_records_which_parts_were_met():
    assert score(R.MDQ, _mdq(8, 0, 2)).criteria == ["symptom_count_met", "moderate_or_serious_problem"]
    assert [o.label for o in R.MDQ.options_for(14)] == ["No problem", "Minor problem", "Moderate problem",
                                                         "Serious problem"]
    assert not score(R.MDQ, {i: 1 for i in range(13)}).complete


# ── ASRS v1.1 Part A: per-item thresholds ───────────────────────────────────
def test_asrs_item_thresholds():
    assert [q.threshold for q in R.ASRS.items] == [2, 2, 2, 3, 3, 3]  # Sometimes ×3, Often ×3
    assert [o.label for o in R.ASRS.scale] == ["Never", "Rarely", "Sometimes", "Often", "Very often"]


@pytest.mark.parametrize("answers,count,positive", [
    ((2, 2, 2, 2, 2, 2), 3, False),  # "Sometimes" does not count on items 4–6
    ((2, 2, 2, 3, 0, 0), 4, True),
    ((1, 1, 1, 4, 4, 4), 3, False),  # "Rarely" does not count on items 1–3
    ((4, 4, 4, 4, 4, 4), 6, True),
    ((0, 0, 0, 0, 0, 0), 0, False),
])
def test_asrs_positive_at_four(answers, count, positive):
    r = score(R.ASRS, seq(*answers))
    assert (r.score, r.max_score) == (count, 6)
    assert r.outcome == ("review" if positive else "typical")


# ── Approved wording ────────────────────────────────────────────────────────
def _wording(ins, **over) -> dict:
    data = {"instrument_version": ins.version, "source": "Test source", "attribution": "Test credit",
            "stem": "Approved stem", "items": [f"Approved item {n + 1}" for n in range(len(ins.items))]}
    data.update(over)
    return data


def test_wording_parse_checks_against_registry():
    w = parse(R.ISI, "en", _wording(R.ISI, item_options={"3": ["a", "b", "c", "d", "e"]}))
    assert w.items[0] == "Approved item 1" and w.item_options[3][0] == "a"
    bad = [
        _wording(R.ISI, instrument_version="1999.1"),
        _wording(R.ISI, items=["only one"]),
        _wording(R.ISI, scale=["too", "few"]),
        _wording(R.ISI, item_options={"0": ["x"] * 5}),  # item 1 uses the shared scale
        _wording(R.ISI, item_options={"3": ["x"] * 4}),
        _wording(R.ISI, source=""),
        _wording(R.ISI, items=["", *["x"] * 6]),
    ]
    for data in bad:
        with pytest.raises(WordingError):
            parse(R.ISI, "en", data)
    with pytest.raises(WordingError):
        parse(R.ISI, "xx", _wording(R.ISI))


def test_wording_store_loads_valid_files_and_refuses_the_rest(tmp_path):
    (tmp_path / "phq9").mkdir()
    (tmp_path / "phq9" / "en.json").write_text(json.dumps(_wording(R.PHQ9)), encoding="utf-8")
    (tmp_path / "phq9" / "hi.json").write_text(json.dumps(_wording(R.PHQ9, items=["x"])), encoding="utf-8")
    (tmp_path / "nope").mkdir()
    (tmp_path / "nope" / "en.json").write_text("{}", encoding="utf-8")
    store = WordingStore(tmp_path)
    assert store.languages("phq9") == {"en": "Test credit"}
    assert len(store.errors) == 2
    # No validated Hindi wording: the approved English original is used.
    assert store.best(R.PHQ9, "hi").language == "en"
    assert store.best(R.GAD7, "en") is None
    assert WordingStore(None).languages("phq9") == {} and WordingStore(tmp_path / "missing").errors == []


# ── Release gate ────────────────────────────────────────────────────────────
def test_nothing_is_release_ready_until_signed_off():
    for ins in R.ALL:
        blockers = R.release_blockers(ins)
        assert "thresholds_not_approved" in blockers
        if ins.licensed:
            assert {"licence_not_cleared", "wording_not_loaded"} <= set(blockers)
    assert R.release_blockers(R.WELLBEING) == ["thresholds_not_approved"]  # our own wording


def test_release_ready_when_licence_wording_attribution_and_sign_off_are_in_place():
    cleared = replace(R.PHQ9, licence=replace(R.PHQ9.licence, cleared=True, reference="Legal memo 1"),
                      review_status=R.APPROVED)
    assert R.release_blockers(cleared, {"en": "Credit"}) == []
    assert R.release_blockers(cleared, {"en": ""}) == ["attribution_missing"]
    assert R.release_blockers(cleared, {"hi": "Credit"}) == ["wording_not_loaded"]


def test_every_third_party_instrument_has_a_licence_record():
    for ins in R.ALL:
        assert ins.licence.commercial in {"own", "free", "permission", "paid"}
        assert ins.licensed == (ins.licence.commercial != "own")
        assert ins.licence.terms and ins.licence.holder
        if ins.licensed:
            assert not ins.licence.cleared  # set only after legal sign-off
    assert R.ISI.licence.commercial == "paid"


def test_renamed_id_still_resolves():
    assert R.get("pcl5") is R.PCPTSD5 and R.get("pcptsd5") is R.PCPTSD5


# ── API ─────────────────────────────────────────────────────────────────────
CONSENTS = {"screening_ack": True, "processing": True}


@pytest.fixture
def wording_dir(tmp_path):
    (tmp_path / "phq9").mkdir()
    (tmp_path / "phq9" / "en.json").write_text(json.dumps(_wording(R.PHQ9)), encoding="utf-8")
    labels = ["hi-0", "hi-1", "hi-2", "hi-3"]
    (tmp_path / "phq9" / "hi.json").write_text(
        json.dumps(_wording(R.PHQ9, stem="Hindi stem", items=[f"hi item {n}" for n in range(10)], scale=labels)),
        encoding="utf-8")
    wording.set_store(WordingStore(tmp_path))
    yield tmp_path
    wording.set_store(None)


async def test_api_serves_approved_wording_in_the_persons_language(client, make_user, wording_dir):
    _, h = await make_user()
    en = (await client.get("/assessment/instruments/phq9", headers=h)).json()
    assert en["items"][0]["text"] == "Approved item 1" and en["language"] == "en"
    assert en["wording_loaded"] and en["attribution"] == "Test credit"
    hi = (await client.get("/assessment/instruments/phq9", headers={**h, "Accept-Language": "hi"})).json()
    assert hi["language"] == "hi" and hi["stem"] == "Hindi stem" and hi["scale"][2]["label"] == "hi-2"
    assert hi["scale"][2]["value"] == 2  # values always come from the registry
    gad = (await client.get("/assessment/instruments/gad7", headers=h)).json()
    assert gad["items"][0]["text"] == "[LICENSED ITEM TEXT]" and not gad["wording_loaded"]
    brs = (await client.get("/assessment/instruments/brs", headers=h)).json()
    assert brs["report"] == "mean" and brs["cuts"] == [3.0, 5.0]
    # The session and result record the language the wording was shown in.
    r = await client.post("/assessment/sessions", json={"instrument_id": "phq9", "consents": CONSENTS},
                          headers={**h, "Accept-Language": "hi"})
    sid = r.json()["session"]["id"]
    assert r.json()["session"]["language"] == "hi"
    for i in range(9):
        await client.put(f"/assessment/sessions/{sid}/answers/{i}", json={"value": 0}, headers=h)
    res = (await client.post(f"/assessment/sessions/{sid}/finish", headers=h)).json()
    assert res["language"] == "hi" and res["reported"] == {"value": 0, "min": 0, "max": 27, "unit": "total"}


async def test_api_reports_brs_average_and_who5_percentage(client, make_user):
    _, h = await make_user()

    async def complete(iid, values):
        sid = (await client.post("/assessment/sessions", json={"instrument_id": iid, "consents": CONSENTS},
                                 headers=h)).json()["session"]["id"]
        for i, v in enumerate(values):
            await client.put(f"/assessment/sessions/{sid}/answers/{i}", json={"value": v}, headers=h)
        return (await client.post(f"/assessment/sessions/{sid}/finish", headers=h)).json()

    brs = await complete("brs", [3, 3, 3, 3, 3, 4])
    assert brs["reported"] == {"value": 2.83, "min": 1.0, "max": 5.0, "unit": "mean"} and brs["band"] == "mild"
    assert brs["scoring_version"] == "v2.0"
    who = await complete("who5", [3, 3, 2, 2, 2])
    assert who["reported"]["value"] == 48 and who["reported"]["unit"] == "percent" and who["band"] == "mild"


async def test_release_gate_hides_checks_that_are_not_cleared(client, make_user, monkeypatch):
    from app.core.config import settings

    _, h = await make_user()
    monkeypatch.setattr(settings, "assessment_release_gate", True)
    listed = (await client.get("/assessment/instruments", headers=h)).json()
    assert listed["instruments"] == [] and listed["catalogue"] == []
    assert (await client.get("/assessment/instruments/phq9", headers=h)).status_code == 404
    r = await client.post("/assessment/sessions", json={"instrument_id": "phq9", "consents": CONSENTS}, headers=h)
    assert r.status_code == 404
    # Production turns the gate on by default.
    monkeypatch.setattr(settings, "assessment_release_gate", None)
    monkeypatch.setattr(settings, "env", "production")
    assert wording.gate_enabled()
    monkeypatch.setattr(settings, "env", "development")
    assert not wording.gate_enabled()


async def test_admin_sees_every_check_with_its_release_status(client, make_user, monkeypatch):
    from app.core.config import settings

    _, h = await make_user()
    _, ah = await make_user(role="admin")
    assert (await client.get("/assessment/admin/instruments", headers=h)).status_code == 403
    monkeypatch.setattr(settings, "assessment_release_gate", True)
    out = (await client.get("/assessment/admin/instruments", headers=ah)).json()
    assert out["gate_enabled"] is True
    assert [i["id"] for i in out["instruments"]] == [i.id for i in R.ALL]
    phq9 = next(i for i in out["instruments"] if i["id"] == "phq9")
    assert phq9["offered"] is False and "thresholds_not_approved" in phq9["blockers"]
    assert phq9["in_catalogue"] is True and set(phq9["licence"]) >= {"holder", "cleared", "terms"}
    assert phq9["question_count"] == R.PHQ9.count


async def test_focused_checks_stay_locked(client, make_user):
    _, h = await make_user()
    for iid in ("asrs", "pcptsd5", "mdq"):
        r = await client.post("/assessment/sessions", json={"instrument_id": iid, "consents": CONSENTS}, headers=h)
        assert r.status_code == 403


def test_readiness_report_lists_every_check():
    from app.modules.assessment import readiness

    lines, ok = readiness.report()
    assert not ok and all(any(ln.startswith(i.id) for ln in lines) for i in R.ALL)
    assert readiness.main(["--strict"], load=False) == 1


# ── Wording in the database (assessment_wording) ────────────────────────────
def _row(ins, language="en", verified_by=None, **over):
    from types import SimpleNamespace

    d = _wording(ins, **over)
    return SimpleNamespace(instrument_id=ins.id, language=language, instrument_version=d["instrument_version"],
                           source=d["source"], attribution=d["attribution"], stem=d.get("stem"),
                           items=d["items"], scale=d.get("scale"), item_options=d.get("item_options", {}),
                           verified_by=verified_by)


def test_database_rows_load_win_over_files_and_need_verifying(tmp_path):
    (tmp_path / "phq9").mkdir()
    (tmp_path / "phq9" / "en.json").write_text(json.dumps(_wording(R.PHQ9, stem="File stem")), encoding="utf-8")
    rows = [_row(R.PHQ9, stem="Row stem"),
            _row(R.GAD7, verified_by="Dr Test, clinical lead"),
            _row(R.BRS, instrument_version="2025.1"),  # an earlier version: kept, not shown
            _row(R.WHO5, items=["too few"])]
    store = WordingStore(tmp_path, rows)
    assert store.get("phq9", "en").stem == "Row stem" and store.get("phq9", "en").origin == "db"
    assert not store.verified("phq9", "en") and store.verified("gad7", "en")
    assert store.get("brs", "en") is None and store.errors == ["db who5/en: items: expected 5, found 1"]
    wording.set_store(store)
    try:
        assert "wording_not_verified" in wording.release_blockers(R.PHQ9)
        assert "wording_not_verified" not in wording.release_blockers(R.GAD7)
    finally:
        wording.set_store(None)


async def test_public_domain_wording_ships_with_the_migrations_unverified(db):
    store = await wording.load(db)
    try:
        for iid in ("phq9", "gad7", "pcptsd5"):
            w = store.get(iid, "en")
            assert w is not None and w.origin == "db" and not w.verified and w.attribution
        assert store.get("phq9", "en").items[0] == "Little interest or pleasure in doing things"
        assert store.get("gad7", "en").items[0] == "Feeling nervous, anxious or on edge"
        assert store.get("pcptsd5", "en").items[0].endswith("Have you ever experienced this kind of event?")
        # Licensed questionnaires are never written into source control.
        for iid in ("pss10", "isi", "asrs", "mdq"):
            assert store.get(iid, "en") is None or store.get(iid, "en").origin == "file"
    finally:
        wording.set_store(None)


async def test_admin_import_clears_verification_when_the_text_changes(db):
    from app.modules.assessment.wording_admin import save

    row, changed = await save(db, "brs", "en", _wording(R.BRS))
    assert changed
    row.verified_by = "Dr Test, clinical lead"
    _, changed = await save(db, "brs", "en", _wording(R.BRS))
    assert not changed and row.verified_by == "Dr Test, clinical lead"
    _, changed = await save(db, "brs", "en", _wording(R.BRS, stem="Edited stem"))
    assert changed and row.verified_by is None
    with pytest.raises(WordingError):
        await save(db, "brs", "en", _wording(R.BRS, items=["one"]))
    await db.rollback()


async def test_api_serves_database_wording(client, make_user, db):
    wording.set_store(None)
    await wording.load(db)
    _, h = await make_user()
    phq = (await client.get("/assessment/instruments/phq9", headers=h)).json()
    assert phq["wording_loaded"] and phq["stem"].startswith("Over the last 2 weeks")
    assert phq["items"][8]["safety"] and phq["items"][9]["ask_if_any"] and not phq["items"][9]["scored"]
    assert [o["label"] for o in phq["items"][9]["options"]][0] == "Not difficult at all"
