"""Wellness: catalogue + search, the deterministic planner, routine edits,
sessions, feedback-based suppression, saved, wind-down and sleep."""

from datetime import timedelta

import pytest

from app.modules.wellness import recommender as rec
from app.modules.wellness.catalog import ACTIVITIES

CATALOG = [dict(a) for a in ACTIVITIES]


# ── fixtures ───────────────────────────────────────────────────────────────
@pytest.fixture(autouse=True)
def no_real_model(monkeypatch):
    """Never reach the real model: the embedder is "down" unless a test
    installs a fake."""
    from app.ai import llm
    from app.modules.wellness import service

    async def down(texts):
        raise llm.AiUnavailable("not in tests")

    monkeypatch.setattr(llm, "embed", down)
    service._qvec_cache.clear()
    service._embedding_job["running"] = False


@pytest.fixture
async def catalog(app):
    """The published launch catalogue plus one draft (never served)."""
    from sqlalchemy import select

    from app.core.db import SessionLocal
    from app.modules.wellness.catalog import REVIEWED_AT
    from app.modules.wellness.models import Activity, ReviewStatus

    async with SessionLocal() as s:
        # Other tests may add their own activities; load the launch catalogue
        # unless it's already there.
        if not await s.scalar(select(Activity.id).where(Activity.slug == ACTIVITIES[0]["slug"])):
            for spec in ACTIVITIES:
                s.add(Activity(**spec, review_status=ReviewStatus.published, reviewed_by="Reviewed",
                               reviewed_at=REVIEWED_AT))
            s.add(Activity(slug="draft-practice", title="Draft grounding", category="stress", minutes=3,
                           formats=["audio"], review_status=ReviewStatus.in_review))
            await s.commit()
    return {a["slug"]: a for a in ACTIVITIES}


async def _member(client, make_user, profile=None):
    _, h = await make_user()
    if profile is not None:
        r = await client.patch("/me", json={"profile": profile}, headers=h)
        assert r.status_code == 200
    return h


# ── planner (pure, deterministic) ──────────────────────────────────────────
def test_plan_follows_appendix_a_for_stress_and_sleep():
    ctx = rec.Context.from_profile({"goals": ["Sleep better", "Feel calmer"]})
    plan = rec.plan_day(CATALOG, ctx)
    by_slot = {p.slot: p for p in plan}
    assert list(by_slot) == rec.SLOTS
    assert CATALOG and by_slot["evening"].slug == "body-scan-sleep"
    assert by_slot["before_sleep"].slug == "wind-down-checklist"
    assert by_slot["afternoon"].slug == "easy-walk"
    assert all(p.reason for p in plan)  # every item explains itself
    assert "sleep" in by_slot["evening"].reason
    for p in plan:  # each item fits its slot's length (§5.4)
        rule = rec.SLOT_RULES[p.slot]
        assert rule.lo <= p.minutes <= rule.hi
    assert len({p.slug for p in plan}) == len(plan)  # no repeats


def test_plan_is_deterministic():
    ctx = rec.Context.from_profile({"goals": ["stress", "focus"]})
    assert rec.plan_day(CATALOG, ctx) == rec.plan_day(list(reversed(CATALOG)), ctx)


def test_suppressed_is_never_suggested():
    ctx = rec.Context.from_profile({"goals": ["sleep"]}, suppressed={"body-scan-sleep", "wind-down-checklist"})
    plan = rec.plan_day(CATALOG, ctx)
    assert not {"body-scan-sleep", "wind-down-checklist"} & {p.slug for p in plan}
    for slot in rec.SLOTS:
        assert all(a["slug"] not in ctx.suppressed for _, a, _ in rec.candidates(CATALOG, slot, ctx))


def test_time_budget_is_respected_and_keeps_one():
    for budget in (10, 20, 30):
        plan = rec.plan_day(CATALOG, rec.Context.from_profile({"daily_minutes": budget}))
        assert 1 <= len(plan) and sum(p.minutes for p in plan) <= budget
    tiny = rec.plan_day(CATALOG, rec.Context.from_profile({"daily_minutes": 3}))
    assert len(tiny) == 1 and tiny[0].minutes <= 3


