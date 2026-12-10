"""Admin workspace: role gate, no bodies in responses, k-anonymity, audit
for every action, verification hides/shows a professional in discovery,
content publish flow, safety review, feature flags."""

import uuid
from datetime import date, timedelta

import pytest
from sqlalchemy import func, select

from app.core.audit import AuditEntry
from app.core.db import SessionLocal, utcnow

from .test_care import make_pro

# Keys that would hold someone's own words. None may appear anywhere in an
# admin response.
BODY_KEYS = {"note", "notes", "body", "text", "comment", "message", "messages", "transcript", "content",
             "answers", "raw_responses", "summary", "finding", "reason_text", "bio", "payload"}


def keys_in(obj, path="") -> set[str]:
    out = set()
    if isinstance(obj, dict):
        for k2, v in obj.items():
            out.add(k2)
            out |= keys_in(v)
    elif isinstance(obj, list):
        for v in obj:
            out |= keys_in(v)
    return out


def assert_no_bodies(payload) -> None:
    leaked = keys_in(payload) & BODY_KEYS
    assert not leaked, f"body fields in admin response: {leaked}"


@pytest.fixture(autouse=True)
def no_ollama(monkeypatch):
    from app.ai import llm

    async def status():
        return {"reachable": False, "chat_model": False, "embed_model": False}

    monkeypatch.setattr(llm, "status", status)


async def admin(make_user):
    return await make_user(role="admin", first_name="Sana", full_name="Sana Iqbal")


async def audit_count(action: str, target_id=None) -> int:
    async with SessionLocal() as s:
        where = [AuditEntry.action == action]
        if target_id is not None:
            where.append(AuditEntry.target_id == str(target_id))
        return await s.scalar(select(func.count()).select_from(AuditEntry).where(*where))


async def make_activity(slug: str, status: str = "draft"):
    from app.modules.wellness.models import Activity, ReviewStatus

    async with SessionLocal() as s:
        s.add(Activity(slug=slug, title=f"Test {slug}", category="breathing", formats=["audio"], minutes=3,
                       review_status=ReviewStatus(status), transcript="Breathe in slowly…"))
        await s.commit()


# ── role gate ────────────────────────────────────────────────────────────────

ADMIN_GETS = ["/admin/overview", "/admin/users", "/admin/professionals", "/admin/content", "/admin/safety",
              "/admin/audit", "/admin/audit/verify", "/admin/analytics", "/admin/privacy", "/admin/settings/flags",
              "/admin/reasons"]


async def test_role_gate(client, make_user):
    _, consumer = await make_user()
    _, pro = await make_user(role="professional")
    for path in ADMIN_GETS:
        assert (await client.get(path)).status_code == 401, path
        assert (await client.get(path, headers=consumer)).status_code == 403, path
        assert (await client.get(path, headers=pro)).status_code == 403, path
    uid, _ = await make_user()
    for path, body in [(f"/admin/users/{uid}/suspend", {"reason": "policy_violation"}),
                       ("/admin/settings/flags/companion", None),
                       ("/admin/privacy/purge", {"dry_run": True})]:
        r = await (client.put(path, json={"enabled": False}, headers=consumer) if body is None
                   else client.post(path, json=body, headers=consumer))
        assert r.status_code == 403, path


async def test_admin_can_read_every_page_without_bodies(client, make_user, db):
    _, h = await admin(make_user)
    # a member with a check-in note, so there's a body that must not leak
    from app.modules.checkins.models import CheckIn

    mid, _ = await make_user(first_name="Noted")
    db.add(CheckIn(user_id=mid, day=date.today(), mood=3, note="private words that must never leak"))
    await db.commit()
    for path in ADMIN_GETS + [f"/admin/users/{mid}"]:
        r = await client.get(path, headers=h)
        assert r.status_code == 200, (path, r.text)
        assert_no_bodies(r.json())
        assert "private words" not in r.text, path


# ── users ────────────────────────────────────────────────────────────────────


