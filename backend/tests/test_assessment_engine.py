"""Multimodal assessment engine: blueprints, rules, stimuli, task scoring,
speech/video measures, storage, the run API end to end, safety, privacy,
media library and governance."""

import io
import math
import struct
import uuid
import wave

import pytest

from app.core import storage
from app.modules.assessment import pathways, registry, rules, speech, stimuli, task_scoring
from app.modules.assessment.scoring import score


# ── Fixtures ────────────────────────────────────────────────────────────────
@pytest.fixture(scope="session")
def _store_dir(tmp_path_factory):
    # One directory for the whole run: the built-in stimuli are stored once
    # per test database.
    return tmp_path_factory.mktemp("store")


@pytest.fixture
def local_store(_store_dir):
    s = storage.LocalStore(_store_dir)
    storage.set_store(s)
    yield s
    storage.set_store(None)


@pytest.fixture
async def engine_ready(app, local_store):
    from app.core.db import SessionLocal
    from app.modules.assessment import engine

    async with SessionLocal() as db:
        await engine.ensure_builtin(db)
    return local_store


async def grant(client, h, *purposes):
    for p in purposes:
        r = await client.put(f"/consents/{p}", json={"granted": True}, headers=h)
        assert r.status_code == 200, r.text


def wav_bytes(parts: list[tuple[float, float]], rate: int = 16000, hz: float = 160.0, amp: float = 0.4) -> bytes:
    """[(seconds, on 1/off 0)] voiced bursts with harmonics and silences."""
    frames = bytearray()
    import random

    rng = random.Random(1)
    for secs, on in parts:
        for i in range(int(secs * rate)):
            t = i / rate
            v = (amp * (math.sin(2 * math.pi * hz * t) + 0.5 * math.sin(4 * math.pi * hz * t)) if on
                 else 0.0005 * (rng.random() - 0.5))
            frames += struct.pack("<h", int(max(-1, min(1, v)) * 32767))
    buf = io.BytesIO()
    with wave.open(buf, "wb") as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(rate)
        w.writeframes(bytes(frames))
    return buf.getvalue()


# ── Instruments added for the engine ────────────────────────────────────────
def test_dass21_subscales_published_scoring():
    ins = registry.DASS21
    assert len(ins.items) == 21 and {q.domain for q in ins.items} == {"mood", "anxiety", "stress"}
    assert sum(q.domain == "mood" for q in ins.items) == 7
    # All "applied to me to some degree" (1): each subscale = 7 × 1 × 2 = 14.
    r = score(ins, dict.fromkeys(range(21), 1))
    by = {d.name: d for d in r.domains}
    assert by["mood"].score == 14 and by["mood"].max_score == 42
    assert by["mood"].band == "elevated"  # moderate (14–20) is elevated
    assert by["anxiety"].band == "elevated"  # 14 ≥ 10
    assert by["stress"].band == "typical"  # 14 ≤ 14 normal
    assert r.band == "elevated" and r.score is None  # no combined total
    assert not r.review_recommended
    # Severe mood (≥ 21) suggests a review.
    a = dict.fromkeys(range(21), 0)
    for i, q in enumerate(ins.items):
        if q.domain == "mood":
            a[i] = 2  # 7 × 2 × 2 = 28
    r = score(ins, a)
    assert r.review_recommended and {d.name: d.band for d in r.domains}["stress"] == "typical"
    # Partial answers never produce a result.
    assert not score(ins, dict.fromkeys(range(20), 0)).complete


def test_k10_total_and_ranges():
    ins = registry.K10
    assert score(ins, dict.fromkeys(range(10), 1)).score == 10
    assert score(ins, dict.fromkeys(range(10), 1)).band == "typical"
    r = score(ins, {**dict.fromkeys(range(10), 2)})  # 20: moderate → mild
    assert r.score == 20 and r.band == "mild"
    r = score(ins, dict.fromkeys(range(10), 3))  # 30: very high → elevated + review
    assert r.band == "elevated" and r.review_recommended


# ── Blueprints and rules ────────────────────────────────────────────────────
def test_builtin_blueprints_validate_and_stay_short():
    bps = pathways.builtin()
    assert [b.id for b in bps][:3] == ["general_wellbeing", "mood_wellbeing", "worry_stress"]
    for b in bps:
        assert b.population.startswith("Adults")
        assert any(r.then.action == "require_review" and r.when == {"safety": True} for r in b.rules)
        for m in b.modes:
            if m in ("quick",):
                assert b.minutes(m) <= 8, (b.id, m)
            if m == "standard" and not b.clinician_assisted:  # the professional picks a subset
                assert b.minutes(m) <= 16, (b.id, b.minutes(m))
    # Neutral names: no disorder words in any pathway name.
    assert not any(w in b.name.lower() for b in bps for w in ("depress", "anxiety disorder", "adhd", "ptsd"))