def test_helpful_feedback_ranks_up_and_explains():
    base = rec.Context.from_profile({})
    liked = rec.Context.from_profile({}, helpful={"five-senses": 2})
    assert rec.plan_day(CATALOG, base)[1].slug != "five-senses"
    midday = {p.slot: p for p in rec.plan_day(CATALOG, liked)}["midday"]
    assert midday.slug == "five-senses"
    assert midday.reason == "You said this helped before."


def test_not_helpful_ranks_down():
    ctx = rec.Context.from_profile({}, not_helpful={"breathing-reset"})
    assert {p.slot: p.slug for p in rec.plan_day(CATALOG, ctx)}["midday"] != "breathing-reset"


def test_variety_avoids_yesterdays_slot_choice():
    first = {p.slot: p.slug for p in rec.plan_day(CATALOG, rec.Context.from_profile({}))}
    ctx = rec.Context.from_profile({}, yesterday=first)
    second = {p.slot: p.slug for p in rec.plan_day(CATALOG, ctx)}
    assert sum(first[s] != second.get(s) for s in first) >= 3


def test_eyes_open_and_chair_preferences():
    ctx = rec.Context.from_profile({"avoid": ["eyes_closed"], "accessibility": ["chair"]})
    by_slug = {a["slug"]: a for a in CATALOG}
    plan = rec.plan_day(CATALOG, ctx)
    assert all(by_slug[p.slug]["eyes_open"] for p in plan)
    assert by_slug[{p.slot: p.slug for p in plan}["morning"]]["chair_friendly"]


def test_intense_or_unreviewed_shapes_are_never_planned():
    hard = dict(CATALOG[1], slug="power-flow", intensity="high", tags=["Morning"])
    ctx = rec.Context.from_profile({})
    assert "power-flow" not in {p.slug for p in rec.plan_day([*CATALOG, hard], ctx)}


def test_learning_content_is_not_a_routine_slot():
    plan = rec.plan_day(CATALOG, rec.Context.from_profile({"goals": ["sleep"]}))
    cats = {a["slug"]: a["category"] for a in CATALOG}
    assert "learning" not in {cats[p.slug] for p in plan}


def test_goal_normalisation_and_minimum_slot():
    assert rec.normalise_goals(["Sleep better", "Feel calmer", "Build a daily habit", "sleep"]) == [
        "sleep", "calm", "habit"]
    items = [{"slot": "morning", "done": True, "minutes": 2},
             {"slot": "evening", "done": False, "minutes": 12},
             {"slot": "midday", "done": False, "minutes": 3}]
    assert rec.minimum_slot(items) == "midday"
    assert rec.minimum_slot([dict(i, done=True) for i in items]) == "morning"


def test_alternative_prefers_reviewed_alternatives():
    by_slug = {a["slug"]: a for a in CATALOG}
    ctx = rec.Context.from_profile({}, suppressed={"eyes-open-orientation"})
    alt = rec.best_alternative(by_slug, by_slug["body-scan-sleep"], "evening", ctx, exclude=set())
    assert alt["slug"] == "wind-down"  # first reviewed alternative that isn't suppressed


def test_seed_week_matches_the_app():
    from app.modules.wellness.seed import THIS_WEEK
    assert sum(m for day in THIS_WEEK.values() for _, m, _, counted in day if counted) == 42


# ── library ────────────────────────────────────────────────────────────────
async def test_only_published_content_is_served(client, make_user, catalog):
    h = await _member(client, make_user)
    r = await client.get("/wellness/activities", headers=h)
    assert r.status_code == 200
    slugs = {a["slug"] for a in r.json()["items"]}
    assert {"body-scan-sleep", "breathing-reset", "five-senses", "wind-down-checklist"} <= slugs
    assert "draft-practice" not in slugs
    assert (await client.get("/wellness/activities/draft-practice", headers=h)).status_code == 404


async def test_library_filters_and_text_search(client, make_user, catalog):
    h = await _member(client, make_user)

    async def slugs(**q):
        r = await client.get("/wellness/activities", params=q, headers=h)
        assert r.status_code == 200, r.text
        return [a["slug"] for a in r.json()["items"]]

    yoga = await slugs(category="yoga")
    assert yoga and all(catalog[s]["category"] == "yoga" for s in yoga)
    assert all(catalog[s]["minutes"] <= 5 for s in await slugs(max_minutes=5))
    assert all(catalog[s]["chair_friendly"] for s in await slugs(chair="true"))
    assert all(catalog[s]["eyes_open"] for s in await slugs(eyes_open="true"))
    assert set(await slugs(format="video")) == {s for s, a in catalog.items() if "video" in a["formats"]}
    found = await slugs(q="grounding")
    assert found[0] == "five-senses"  # title match first
    assert await slugs(q="zzz-nothing") == []
    assert "%" not in "".join(await slugs(q="100%"))  # wildcards are escaped
    assert (await client.get("/wellness/activities")).status_code == 401