async def test_user_search_detail_and_counts(client, make_user, db):
    _, h = await admin(make_user)
    from app.modules.checkins.models import CheckIn

    uid, _ = await make_user(first_name="Zebedee", full_name="Zebedee Quill")
    db.add(CheckIn(user_id=uid, day=date.today(), mood=4, note="secret"))
    await db.commit()

    r = await client.get("/admin/users", params={"q": "zebedee", "role": "consumer"}, headers=h)
    assert r.status_code == 200
    page = r.json()
    assert page["total"] == 1 and page["items"][0]["id"] == str(uid)
    assert "@" in page["items"][0]["email_masked"] and "•" in page["items"][0]["email_masked"]

    d = (await client.get(f"/admin/users/{uid}", headers=h)).json()
    counts = {c["key"]: c["count"] for c in d["records"]}
    assert counts["check_ins"] == 1
    assert {c["purpose"] for c in d["consents"]} >= {"account", "ai_processing"}
    assert await audit_count("admin.user.viewed", uid) == 1

    assert (await client.get("/admin/users", params={"status": "nope"}, headers=h)).status_code == 422


async def test_suspend_and_reactivate(client, make_user):
    aid, h = await admin(make_user)
    uid, member = await make_user()

    bad = await client.post(f"/admin/users/{uid}/suspend", json={"reason": "they were rude to me"}, headers=h)
    assert bad.status_code == 422  # categories only, no free text

    r = await client.post(f"/admin/users/{uid}/suspend", json={"reason": "policy_violation"}, headers=h)
    assert r.status_code == 200 and r.json()["status"] == "suspended"
    assert (await client.get("/me", headers=member)).status_code == 401
    assert await audit_count("admin.user.suspended", uid) == 1

    again = await client.post(f"/admin/users/{uid}/suspend", json={"reason": "policy_violation"}, headers=h)
    assert again.status_code == 409

    r = await client.post(f"/admin/users/{uid}/reactivate", json={"reason": "review_complete"}, headers=h)
    assert r.status_code == 200 and r.json()["status"] == "active"
    assert r.json()["status_history"][0]["action"] == "reactivated"
    assert (await client.get("/me", headers=member)).status_code == 200
    assert await audit_count("admin.user.reactivated", uid) == 1

    # admins can't be suspended from here, including yourself
    self_r = await client.post(f"/admin/users/{aid}/suspend", json={"reason": "other"}, headers=h)
    assert self_r.status_code == 409


# ── professional verification ────────────────────────────────────────────────


async def test_verification_controls_discovery(client, make_user):
    _, h = await admin(make_user)
    _, member = await make_user()
    pid, _, slug = await make_pro(make_user, name="Dr. Pending Person", verified=False)

    async def listed() -> bool:
        rows = (await client.get("/care/professionals", headers=member)).json()
        return any(p.get("slug") == slug or p.get("id") == slug for p in rows)

    assert not await listed()
    queue = (await client.get("/admin/professionals", params={"status": "pending"}, headers=h)).json()
    assert str(pid) in [p["id"] for p in queue["items"]]
    assert_no_bodies(queue)

    future = (date.today() + timedelta(days=3)).isoformat()
    assert (await client.post(f"/admin/professionals/{pid}/approve", json={"verified_on": future},
                              headers=h)).status_code == 422

    r = await client.post(f"/admin/professionals/{pid}/approve", json={}, headers=h)
    assert r.status_code == 200, r.text
    assert r.json()["status"] == "verified" and r.json()["verified_on"] == date.today().isoformat()
    assert await listed()
    assert await audit_count("admin.professional.verified", pid) == 1

    assert (await client.post(f"/admin/professionals/{pid}/reject", json={"reason": "free text"},
                              headers=h)).status_code == 422
    r = await client.post(f"/admin/professionals/{pid}/reject", json={"reason": "registration_expired"}, headers=h)
    assert r.status_code == 200 and r.json()["status"] == "rejected"
    assert r.json()["reason"] == "registration_expired" and r.json()["verified_on"] is None
    assert not await listed()
    assert await audit_count("admin.professional.rejected", pid) == 1


# ── content review ───────────────────────────────────────────────────────────