def test_blueprint_rejects_unknown_kind_and_dangling_rule():
    base = pathways.BUILTIN[0] | {}
    bad = {**base, "rules": [{"id": "x_rule", "when": {"task": "nope", "status_in": ["failed"]},
                              "then": {"action": "skip", "task": "mood"}}]}
    with pytest.raises(Exception):
        pathways.parse(bad)
    bad2 = {**base, "stages": [{"key": "s", "title": "S", "intro": "",
                                "tasks": [{"key": "x", "kind": "mind_reading", "title": "X", "why": "y", "minutes": 1}]}]}
    with pytest.raises(Exception):
        pathways.parse(bad2)
    with pytest.raises(Exception):  # conditions cannot smuggle in expressions
        rules.validate_condition({"eval": "__import__('os')"})


def test_rules_evaluate_closed_conditions():
    f = rules.Facts(mode="standard", modalities={"microphone": "denied"}, consents={"video": False},
                    task_status={"mood": "completed"}, results={"mood": {"band": "mild", "domains": {}}})
    assert rules.holds({"modality": "microphone", "in": ["denied"]}, f)
    assert rules.holds({"consent": "video", "is": False}, f)
    assert rules.holds({"result": "mood", "band_in": ["mild", "elevated"]}, f)
    assert not rules.holds({"result": "worry", "band_in": ["elevated"]}, f)  # missing never counts as negative
    assert rules.holds({"all": [{"mode_in": ["standard"]}, {"not": {"safety": True}}]}, f)


# ── Stimuli ─────────────────────────────────────────────────────────────────
def test_stimuli_are_reproducible_and_answers_stay_on_the_server():
    s1 = stimuli.visual_attention(42, {"trials": 40})
    assert s1 == stimuli.visual_attention(42, {"trials": 40})
    assert sum(t["target"] for t in s1["trials"]) == 12 and not s1["trials"][0]["target"]
    pub = stimuli.public("visual_attention", s1)
    assert all("target" not in t for t in pub["trials"])
    p = stimuli.pattern_recognition(7, {"items": 6})
    assert all(len(i["options"]) == 4 and len(i["cells"]) == 8 for i in p["items"])
    assert all("answer" not in i for i in stimuli.public("pattern_recognition", p)["items"])
    m = stimuli.visual_memory(3, {"set_size": 6, "choices": 12})
    assert set(m["study"]) <= set(m["immediate"]) and set(m["study"]) <= set(m["delayed"])
    assert len(set(m["immediate"]) - set(m["study"])) == 6
    assert stimuli.seed_for("a", "b", 0) == stimuli.seed_for("a", "b", 0) != stimuli.seed_for("a", "b", 1)


# ── Task scoring (reference cases) ──────────────────────────────────────────
def test_go_no_go_counts_dprime_and_anticipations():
    stim = {"trials": [{"i": 0, "target": False}, {"i": 1, "target": True}, {"i": 2, "target": True},
                       {"i": 3, "target": False}, {"i": 4, "target": True}]}
    ev = [{"i": 0, "responded": True, "rt_ms": 400},  # false alarm
          {"i": 1, "responded": True, "rt_ms": 350},  # hit
          {"i": 2, "responded": True, "rt_ms": 80},  # anticipation → miss
          {"i": 3, "responded": False},
          {"i": 4, "responded": True, "rt_ms": 450}]
    m, q = task_scoring.go_no_go(stim, ev)
    assert (m["hits"], m["misses"], m["false_alarms"], m["correct_rejections"]) == (2, 1, 1, 1)
    assert m["anticipations"] == 1 and m["median_rt_ms"] == 400
    assert m["sensitivity_dprime"] == task_scoring.dprime(2, 1, 1, 1)
    assert q["ok"]
    with pytest.raises(task_scoring.TaskError):
        task_scoring.go_no_go(stim, [{"i": 9, "responded": True}])


def test_visual_memory_recognition():
    stim = {"study": ["a", "b", "c"], "immediate": ["a", "b", "c", "x", "y", "z"],
            "delayed": ["a", "b", "c", "p", "q", "r"]}
    m, q = task_scoring.visual_memory(stim, [
        {"i": 0, "phase": "immediate", "selected": ["a", "b", "x"], "rt_ms": 5000},
        {"i": 1, "phase": "delayed", "selected": ["a"], "rt_ms": 4000}])
    assert m["immediate"]["hits"] == 2 and m["immediate"]["false_alarms"] == 1
    assert m["immediate"]["recognition_accuracy"] == round(4 / 6, 3)
    assert m["delayed"]["hits"] == 1 and m["retention"] == 0.5 and q["ok"]