async def test_semantic_search_blends_when_embeddings_exist(client, make_user, catalog, monkeypatch):
    from app.ai import llm

    groups = [("sleep", "night", "bed", "drowsy", "wind"), ("breath", "air", "inhale"), ("walk", "step")]

    async def embed(texts):
        out = []
        for t in texts:
            t = t.lower()
            v = [0.0] * 768
            for i, words in enumerate(groups):
                v[i] = 1.0 if any(w in t for w in words) else 0.0
            v[10] = 0.05
            out.append(v)
        return out

    monkeypatch.setattr(llm, "embed", embed)
    h = await _member(client, make_user)
    plain = await client.get("/wellness/activities", params={"q": "drowsy"}, headers=h)
    assert plain.json()["items"] == []  # no text match; vectors are filled after this response
    r = await client.get("/wellness/activities", params={"q": "drowsy"}, headers=h)
    found = [a["slug"] for a in r.json()["items"]]
    assert "sleep-story" in found and "wind-down" in found
    assert "breathing-reset" not in found


async def test_activity_detail_has_alternatives_and_metadata(client, make_user, catalog):
    h = await _member(client, make_user)
    r = await client.get("/wellness/activities/body-scan-sleep", headers=h)
    a = r.json()
    assert r.status_code == 200
    assert [x["slug"] for x in a["alternatives_detail"]] == ["eyes-open-orientation", "wind-down", "sleep-story"]
    assert a["stages"] and a["stop_if"] and a["contraindications"] and a["evidence_note"]
    assert a["reviewed_by"] and a["version"] == 1 and a["language"] == "en"
    br = (await client.get("/wellness/activities/breathing-reset", headers=h)).json()
    assert br["breath"] == {"inhale": 4, "exhale": 6}


async def test_saved_sessions(client, make_user, catalog):
    h = await _member(client, make_user)
    assert (await client.put("/wellness/saved/wind-down", headers=h)).json()["saved"] is True
    await client.put("/wellness/saved/wind-down", headers=h)  # idempotent
    items = (await client.get("/wellness/saved", headers=h)).json()["items"]
    assert [a["slug"] for a in items] == ["wind-down"]
    assert (await client.get("/wellness/activities/wind-down", headers=h)).json()["saved"] is True
    await client.delete("/wellness/saved/wind-down", headers=h)
    assert (await client.get("/wellness/saved", headers=h)).json()["items"] == []
    assert (await client.put("/wellness/saved/no-such", headers=h)).status_code == 404


# ── routine ────────────────────────────────────────────────────────────────
async def test_routine_is_created_once_and_explained(client, make_user, catalog):
    h = await _member(client, make_user, {"goals": ["sleep", "calm"]})
    a = (await client.get("/wellness/routine/today", headers=h)).json()
    b = (await client.get("/wellness/routine/today", headers=h)).json()
    assert a["id"] == b["id"] and len(a["items"]) == 5
    assert [i["slot"] for i in a["items"]] == rec.SLOTS
    assert all(i["reason"] and i["activity"]["title"] for i in a["items"])
    assert a["done_count"] == 0 and a["minutes_left"] == sum(i["activity"]["minutes"] for i in a["items"])


async def test_done_skip_unskip_never_penalise(client, make_user, catalog):
    h = await _member(client, make_user)
    r = (await client.get("/wellness/routine/today", headers=h)).json()
    first, second = r["items"][0]["id"], r["items"][1]["id"]
    r = (await client.patch(f"/wellness/routine/items/{first}", json={"action": "done"}, headers=h)).json()
    assert r["done_count"] == 1
    r = (await client.patch(f"/wellness/routine/items/{second}", json={"action": "skip"}, headers=h)).json()
    assert r["items"][1]["skipped"] and r["done_count"] == 1 and r["total"] == 5
    assert "streak" in r["note"].lower()
    r = (await client.patch(f"/wellness/routine/items/{second}", json={"action": "unskip"}, headers=h)).json()
    assert not r["items"][1]["skipped"]
    r = (await client.patch(f"/wellness/routine/items/{first}", json={"action": "undone"}, headers=h)).json()
    assert r["done_count"] == 0