async def test_content_publish_flow(client, make_user):
    _, h = await admin(make_user)
    _, member = await make_user()
    slug = f"t-{uuid.uuid4().hex[:8]}"
    await make_activity(slug)

    async def member_sees() -> int:
        return (await client.get(f"/wellness/activities/{slug}", headers=member)).status_code

    assert await member_sees() == 404
    # can't skip review
    assert (await client.post(f"/admin/content/{slug}/publish", headers=h)).status_code == 409

    for action, status in [("submit", "in_review"), ("approve", "approved"), ("publish", "published")]:
        r = await client.post(f"/admin/content/{slug}/{action}", headers=h)
        assert r.status_code == 200, (action, r.text)
        assert r.json()["status"] == status
        assert await audit_count(f"admin.content.{action}", slug) == 1
    d = r.json()
    assert d["reviewed_by"] == "Sana Iqbal" and d["reviewed_at"] == date.today().isoformat()
    assert d["review_date"] is not None
    assert "transcript" not in d
    assert await member_sees() == 200

    assert (await client.post(f"/admin/content/{slug}/retire", headers=h)).status_code == 422  # reason needed
    r = await client.post(f"/admin/content/{slug}/retire", json={"reason": "evidence_outdated"}, headers=h)
    assert r.status_code == 200 and r.json()["status"] == "retired"
    assert await member_sees() == 404

    r = await client.post(f"/admin/content/{slug}/reopen", headers=h)
    assert r.json()["status"] == "draft" and r.json()["version"] == 2 and r.json()["reviewed_by"] is None

    listing = (await client.get("/admin/content", params={"status": "draft"}, headers=h)).json()
    assert slug in [i["id"] for i in listing["items"]]


# ── safety ───────────────────────────────────────────────────────────────────


async def test_safety_review(client, make_user, db):
    from app.modules.safety.service import record_safety_event

    _, h = await admin(make_user)
    uid, _ = await make_user()
    ev = await record_safety_event(db, user_id=uid, source="companion", tier=1, trigger="keyword_screen")
    await db.commit()

    rows = (await client.get("/admin/safety", params={"status": "needs_review"}, headers=h)).json()
    item = next(i for i in rows["items"] if i["id"] == str(ev.id))
    assert item["tier"] == 1 and item["source"] == "companion" and item["status"] == "needs_review"
    assert_no_bodies(rows)

    bad = await client.post(f"/admin/safety/{ev.id}/review", json={"status": "reviewed"}, headers=h)
    assert bad.status_code == 422  # outcome category required
    r = await client.post(f"/admin/safety/{ev.id}/review",
                          json={"status": "handed_off", "outcome": "handed_to_crisis_line"}, headers=h)
    assert r.status_code == 200 and r.json()["status"] == "handed_off"
    assert await audit_count("admin.safety.reviewed", ev.id) == 1

    closed = (await client.get("/admin/safety", params={"status": "closed"}, headers=h)).json()
    hit = next(i for i in closed["items"] if i["id"] == str(ev.id))
    assert hit["outcome"] == "handed_to_crisis_line" and hit["reviewer"] == "Sana Iqbal"


# ── analytics k-anonymity ────────────────────────────────────────────────────


async def test_k_anonymity(client, make_user, db):
    from app.modules.admin.service import k
    from app.modules.assessment.models import AssessmentResult

    assert k(19) == {"value": None, "suppressed": True, "display": "fewer than 20"}
    assert k(0)["suppressed"] and k(20)["value"] == 20

    _, h = await admin(make_user)
    ins = f"test-{uuid.uuid4().hex[:6]}"
    small = []
    for _ in range(3):
        uid, _ = await make_user()
        small.append(uid)
    for uid in small:
        db.add(AssessmentResult(user_id=uid, instrument_id=ins, instrument_version="1", scoring_version="1",
                                interpretation_version="1", answered=2, question_count=2, score=1,
                                band="minimal", outcome="typical"))
    big = []
    for _ in range(21):
        uid, _ = await make_user()
        big.append(uid)
    for uid in big:
        db.add(AssessmentResult(user_id=uid, instrument_id=ins, instrument_version="1", scoring_version="1",
                                interpretation_version="1", answered=2, question_count=2, score=9,
                                band="moderate", outcome="elevated"))
    await db.commit()

    r = await client.get("/admin/analytics", params={"weeks": 4}, headers=h)
    assert r.status_code == 200
    out = r.json()
    rows = {s["band"]: s for s in out["screenings"] if s["instrument"] == ins}
    assert rows["minimal"]["people"] == {"value": None, "suppressed": True, "display": "fewer than 20"}
    assert rows["minimal"]["results"] is None
    assert rows["moderate"]["people"]["value"] == 21 and rows["moderate"]["results"] == 21
    # this week's sign-ups include the 24+ members made above
    assert out["series"][-1]["signups"]["value"] >= 24
    for wk in out["series"]:
        for key in ("check_in_participants", "practice_participants", "signups"):
            cell = wk[key]
            assert cell["suppressed"] == (cell["value"] is None)
            if cell["value"] is not None:
                assert cell["value"] >= 20
    assert await audit_count("admin.analytics.viewed") >= 1