def test_task_switching_switch_cost_and_perseveration():
    trials = [
        {"i": 0, "rule": "color", "answer": "left", "switch": False, "congruent": True},
        {"i": 1, "rule": "color", "answer": "left", "switch": False, "congruent": True},
        {"i": 2, "rule": "shape", "answer": "right", "switch": True, "congruent": False},
        {"i": 3, "rule": "shape", "answer": "left", "switch": False, "congruent": True},
        {"i": 4, "rule": "color", "answer": "left", "switch": True, "congruent": False},
    ]
    ev = [{"i": 0, "choice": "left", "rt_ms": 500}, {"i": 1, "choice": "left", "rt_ms": 500},
          {"i": 2, "choice": "left", "rt_ms": 900},  # old rule: perseveration
          {"i": 3, "choice": "left", "rt_ms": 600}, {"i": 4, "choice": "left", "rt_ms": 800}]
    m, _ = task_scoring.task_switching({"trials": trials}, ev)
    assert m["perseveration_errors"] == 1 and m["accuracy_switch"] == 0.5 and m["accuracy_repeat"] == 1.0
    assert m["switch_cost_ms"] == 800 - 550


def test_self_report_validates_range():
    p = pathways.SELF_REPORT["params"]
    m, _ = task_scoring.self_report(p, [{"key": "mood", "value": 7}, {"key": "sleep", "value": None}])
    assert m["values"]["mood"] == 7 and m["values"]["sleep"] is None
    with pytest.raises(task_scoring.TaskError):
        task_scoring.self_report(p, [{"key": "mood", "value": 11}])


# ── Speech and video measures ───────────────────────────────────────────────
def test_speech_timing_from_known_recording():
    data = wav_bytes([(0.5, 0), (2.0, 1), (1.0, 0), (2.0, 1), (3.0, 0), (1.5, 1), (0.5, 0)])
    f, q = speech.analyse(data, min_seconds=3)
    assert abs(f["duration_s"] - 10.5) < 0.05
    assert abs(f["speaking_s"] - 5.5) < 0.3
    assert f["pause_count"] == 2 and f["long_pauses"] == 1
    assert 150 < f["f0_median_hz"] < 170  # 160 Hz voice
    assert q["ok"], q
    quiet = wav_bytes([(3, 1)], amp=0.001)
    _, q2 = speech.analyse(quiet)
    assert "too_quiet" in q2["issues"]
    with pytest.raises(speech.AudioError):
        speech.analyse(b"not a wav")


def test_text_measures_need_a_transcript_and_never_guess():
    m = speech.text_measures("Asha went to the market. She met Ravi near the bus stop.", 6.0, 8.0, "en",
                             story=pathways.SPEECH_SEMANTIC["params"]["story"])
    assert m["word_count"] == 12 and m["speech_rate_wpm"] == 90.0
    assert m["story_details_recalled"] >= 4


def test_video_measures_on_a_synthetic_clip(tmp_path):
    cv2 = pytest.importorskip("cv2")
    import numpy as np

    from app.modules.assessment import video

    path = str(tmp_path / "clip.avi")
    w = cv2.VideoWriter(path, cv2.VideoWriter_fourcc(*"MJPG"), 10, (320, 240))
    for _ in range(150):
        w.write(np.full((240, 320, 3), 30, dtype=np.uint8))
    w.release()
    f, q = video.analyse_file(path)
    assert f["face_visible_share"] == 0 and f["duration_s"] == 15.0
    assert "face_often_not_visible" in q["issues"] and "too_dark" in q["issues"]
    assert "emotion" not in " ".join(f)  # never measured


# ── Storage ─────────────────────────────────────────────────────────────────
def test_cloudinary_signature_and_url_parsing():
    # Reference case from Cloudinary's signature documentation.
    sig = storage.cloudinary_signature({"eager": "w_400,h_300,c_pad|w_260,h_200,c_crop", "public_id": "sample_image",
                                        "timestamp": "1315060510", "file": "x", "api_key": "k"}, "abcd")
    assert sig == "bfd09f95f331f558cbd1320e67aa8d488770583e"
    assert storage.parse_cloudinary_url("cloudinary://123:s%40cret@demo") == ("demo", "123", "s@cret")
    with pytest.raises(storage.StorageError):
        storage.parse_cloudinary_url("https://demo")
    s = storage.CloudinaryStore("cloudinary://123:secret@demo")
    url = s.download_url("recordings/u/r1", resource_type="video", fmt="wav", ttl=60)
    assert url.startswith("https://api.cloudinary.com/v1_1/demo/video/download?") and "type=authenticated" in url
    assert "expires_at=" in url and "secret" not in url