async def test_swap_to_alternative_or_choice(client, make_user, catalog):
    h = await _member(client, make_user, {"goals": ["sleep"]})
    r = (await client.get("/wellness/routine/today", headers=h)).json()
    evening = next(i for i in r["items"] if i["slot"] == "evening")
    before = evening["activity"]["slug"]
    r = (await client.post(f"/wellness/routine/items/{evening['id']}/swap", json={}, headers=h)).json()
    after = next(i for i in r["items"] if i["slot"] == "evening")
    assert after["activity"]["slug"] != before
    assert after["activity"]["slug"] in catalog[before]["alternatives"] or after["chosen_by"] == "swap"
    r = (await client.post(f"/wellness/routine/items/{evening['id']}/swap",
                           json={"activity_slug": "five-senses"}, headers=h)).json()
    assert next(i for i in r["items"] if i["slot"] == "evening")["activity"]["slug"] == "five-senses"


async def test_edit_mode_sets_and_clears_slots(client, make_user, catalog):
    h = await _member(client, make_user)
    choices = (await client.get("/wellness/routine/slots/midday/choices", headers=h)).json()["items"]
    assert choices and all(2 <= c["minutes"] <= 5 for c in choices)
    r = (await client.put("/wellness/routine/slots/midday", json={"activity_slug": "mindful-pause"},
                          headers=h)).json()
    mid = next(i for i in r["items"] if i["slot"] == "midday")
    assert mid["activity"]["slug"] == "mindful-pause" and mid["chosen_by"] == "person"
    r = (await client.put("/wellness/routine/slots/midday", json={"activity_slug": None}, headers=h)).json()
    assert "midday" not in {i["slot"] for i in r["items"]}


async def test_minimum_day_keeps_shortest_and_restores(client, make_user, catalog):
    h = await _member(client, make_user)
    r = (await client.get("/wellness/routine/today", headers=h)).json()
    shortest = min((i for i in r["items"]), key=lambda i: i["activity"]["minutes"])
    longest = max(r["items"], key=lambda i: i["activity"]["minutes"])
    await client.patch(f"/wellness/routine/items/{longest['id']}", json={"action": "done"}, headers=h)
    m = (await client.put("/wellness/routine/minimum", json={"on": True}, headers=h)).json()
    assert m["minimum_day"] and len(m["items"]) == 1 and m["hidden"] == 4
    assert m["items"][0]["activity"]["minutes"] == shortest["activity"]["minutes"]
    full = (await client.put("/wellness/routine/minimum", json={"on": False}, headers=h)).json()
    assert len(full["items"]) == 5 and full["done_count"] == 1  # progress kept


async def test_routine_access_rules(client, make_user, catalog):
    h = await _member(client, make_user)
    other = await _member(client, make_user)
    item = (await client.get("/wellness/routine/today", headers=h)).json()["items"][0]["id"]
    r = await client.patch(f"/wellness/routine/items/{item}", json={"action": "done"}, headers=other)
    assert r.status_code == 404
    _, pro = await make_user(role="professional")
    assert (await client.get("/wellness/routine/today", headers=pro)).status_code == 403
    far = await client.get("/wellness/routine/today", params={"day": "2020-01-01"}, headers=h)
    assert far.status_code == 422


# ── sessions and feedback ──────────────────────────────────────────────────
async def test_completed_session_counts_and_marks_routine(client, make_user, catalog):
    h = await _member(client, make_user)
    r = (await client.get("/wellness/routine/today", headers=h)).json()
    slug = r["items"][0]["activity"]["slug"]
    s = (await client.post("/wellness/sessions", json={"activity_slug": slug}, headers=h)).json()
    done = (await client.post(f"/wellness/sessions/{s['id']}/complete", json={"seconds": 300, "completed": True},
                              headers=h)).json()
    assert done["count_it"] and done["routine_item_done"] and done["minutes_today"] == 5
    r = (await client.get("/wellness/routine/today", headers=h)).json()
    assert r["items"][0]["done"]
    p = (await client.get("/wellness/practice", headers=h)).json()
    assert len(p["days"]) == 7 and p["days"][-1]["minutes"] == 5 and p["total_minutes"] == 5
    from datetime import date
    from app.core.db import SessionLocal
    from app.modules.wellness.service import practice_minutes
    uid = (await client.get("/me", headers=h)).json()["id"]
    today = date.fromisoformat(p["days"][-1]["day"])
    async with SessionLocal() as db:
        by_day = await practice_minutes(db, uid, today - timedelta(days=6), today)
    assert len(by_day) == 7 and by_day[today] == 5 and sum(by_day.values()) == 5