# ── audit viewer ─────────────────────────────────────────────────────────────


async def test_audit_viewer_and_chain(client, make_user):
    aid, h = await admin(make_user)
    await client.get("/admin/overview", headers=h)
    r = await client.get("/admin/audit", params={"actor": str(aid), "action": "admin."}, headers=h)
    assert r.status_code == 200
    items = r.json()["items"]
    assert items and all(i["actor_id"] == str(aid) and i["action"].startswith("admin.") for i in items)
    assert all(len(i["hash"]) == 64 for i in items)

    today = date.today().isoformat()
    assert (await client.get("/admin/audit", params={"since": today, "until": today}, headers=h)).json()["total"] > 0
    tomorrow = (date.today() + timedelta(days=1)).isoformat()
    assert (await client.get("/admin/audit", params={"since": tomorrow}, headers=h)).json()["total"] == 0

    v = (await client.get("/admin/audit/verify", headers=h)).json()
    assert v["intact"] is True and v["checked"] > 0
    assert await audit_count("admin.audit.verified") >= 1


# ── flags, overview, privacy ─────────────────────────────────────────────────


async def test_flags(client, make_user):
    _, h = await admin(make_user)
    _, member = await make_user()
    assert (await client.get("/admin/flags/public")).status_code == 401
    assert (await client.get("/admin/flags/public", headers=member)).json() == {
        "companion": True, "capture": True, "booking": True, "video_calls": True}
    r = await client.put("/admin/settings/flags/capture", json={"enabled": False}, headers=h)
    assert r.status_code == 200
    assert {f["key"]: f["enabled"] for f in r.json()}["capture"] is False
    assert (await client.get("/admin/flags/public", headers=member)).json()["capture"] is False
    assert await audit_count("admin.flag.changed", "capture") == 1
    assert (await client.put("/admin/settings/flags/nope", json={"enabled": True}, headers=h)).status_code == 404
    await client.put("/admin/settings/flags/capture", json={"enabled": True}, headers=h)


async def test_overview_counts_and_health(client, make_user):
    _, h = await admin(make_user)
    await make_pro(make_user, name="Dr. Queue Person", verified=False)
    r = await client.get("/admin/overview", headers=h)
    assert r.status_code == 200
    o = r.json()
    assert o["counts"]["members"] >= 1 and o["counts"]["professionals_pending"] >= 1
    health = {s["key"]: s["state"] for s in o["health"]}
    assert health["database"] == "ok" and health["ai"] == "down"
    assert any(q["kind"] == "professional" for q in o["queue"])
    assert all(w["value"] is None or w["value"] >= 20 for w in o["active_weeks"])


async def test_privacy_ops(client, make_user):
    _, h = await admin(make_user)
    uid, member = await make_user()
    assert (await client.post("/me/delete", json={"reason": "other"}, headers=member)).status_code == 204
    r = await client.get("/admin/privacy", headers=h)
    assert r.status_code == 200
    out = r.json()
    assert str(uid) in [d["id"] for d in out["deletions"]]
    assert_no_bodies(out)
    if out["purge_available"]:
        dry = await client.post("/admin/privacy/purge", json={"dry_run": True}, headers=h)
        assert dry.status_code == 200 and dry.json()["dry_run"] is True
        assert await audit_count("admin.privacy.purge") >= 1
    else:
        assert (await client.post("/admin/privacy/purge", json={}, headers=h)).status_code == 501