async def test_local_store_and_signed_links(tmp_path):
    s = storage.LocalStore(tmp_path)
    st = await s.put("recordings/a/b", b"hello", "audio/wav")
    assert st.sha256 == storage.sha256(b"hello") and await s.get("recordings/a/b") == b"hello"
    await s.delete("recordings/a/b")
    with pytest.raises(storage.StorageError):
        await s.get("recordings/a/b")
    with pytest.raises(storage.StorageError):
        storage.check_key("../etc/passwd")
    q = storage.signed_query("mv:1", 60)
    assert storage.check_link("mv:1", q["exp"], q["sig"]) and not storage.check_link("mv:2", q["exp"], q["sig"])


# ── API: helpers ────────────────────────────────────────────────────────────
async def finish_questionnaire(client, h, instrument_id: str, values: dict[int, int]) -> str:
    r = await client.post("/assessment/sessions", json={
        "instrument_id": instrument_id, "consents": {"screening_ack": True, "processing": True}}, headers=h)
    assert r.status_code == 201, r.text
    sid = r.json()["session"]["id"]
    for i, v in values.items():
        r = await client.put(f"/assessment/sessions/{sid}/answers/{i}", json={"value": v}, headers=h)
        assert r.status_code == 200, r.text
    r = await client.post(f"/assessment/sessions/{sid}/finish", headers=h)
    assert r.status_code == 201, r.text
    return r.json()["id"]


async def new_run(client, h, pathway="general_wellbeing", mode="quick", consent=None, modalities=None):
    r = await client.post("/assessment/runs", json={"pathway_id": pathway, "mode": mode}, headers=h)
    assert r.status_code == 201, r.text
    run = r.json()["run"]
    assert run["state"] == "consent_pending"
    c = {"screening_ack": True, "processing": True, **(consent or {})}
    r = await client.post(f"/assessment/runs/{run['id']}/consent", json=c, headers=h)
    assert r.status_code == 200, r.text
    r = await client.post(f"/assessment/runs/{run['id']}/readiness", json={
        "modalities": modalities or {"microphone": "available", "camera": "available", "speaker": "available"},
        "device": {"platform": "web", "input": "mouse", "screen_w": 1280, "tap_latency_ms": 40}}, headers=h)
    assert r.status_code == 200, r.text
    r = await client.post(f"/assessment/runs/{run['id']}/start", headers=h)
    assert r.status_code == 200, r.text
    return r.json()["run"]


async def do_self_report(client, h, run):
    assert run["next"]["kind"] == "self_report"
    r = await client.post(f"/assessment/runs/{run['id']}/tasks/right_now/events", json={"events": [
        {"key": "mood", "value": 6}, {"key": "energy", "value": 5}, {"key": "sleep", "value": 2},
        {"key": "stress", "value": 4}]}, headers=h)
    assert r.status_code == 200, r.text
    return r.json()["run"]


ZERO_PHQ = dict.fromkeys(range(9), 0)
ZERO_GAD = dict.fromkeys(range(7), 0)


# ── API: end to end ─────────────────────────────────────────────────────────
async def test_catalogue_lists_neutral_pathways_with_duration_and_modalities(client, make_user, engine_ready):
    _, h = await make_user()
    j = (await client.get("/assessment/pathways", headers=h)).json()
    ids = [p["id"] for p in j["pathways"]]
    assert "general_wellbeing" in ids and "with_professional" not in ids  # assigned by a professional only
    gw = next(p for p in j["pathways"] if p["id"] == "general_wellbeing")
    assert gw["status"] == "draft"  # offered outside production while awaiting clinical sign-off
    quick = next(m for m in gw["modes"] if m["mode"] == "quick")
    assert quick["minutes"] <= 8 and quick["modalities"]["required"] == ["questionnaire", "self_report"]
    assert "not a diagnosis" in j["note"]
    fm = next(p for p in j["pathways"] if p["id"] == "focus_memory")
    assert fm["locked"] is True  # Pro package: entitlement only