async def test_stopping_early_counts_only_if_chosen(client, make_user, catalog):
    h = await _member(client, make_user)
    s = (await client.post("/wellness/sessions", json={"activity_slug": "wind-down"}, headers=h)).json()
    r = (await client.post(f"/wellness/sessions/{s['id']}/complete", json={"seconds": 120, "completed": False},
                           headers=h)).json()
    assert r["count_it"] is False and r["minutes_today"] == 0
    r = (await client.post(f"/wellness/sessions/{s['id']}/complete",
                           json={"seconds": 120, "completed": False, "count_it": True}, headers=h)).json()
    assert r["count_it"] is True and r["minutes_today"] == 2 and r["completed"] is False


async def test_uncomfortable_suppresses_for_this_person_only(client, make_user, catalog):
    h = await _member(client, make_user, {"goals": ["sleep", "calm"]})
    other = await _member(client, make_user, {"goals": ["sleep", "calm"]})
    r = (await client.get("/wellness/routine/today", headers=h)).json()
    evening = next(i for i in r["items"] if i["slot"] == "evening")["activity"]["slug"]
    assert evening == "body-scan-sleep"
    fb = (await client.post(f"/wellness/activities/{evening}/feedback", json={"rating": "uncomfortable"},
                            headers=h)).json()
    assert fb["suppressed"] and fb["alternative"]["slug"] != evening
    r = (await client.get("/wellness/routine/today", headers=h)).json()
    assert evening not in {i["activity"]["slug"] for i in r["items"]}  # swapped out of today
    choices = (await client.get("/wellness/routine/slots/evening/choices", headers=h)).json()["items"]
    assert evening not in {c["slug"] for c in choices}
    lib = (await client.get("/wellness/activities", params={"q": "body scan"}, headers=h)).json()["items"]
    assert lib[0]["slug"] == evening and lib[0]["suppressed"]  # still findable
    theirs = (await client.get("/wellness/routine/today", headers=other)).json()
    assert evening in {i["activity"]["slug"] for i in theirs["items"]}


async def test_made_worse_offers_support_and_crisis_resources(client, make_user, catalog):
    h = await _member(client, make_user)
    s = (await client.post("/wellness/sessions", json={"activity_slug": "loving-kindness-hard-days"}, headers=h)).json()
    r = await client.post("/wellness/activities/loving-kindness-hard-days/feedback",
                          json={"rating": "made_worse", "session_id": s["id"]}, headers=h)
    body = r.json()
    assert r.status_code == 200 and body["suppressed"]
    assert any(x["number"] == "14416" for x in body["support"]["resources"])
    assert {o["kind"] for o in body["support"]["options"]} == {"companion", "professional", "crisis"}
    d = (await client.get("/wellness/activities/loving-kindness-hard-days", headers=h)).json()
    assert d["suppressed"] and d["my_feedback"] == "made_worse"


async def test_helpful_after_discomfort_lifts_suppression(client, make_user, catalog):
    from app.modules.wellness.service import feedback_state
    from app.core.db import SessionLocal
    uid, h = await make_user()
    for rating in ("uncomfortable", "helpful"):
        await client.post("/wellness/activities/five-senses/feedback", json={"rating": rating}, headers=h)
    async with SessionLocal() as s:
        st = await feedback_state(s, uid)
    assert "five-senses" not in st["suppressed"] and st["helpful"]["five-senses"] == 1


async def test_feedback_session_must_be_own(client, make_user, catalog):
    h = await _member(client, make_user)
    other = await _member(client, make_user)
    s = (await client.post("/wellness/sessions", json={"activity_slug": "wind-down"}, headers=other)).json()
    r = await client.post("/wellness/activities/wind-down/feedback",
                          json={"rating": "helpful", "session_id": s["id"]}, headers=h)
    assert r.status_code == 404