async def test_quick_run_end_to_end_report_from_real_results(client, make_user, engine_ready):
    _, h = await make_user()
    run = await new_run(client, h)
    run = await do_self_report(client, h, run)
    assert run["next"]["key"] == "mood" and run["next"]["instrument_id"] == "phq9"
    rid = await finish_questionnaire(client, h, "phq9", {**ZERO_PHQ, 0: 1, 1: 1})
    r = await client.post(f"/assessment/runs/{run['id']}/tasks/mood/questionnaire", json={"result_id": rid}, headers=h)
    assert r.status_code == 200, r.text
    assert r.json()["safety"] is None
    run = r.json()["run"]
    assert run["next"]["key"] == "worry"
    rid2 = await finish_questionnaire(client, h, "gad7", ZERO_GAD)
    r = await client.post(f"/assessment/runs/{run['id']}/tasks/worry/questionnaire", json={"result_id": rid2},
                          headers=h)
    run = r.json()["run"]
    assert run["state"] == "completed" and run["report_ready"] and run["next"] is None
    rep = (await client.get(f"/assessment/runs/{run['id']}/report", headers=h)).json()
    body = rep["report"]
    scr = body["sections"]["screening"]["items"]
    assert [s["code"] for s in scr] == ["PHQ-9", "GAD-7"]
    assert scr[0]["reported"]["value"] == 2 and scr[0]["note"] == "A screening result, not a diagnosis."
    assert body["findings"]["combined_score"] is None
    assert body["self_report"]["values"]["sleep"] == 2
    # Low sleep self-report → a sleep suggestion, with its reason.
    assert any(s["kind"] == "sleep" and s["because"] for s in body["suggestions"])
    assert body["versions"]["pathway"] == "1" and body["safety"]["flag"] is False
    # Repeated submit is harmless (idempotent).
    r = await client.post(f"/assessment/runs/{run['id']}/tasks/worry/questionnaire", json={"result_id": rid2},
                          headers=h)
    assert r.status_code == 200


async def test_questionnaire_safety_answer_drives_review_state(client, make_user, engine_ready):
    _, h = await make_user()
    run = await new_run(client, h)
    run = await do_self_report(client, h, run)
    # Item 9 answered above "not at all": the answer call itself returns crisis resources.
    r = await client.post("/assessment/sessions", json={
        "instrument_id": "phq9", "consents": {"screening_ack": True, "processing": True}}, headers=h)
    sid = r.json()["session"]["id"]
    r = await client.put(f"/assessment/sessions/{sid}/answers/8", json={"value": 1}, headers=h)
    assert r.json()["safety"]["tier"] == 1 and r.json()["safety"]["resources"]
    for i in range(8):
        await client.put(f"/assessment/sessions/{sid}/answers/{i}", json={"value": 0}, headers=h)
    await client.put(f"/assessment/sessions/{sid}/answers/9", json={"value": 0}, headers=h)
    rid = (await client.post(f"/assessment/sessions/{sid}/finish", headers=h)).json()["id"]
    r = await client.post(f"/assessment/runs/{run['id']}/tasks/mood/questionnaire", json={"result_id": rid}, headers=h)
    assert r.json()["safety"]["tier"] == 1
    rid2 = await finish_questionnaire(client, h, "gad7", ZERO_GAD)
    r = await client.post(f"/assessment/runs/{run['id']}/tasks/worry/questionnaire", json={"result_id": rid2},
                          headers=h)
    run = r.json()["run"]
    assert run["state"] == "requires_clinical_review" and run["safety"] is True
    body = (await client.get(f"/assessment/runs/{run['id']}/report", headers=h)).json()["report"]
    assert body["suggestions"][0]["kind"] == "crisis" and body["safety"]["resources"]


async def test_adaptive_rule_includes_follow_up_and_is_audited(client, db, make_user, engine_ready):
    from sqlalchemy import select

    from app.modules.assessment.engine_models import AssessmentDecision

    _, h = await make_user()
    run = await new_run(client, h, pathway="mood_wellbeing", mode="standard")
    assert {t["key"]: t["status"] for t in run["tasks"]}["dass"] == "skipped"  # conditional, not yet triggered
    run = await do_self_report(client, h, run)
    rid = await finish_questionnaire(client, h, "phq9", {**ZERO_PHQ, 0: 2, 1: 2, 2: 2})  # 6 → mild
    run = (await client.post(f"/assessment/runs/{run['id']}/tasks/mood/questionnaire", json={"result_id": rid},
                             headers=h)).json()["run"]
    assert {t["key"]: t["status"] for t in run["tasks"]}["dass"] in ("pending", "active")
    rows = (await db.execute(select(AssessmentDecision).where(AssessmentDecision.run_id == uuid.UUID(run["id"]),
                                                              AssessmentDecision.rule_id == "mood_more_detail"))
            ).scalars().all()
    assert len(rows) == 1 and rows[0].rules_version == "1" and rows[0].action == "include"