async def test_session_mood_before_and_after(client, make_user, catalog):
    h = await _member(client, make_user)
    other = await _member(client, make_user)
    s = (await client.post("/wellness/sessions", json={"activity_slug": "wind-down"}, headers=h)).json()
    assert s["mood_before"] is None and s["mood_after"] is None
    url = f"/wellness/sessions/{s['id']}/mood"

    r = await client.put(url, json={"before": 2}, headers=h)
    assert r.status_code == 200 and r.json()["mood_before"] == 2 and r.json()["mood_after"] is None
    r = (await client.put(url, json={"before": None, "after": 4}, headers=h)).json()
    assert r["mood_before"] == 2 and r["mood_after"] == 4  # null leaves it as it is
    assert r["id"] == s["id"] and r["activity_slug"] == "wind-down"
    done = (await client.post(f"/wellness/sessions/{s['id']}/complete", json={"seconds": 60}, headers=h)).json()
    assert done["mood_before"] == 2 and done["mood_after"] == 4

    for bad in ({"before": 0}, {"after": 6}):
        assert (await client.put(url, json=bad, headers=h)).status_code == 422
    assert (await client.put(url, json={"after": 3}, headers=other)).status_code == 404
    missing = "00000000-0000-0000-0000-000000000000"
    assert (await client.put(f"/wellness/sessions/{missing}/mood", json={"after": 3}, headers=h)).status_code == 404


# ── wind-down and sleep ────────────────────────────────────────────────────
async def test_wind_down_plan(client, make_user, catalog):
    h = await _member(client, make_user)
    p = (await client.get("/wellness/wind-down", headers=h)).json()
    assert p["start"] == "22:15" and len(p["steps"]) == 3 and p["checks"] == [False, False, False]
    p = (await client.put("/wellness/wind-down", json={"start": "21:45", "enabled": False}, headers=h)).json()
    assert p["start"] == "21:45" and p["enabled"] is False
    assert (await client.put("/wellness/wind-down", json={"start": "9pm"}, headers=h)).status_code == 422
    p = (await client.put("/wellness/wind-down/checks", json={"checks": [True, False, True]}, headers=h)).json()
    assert p["checks"] == [True, False, True]
    assert (await client.get("/wellness/wind-down", headers=h)).json()["checks"] == [True, False, True]


async def test_wind_down_steps_are_safety_screened(client, make_user, catalog):
    h = await _member(client, make_user)
    r = (await client.put("/wellness/wind-down", json={"steps": ["Dim the lights", "I want to end my life"]},
                          headers=h)).json()
    assert r["safety"]["tier"] == 1 and any(x["number"] == "14416" for x in r["safety"]["resources"])


async def test_sleep_ratings(client, make_user, catalog):
    from app.core.db import utcnow
    h = await _member(client, make_user)
    night = (utcnow().date() - timedelta(days=1)).isoformat()
    r = await client.put(f"/wellness/sleep/{night}", json={"rating": "okay", "hours": 7.2}, headers=h)
    assert r.status_code == 200
    await client.put(f"/wellness/sleep/{night}", json={"rating": "rested"}, headers=h)
    items = (await client.get("/wellness/sleep", headers=h)).json()["items"]
    assert items == [{"night": night, "rating": "rested", "hours": 7.2}]
    assert (await client.put("/wellness/sleep/2020-01-01", json={"rating": "okay"}, headers=h)).status_code == 422


# ── cover images (media/covers/<slug>.*) ───────────────────────────────────
async def test_cover_is_null_without_an_image_and_set_with_one(client, make_user, catalog, monkeypatch, tmp_path):
    from app.core.config import settings

    monkeypatch.setattr(settings, "media_dir", str(tmp_path))
    h = await _member(client, make_user)
    item = (await client.get("/wellness/activities/morning-stretch", headers=h)).json()
    assert item["cover"] is None and item["art"]  # gradient fallback stays

    (tmp_path / "covers").mkdir()
    (tmp_path / "covers" / "morning-stretch.webp").write_bytes(b"RIFF0000WEBP")
    (tmp_path / "covers" / "chair-yoga.png").write_bytes(b"")  # empty files are ignored
    items = {a["slug"]: a for a in (await client.get("/wellness/activities", headers=h)).json()["items"]}
    assert items["morning-stretch"]["cover"].startswith("/media/covers/morning-stretch.webp?v=")
    assert items["chair-yoga"]["cover"] is None
    assert (await client.get("/wellness/activities/morning-stretch", headers=h)).json()["cover"] \
        == items["morning-stretch"]["cover"]