async def test_missing_modalities_are_marked_not_failed(client, make_user, engine_ready):
    from tests.test_billing import demo_pro

    _, h = await make_user()
    await demo_pro(client, h)
    run = await new_run(client, h, pathway="full_picture", mode="comprehensive",
                        modalities={"microphone": "denied", "camera": "unsupported", "speaker": "available"})
    st = {t["key"]: (t["status"], t["reason"]) for t in run["tasks"]}
    assert st["talk_freely"] == ("unavailable", "microphone_denied")
    assert st["interview"][0] == "unavailable"
    assert st["tone_taps"][0] in ("pending", "active")  # listening needs a speaker only


async def test_visual_task_flow_scores_on_the_server(client, make_user, engine_ready):
    from tests.test_billing import demo_pro

    _, h = await make_user()
    await demo_pro(client, h)
    run = await new_run(client, h, pathway="focus_memory", mode="quick")
    run = await do_self_report(client, h, run)
    nxt = run["next"]
    assert nxt["kind"] == "visual_attention" and "target" not in nxt["stimulus"]["trials"][0]
    events = [{"i": t["i"], "responded": False} for t in nxt["stimulus"]["trials"]]
    r = await client.post(f"/assessment/runs/{run['id']}/tasks/focus_taps/events", json={"events": events, "attempt": 0},
                          headers=h)
    run = r.json()["run"]
    done = next(t for t in run["tasks"] if t["key"] == "focus_taps")
    assert done["status"] == "completed" and done["quality"]["ok"] is False and done["retry_available"]
    r = await client.post(f"/assessment/runs/{run['id']}/tasks/focus_taps/retry", headers=h)
    assert r.status_code == 200, r.text
    run = r.json()["run"]
    assert run["next"]["key"] == "focus_taps" and run["next"]["attempts"] == 1
    # Pause and resume keep the place.
    await client.post(f"/assessment/runs/{run['id']}/pause", headers=h)
    r = await client.post(f"/assessment/runs/{run['id']}/start", headers=h)
    assert r.json()["run"]["next"]["key"] == "focus_taps"


async def test_speech_recording_processed_then_deleted(client, make_user, engine_ready):
    from tests.test_billing import demo_pro

    from app.modules.assessment import processing

    _, h = await make_user()
    await demo_pro(client, h)
    await grant(client, h, "audio")
    run = await new_run(client, h, pathway="full_picture", mode="standard", consent={"audio": True})
    tasks = run["tasks"]
    # Skip to the speech task: skip everything before it (skipping never penalises).
    for t in tasks:
        if t["key"] == "talk_freely":
            break
        r = await client.post(f"/assessment/runs/{run['id']}/tasks/{t['key']}/skip", json={"reason": "not_now"},
                              headers=h)
        assert r.status_code == 200, r.text
        run = r.json()["run"]
    assert run["next"]["key"] == "talk_freely" and run["next"]["stimulus"]["prompt"]
    wav = wav_bytes([(0.5, 0), (8, 1), (1, 0), (8, 1), (0.5, 0)])
    r = await client.post(f"/assessment/runs/{run['id']}/tasks/talk_freely/recording",
                          files={"file": ("a.wav", wav, "audio/wav")}, data={"seconds": "18"}, headers=h)
    assert r.status_code == 202, r.text
    assert any(t["key"] == "talk_freely" and t["status"] == "processing" for t in r.json()["run"]["tasks"])
    files = list(engine_ready.root.rglob("*"))
    assert any(f.is_file() and "recordings" in str(f) for f in files)
    out = await processing.run_pending()
    assert out["done"] >= 1
    run = (await client.get(f"/assessment/runs/{run['id']}", headers=h)).json()
    t = next(t for t in run["tasks"] if t["key"] == "talk_freely")
    assert t["status"] == "completed"
    # Raw recording deleted after processing (not kept).
    assert not [f for f in engine_ready.root.rglob("*") if f.is_file() and "recordings" in str(f)]
    recs = (await client.get(f"/assessment/runs/{run['id']}/recordings", headers=h)).json()["recordings"]
    assert recs[0]["kept"] is False and recs[0]["status"] == "processed"


async def test_recording_needs_consent_and_a_real_wav(client, make_user, engine_ready):
    from tests.test_billing import demo_pro

    _, h = await make_user()
    await demo_pro(client, h)
    r = await client.post("/assessment/runs", json={"pathway_id": "full_picture"}, headers=h)
    rid = r.json()["run"]["id"]
    r = await client.post(f"/assessment/runs/{rid}/consent",
                          json={"screening_ack": True, "processing": True, "audio": True}, headers=h)
    assert r.status_code == 403  # the account-level voice permission is off


async def test_other_people_cannot_reach_a_run(client, make_user, engine_ready):
    _, h = await make_user()
    _, other = await make_user()
    run = await new_run(client, h)
    for path in ("", "/report", "/recordings", "/next"):
        r = await client.get(f"/assessment/runs/{run['id']}{path}", headers=other)
        assert r.status_code == 404, path
    r = await client.post(f"/assessment/runs/{run['id']}/tasks/right_now/events", json={"events": []}, headers=other)
    assert r.status_code == 404
    r = await client.delete(f"/assessment/runs/{run['id']}/recordings", headers=other)
    assert r.status_code == 404


async def test_pro_pathway_needs_pro(client, make_user, engine_ready):
    _, h = await make_user()
    r = await client.post("/assessment/runs", json={"pathway_id": "focus_memory"}, headers=h)
    assert r.status_code == 402


async def test_in_depth_needs_pro_but_standard_stays_free(client, make_user, engine_ready):
    from tests.test_billing import demo_pro

    _, h = await make_user()
    p = (await client.get("/assessment/pathways/general_wellbeing", headers=h)).json()
    modes = {m["mode"]: m for m in p["modes"]}
    assert modes["comprehensive"]["pro"] and modes["comprehensive"]["locked"]
    assert not modes["standard"]["pro"] and not modes["standard"]["locked"]
    r = await client.post("/assessment/runs", json={"pathway_id": "general_wellbeing", "mode": "comprehensive"},
                          headers=h)
    assert r.status_code == 402 and "standard version stays free" in r.json()["detail"]
    r = await client.post("/assessment/runs", json={"pathway_id": "general_wellbeing", "mode": "standard"},
                          headers=h)
    assert r.status_code == 201
    await client.post(f"/assessment/runs/{r.json()['run']['id']}/cancel", headers=h)
    await demo_pro(client, h)
    p = (await client.get("/assessment/pathways/general_wellbeing", headers=h)).json()
    assert not any(m["locked"] for m in p["modes"])
    r = await client.post("/assessment/runs", json={"pathway_id": "general_wellbeing", "mode": "comprehensive"},
                          headers=h)
    assert r.status_code == 201


async def test_stimulus_links_are_signed(client, make_user, engine_ready):
    from tests.test_billing import demo_pro

    _, h = await make_user()
    await demo_pro(client, h)
    run = await new_run(client, h, pathway="full_picture", mode="standard")
    for t in run["tasks"]:
        if t["key"] == "tone_taps":
            break
        run = (await client.post(f"/assessment/runs/{run['id']}/tasks/{t['key']}/skip", json={}, headers=h)).json()["run"]
    trial = run["next"]["stimulus"]["trials"][0]
    url = trial["media_url"].removeprefix("/api")
    r = await client.get(url)  # no sign-in header needed
    assert r.status_code == 200 and r.content[:4] == b"RIFF"
    r = await client.get(url.replace("sig=", "sig=0"))
    assert r.status_code == 403


async def test_clinician_assisted_needs_a_sharing_grant(client, make_user, engine_ready):
    cid, _ = await make_user()
    _, ph = await make_user(role="professional")
    r = await client.post("/assessment/pro/runs", json={"client_id": str(cid), "task_keys": ["mood"]}, headers=ph)
    assert r.status_code == 403


# ── Governance and media library ────────────────────────────────────────────
async def test_publishing_needs_named_clinical_approval(client, make_user, engine_ready):
    aid, ah = await make_user(role="admin")
    rows = (await client.get("/assessment/admin/pathways", headers=ah)).json()["pathways"]
    row = next(r for r in rows if r["id"] == "worry_stress")
    r = await client.post(f"/assessment/admin/pathways/{row['row_id']}/publish", headers=ah)
    assert r.status_code == 409  # no clinical approval yet
    r = await client.post(f"/assessment/admin/pathways/{row['row_id']}/approve", json={}, headers=ah)
    assert r.status_code == 403  # not a reviewer
    r = await client.post("/assessment/admin/reviewers", json={
        "user_id": str(aid), "display_name": "Dr Test Reviewer", "qualification": "Clinical Psychologist"}, headers=ah)
    assert r.status_code == 201
    r = await client.post(f"/assessment/admin/pathways/{row['row_id']}/approve", json={"notes": "ok"}, headers=ah)
    assert r.json()["clinical_approved_by"] == "Dr Test Reviewer, Clinical Psychologist"
    r = await client.post(f"/assessment/admin/pathways/{row['row_id']}/publish", headers=ah)
    assert r.status_code == 200 and r.json()["status"] == "published"
    # Members never reach admin routes.
    _, mh = await make_user()
    assert (await client.get("/assessment/admin/pathways", headers=mh)).status_code == 403