async def test_cover_url_in_database_wins(client, make_user, catalog):
    from sqlalchemy import update

    from app.core.db import SessionLocal
    from app.modules.wellness.models import Activity

    url = "https://cdn.example.test/covers/five-senses.webp"
    async with SessionLocal() as s:
        await s.execute(update(Activity).where(Activity.slug == "five-senses").values(cover_url=url))
        await s.commit()
    try:
        h = await _member(client, make_user)
        assert (await client.get("/wellness/activities/five-senses", headers=h)).json()["cover"] == url
    finally:
        async with SessionLocal() as s:
            await s.execute(update(Activity).where(Activity.slug == "five-senses").values(cover_url=None))
            await s.commit()


async def test_banners_and_static_files(client, make_user, monkeypatch):
    import uuid as _uuid

    import httpx

    from app.core import media
    from app.main import app as asgi

    h = await _member(client, make_user)
    b = (await client.get("/wellness/banners", headers=h)).json()
    assert set(b) == set(media.BANNERS)
    assert (await client.get("/wellness/banners")).status_code == 401

    # Served at /media (outside /api), readable cross-origin by the web app.
    name = f"zz-test-{_uuid.uuid4().hex[:8]}"
    f = media.root() / "covers" / f"{name}.png"
    f.write_bytes(b"\x89PNG\r\n\x1a\n")
    try:
        assert media.image_url("covers", name).startswith(f"/media/covers/{name}.png?v=")
        async with httpx.AsyncClient(transport=httpx.ASGITransport(app=asgi), base_url="http://test") as raw:
            r = await raw.get(f"/media/covers/{name}.png", headers={"Origin": "http://localhost:8765"})
            assert r.status_code == 200 and r.content.startswith(b"\x89PNG")
            assert r.headers.get("access-control-allow-origin") == "http://localhost:8765"
            assert (await raw.get("/media/../app/main.py")).status_code == 404
    finally:
        f.unlink(missing_ok=True)
    assert media.image_url("covers", "../etc/passwd") is None
    assert media.image_url("covers", "Bad Name") is None


# ── Mettafy Pro: the premium library ────────────────────────────────────────
async def test_premium_sessions_are_marked_and_locked_on_free(client, make_user, catalog):
    h = await _member(client, make_user)
    items = {i["slug"]: i for i in (await client.get("/wellness/activities", headers=h)).json()["items"]}
    assert items["restorative-yoga"]["pro"] and items["restorative-yoga"]["locked"]
    # Breathing, grounding, short sessions and the wind-down body scan stay free.
    for slug in ("breathing-reset", "five-senses", "chair-yoga", "body-scan-sleep", "wind-down"):
        assert not items[slug]["pro"] and not items[slug]["locked"]
    d = (await client.get("/wellness/activities/gentle-evening-flow", headers=h)).json()
    assert d["locked"] and d["description"] and d["steps"] == [] and d["stages"] == []
    assert d["transcript"] is None
    r = await client.post("/wellness/sessions", json={"activity_slug": "restorative-yoga"}, headers=h)
    assert r.status_code == 402 and "stay free" in r.json()["detail"]


async def test_pro_opens_premium_sessions(client, make_user, catalog, db):
    from app.modules.billing.service import activate

    uid, h = await make_user()
    await activate(db, uid, "monthly")
    await db.commit()
    d = (await client.get("/wellness/activities/gentle-evening-flow", headers=h)).json()
    assert d["pro"] and not d["locked"] and d["steps"] and d["stages"]
    r = await client.post("/wellness/sessions", json={"activity_slug": "restorative-yoga"}, headers=h)
    assert r.status_code == 201


async def test_free_routines_skip_premium_sessions(client, make_user, catalog):
    from app.modules.wellness.catalog import PREMIUM

    assert "body-scan-sleep" not in PREMIUM and "wind-down" not in PREMIUM  # used by the free wind-down
    for goals in (["sleep"], ["stress"], ["calm"], ["energy"]):
        h = await _member(client, make_user, profile={"goals": goals})
        r = (await client.get("/wellness/routine/today", headers=h)).json()
        slugs = {i["activity"]["slug"] for i in r["items"]}
        assert slugs and not slugs & PREMIUM, (goals, slugs)