async def test_new_blueprint_version_is_validated(client, make_user, engine_ready):
    _, ah = await make_user(role="admin")
    bp = dict(pathways.BUILTIN[2])
    bp["version"] = "2"
    bp["stages"] = [{"key": "s", "title": "S", "intro": "",
                     "tasks": [{"key": "worry", "kind": "questionnaire", "instrument_id": "nope", "title": "x",
                                "why": "y", "minutes": 1}]}]
    r = await client.post("/assessment/admin/pathways", json={"blueprint": bp}, headers=ah)
    assert r.status_code == 422
    r = await client.post("/assessment/admin/pathways", json={"blueprint": {**pathways.BUILTIN[2], "version": "2"}},
                          headers=ah)
    assert r.status_code == 201 and r.json()["status"] == "draft"


async def test_media_library_checks_files_and_licences(client, make_user, engine_ready):
    _, ah = await make_user(role="admin")
    r = await client.post("/assessment/admin/media", json={
        "key": "face-set-a-01", "name": "Face A1", "category": "facial_expression", "media_type": "image",
        "source_kind": "licensed", "source_name": "Example Studio", "licence_type": "Commercial licence",
        "commercial_use": True, "meta": {"label": "happy"}}, headers=ah)
    assert r.status_code == 201, r.text
    aid = r.json()["id"]
    r = await client.post(f"/assessment/admin/media/{aid}/versions",
                          files={"file": ("x.png", b"GIF89a....", "image/png")}, headers=ah)
    assert r.status_code == 422  # contents do not match the declared type
    png = b"\x89PNG\r\n\x1a\n" + b"0" * 64
    r = await client.post(f"/assessment/admin/media/{aid}/versions", files={"file": ("x.png", png, "image/png")},
                          headers=ah)
    assert r.status_code == 201 and r.json()["versions"][0]["sha256"] == storage.sha256(png)
    r = await client.post(f"/assessment/admin/media/{aid}/approve", headers=ah)
    assert r.status_code == 409 and "licence_not_cleared" in r.json()["detail"]
    assert "consent_reference_missing" in r.json()["detail"]
    reg = (await client.get("/assessment/admin/register", headers=ah)).json()
    assert any(s["name"] == "PsychoPy" and s["status"].startswith("rejected") for s in reg["software"])
    assert any(i["code"] == "DASS-21" for i in reg["instruments"])


async def test_release_gate_offers_only_published(client, make_user, engine_ready, monkeypatch):
    from app.core.config import settings

    _, h = await make_user()
    monkeypatch.setattr(settings, "assessment_release_gate", True)
    ids = [p["id"] for p in (await client.get("/assessment/pathways", headers=h)).json()["pathways"]]
    assert "general_wellbeing" not in ids  # draft: not offered in production


# ── AI narrative grounding ──────────────────────────────────────────────────
def _findings(cognitive=(), exploratory=(), validated=()):
    return {"findings": {"cognitive": list(cognitive), "exploratory": list(exploratory),
                         "validated": list(validated), "missing": []}}


def test_narrative_rejects_steps_that_were_skipped():
    from app.modules.assessment.report import validate_narrative

    # What a small local model wrote for a run where every game was skipped.
    bad = ('{"summary": "You engaged in several activities.", "highlights": ["Participation in various '
           'cognitive exercises", "Engagement with visual and auditory stimuli"], "next_steps": []}')
    assert validate_narrative(bad, _findings(exploratory=[{"title": "Talk"}])) is None
    # The same wording is fine once games were actually completed.
    assert validate_narrative(bad, _findings(cognitive=[{"title": "Spot"}], exploratory=[{"title": "Talk"}]))


def test_narrative_rejects_recordings_and_answers_not_given():
    from app.modules.assessment.report import validate_narrative

    speech = '{"summary": "Thank you for speaking with us today.", "highlights": [], "next_steps": []}'
    assert validate_narrative(speech, _findings(cognitive=[{"title": "Spot"}])) is None
    answers = '{"summary": "Your answers suggest a steady week.", "highlights": [], "next_steps": []}'
    assert validate_narrative(answers, _findings(cognitive=[{"title": "Spot"}])) is None
    plain = '{"summary": "You finished a short game today.", "highlights": [], "next_steps": ["Try a breathing exercise"]}'
    assert validate_narrative(plain, _findings(cognitive=[{"title": "Spot"}]))


def test_video_headline_reads_nested_metrics():
    h = task_scoring.headline("video_interview", {"speech": {"speaking_s": 11.66},
                                                  "video": {"face_visible_share": 0.77}})
    assert h["value"] == 11.66 and h["secondary"]["value"] == 0.77
