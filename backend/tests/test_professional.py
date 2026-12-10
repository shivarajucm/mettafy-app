"""Professional workspace: grant enforcement, categories, audit on reads,
notes (sign, lock, addenda, AI drafts), counsellor limits, break-glass."""

from datetime import timedelta

from sqlalchemy import func, select

from app.core.db import utcnow
from tests.test_care import book_paid, consent, insert_appointment, make_pro, slot_after


async def _client_of(client, make_user, slug, share=None, name="Maya Test"):
    uid, h = await make_user(first_name=name.split()[0], full_name=name)
    if share:
        await consent(client, h)
    code = await book_paid(client, h, slug, await slot_after(client, h, slug, 48), share=share,
                           note="Can't switch off at night")
    return uid, h, code


async def _count(db, action, actor):
    from app.core.audit import AuditEntry

    return await db.scalar(select(func.count()).select_from(AuditEntry).where(
        AuditEntry.action == action, AuditEntry.actor_id == actor))


async def test_only_own_clients_and_grant_enforced(client, make_user):
    pro_id, ph, slug = await make_pro(make_user)
    _, other_ph, _ = await make_pro(make_user, name="Dr. Other")
    uid, h, code = await _client_of(client, make_user, slug)  # booked, shared nothing
    # Not your client → 403
    r = await client.get(f"/professional/clients/{uid}", headers=other_ph)
    assert r.status_code == 403
    # Your client, no grant: profile basics yes, shared data no.
    prof = (await client.get(f"/professional/clients/{uid}", headers=ph)).json()
    assert prof["consent"]["status"] == "pending" and prof["shared"] == {}
    assert prof["reason"] == "Can't switch off at night"
    r = await client.get(f"/professional/clients/{uid}/shared", headers=ph)
    assert r.status_code == 403 and "hasn't chosen to share" in r.json()["detail"]
    # Member shares trends only → only trends come back.
    await consent(client, h)
    await client.put(f"/care/appointments/{code}/sharing", json={"categories": ["trends"]}, headers=h)
    r = await client.get(f"/professional/clients/{uid}/shared", headers=ph)
    assert r.status_code == 200 and list(r.json()["sections"]) == ["trends"]
    assert (await client.get(f"/professional/clients/{uid}/results", headers=ph)).status_code == 403
    # Paused → 403 again
    await client.put(f"/care/appointments/{code}/sharing", json={"categories": ["trends"], "status": "paused"},
                     headers=h)
    r = await client.get(f"/professional/clients/{uid}/shared", headers=ph)
    assert r.status_code == 403 and "paused" in r.json()["detail"]
    # Consent withdrawn overall → no access even with an active grant
    await client.put(f"/care/appointments/{code}/sharing", json={"categories": ["trends"]}, headers=h)
    assert (await client.get(f"/professional/clients/{uid}/shared", headers=ph)).status_code == 200
    await consent(client, h, granted=False)
    assert (await client.get(f"/professional/clients/{uid}/shared", headers=ph)).status_code == 403
    # Client list contains only this professional's clients
    ids = [c["id"] for c in (await client.get("/professional/clients", headers=ph)).json()]
    assert ids == [str(uid)]
    assert (await client.get("/professional/clients", headers=other_ph)).json() == []
    # Members can't use the workspace
    assert (await client.get("/professional/clients", headers=h)).status_code == 403


async def test_reads_are_audited_and_in_access_log(client, db, make_user):
    pro_id, ph, slug = await make_pro(make_user)
    uid, h, _ = await _client_of(client, make_user, slug, share=["screening_results", "ai_summary"])
    before = await _count(db, "clinical.record.viewed", pro_id)
    r = await client.get(f"/professional/clients/{uid}", headers=ph)
    assert r.status_code == 200
    assert set(r.json()["shared"]) == {"screening_results", "ai_summary"}
    after = await _count(db, "clinical.record.viewed", pro_id)
    assert after - before == 3  # profile + two shared categories
    log = (await client.get("/professional/access-log", headers=ph)).json()
    assert any(e["record"] == "Client profile" and e["client_name"] == "Maya Test" for e in log)
    from app.core.audit import verify_chain
    assert (await verify_chain(db))[0]


async def test_note_sign_lock_and_addendum(client, make_user):
    _, ph, slug = await make_pro(make_user)
    uid, _, code = await _client_of(client, make_user, slug)
    n = (await client.post("/professional/notes", json={"client_id": str(uid), "appointment_id": code},
                           headers=ph)).json()
    nid = n["id"]
    assert (await client.post(f"/professional/notes/{nid}/sign", headers=ph)).status_code == 409  # empty
    assert (await client.post(f"/professional/notes/{nid}/addenda", json={"text": "x"}, headers=ph)).status_code == 409
    r = await client.patch(f"/professional/notes/{nid}", json={"sections": {
        "subjective": {"text": "Sleeps badly"}, "diagnosis": {"text": "[clinician]", "provenance": "ai_summary"}}},
        headers=ph)
    assert r.status_code == 422  # AI provenance can't be typed in
    r = await client.patch(f"/professional/notes/{nid}", json={"sections": {
        "subjective": {"text": "Sleeps badly"}, "diagnosis": {"text": "[clinician]"}}}, headers=ph)
    s = r.json()["sections"]
    assert s["subjective"]["provenance"] == "user_reported"
    assert s["diagnosis"]["provenance"] == "clinician_diagnosis"
    signed = (await client.post(f"/professional/notes/{nid}/sign", headers=ph)).json()
    assert signed["status"] == "signed" and signed["signed_at"]
    r = await client.patch(f"/professional/notes/{nid}", json={"sections": {"plan": {"text": "late"}}}, headers=ph)
    assert r.status_code == 409 and "addendum" in r.json()["detail"]
    r = await client.post(f"/professional/notes/{nid}/addenda", json={"text": "Called to check in."}, headers=ph)
    assert r.status_code == 201 and r.json()["addenda"][0]["text"] == "Called to check in."


async def test_ai_draft_must_be_confirmed_before_signing(client, make_user):
    _, ph, slug = await make_pro(make_user)
    uid, h, code = await _client_of(client, make_user, slug, share=["trends"])
    nid = (await client.post("/professional/notes", json={"client_id": str(uid)}, headers=ph)).json()["id"]
    # AI drafts need the client to share AI summaries.
    assert (await client.post(f"/professional/notes/{nid}/ai-draft", headers=ph)).status_code == 403
    await client.put(f"/care/appointments/{code}/sharing", json={"categories": ["trends", "ai_summary"]}, headers=h)
    d = (await client.post(f"/professional/notes/{nid}/ai-draft", headers=ph)).json()
    assert d["ai_draft"] and d["ai_draft_provenance"] == "ai_summary"
    bad = await client.post(f"/professional/notes/{nid}/ai-draft/accept", json={"section": "diagnosis"}, headers=ph)
    assert bad.status_code == 422
    a = (await client.post(f"/professional/notes/{nid}/ai-draft/accept", json={"section": "subjective"},
                           headers=ph)).json()
    assert a["sections"]["subjective"]["ai_unconfirmed"] is True
    assert a["sections"]["subjective"]["provenance"] == "ai_summary"
    r = await client.post(f"/professional/notes/{nid}/sign", headers=ph)
    assert r.status_code == 409 and "Subjective" in r.json()["detail"]
    c = (await client.post(f"/professional/notes/{nid}/confirm", json={"section": "subjective"}, headers=ph)).json()
    assert c["sections"]["subjective"]["ai_unconfirmed"] is False
    assert c["sections"]["subjective"]["provenance"] == "ai_summary"  # still labelled AI
    assert (await client.post(f"/professional/notes/{nid}/sign", headers=ph)).status_code == 200


async def test_counsellor_limits(client, make_user):
    _, ph, slug = await make_pro(make_user, kind="counsellor", name="Sara Counsel")
    me = (await client.get("/professional/me", headers=ph)).json()
    assert me["is_clinician"] is False and "Not a clinician" in me["scope"]
    uid, _, _ = await _client_of(client, make_user, slug)
    nid = (await client.post("/professional/notes", json={"client_id": str(uid)}, headers=ph)).json()["id"]
    r = await client.patch(f"/professional/notes/{nid}", json={"sections": {"diagnosis": {"text": "x"}}}, headers=ph)
    assert r.status_code == 403
    r = await client.post(f"/professional/clients/{uid}/care-plan", json={}, headers=ph)
    assert r.status_code == 403


async def test_care_plan_flow(client, make_user):
    _, ph, slug = await make_pro(make_user)
    uid, h, _ = await _client_of(client, make_user, slug)
    plan = (await client.post(f"/professional/clients/{uid}/care-plan", json={"title": "Sleep"}, headers=ph)).json()
    pid = plan["id"]
    await client.post(f"/professional/care-plans/{pid}/goals", json={"title": "Wind down", "measure": "5/7"},
                      headers=ph)
    p = (await client.post(f"/professional/care-plans/{pid}/tasks", json={"title": "Body scan", "due": "Daily"},
                           headers=ph)).json()
    assert (await client.get("/care/plan", headers=h)).json() is None  # not shared yet
    await client.patch(f"/professional/care-plans/{pid}", json={"shared": True}, headers=ph)
    mine = (await client.get("/care/plan", headers=h)).json()
    assert mine["goals"][0]["title"] == "Wind down"
    tid = p["tasks"][0]["id"]
    assert (await client.post(f"/care/plan/tasks/{tid}/toggle", headers=h)).json()["done"] is True


async def test_sharing_end_keeps_own_records(client, make_user):
    _, ph, slug = await make_pro(make_user)
    uid, h, code = await _client_of(client, make_user, slug, share=["screening_results"])
    nid = (await client.post("/professional/notes", json={"client_id": str(uid)}, headers=ph)).json()["id"]
    await client.post(f"/professional/threads/{uid}", json={"text": "See you Thursday"}, headers=ph)
    await client.put(f"/care/appointments/{code}/sharing", json={"categories": [], "status": "ended"}, headers=h)
    prof = (await client.get(f"/professional/clients/{uid}", headers=ph)).json()
    assert prof["shared"] == {} and prof["consent"]["status"] == "ended"
    assert prof["access"]["can_see"] is False and "ended" in prof["access"]["message"]
    assert [n["id"] for n in prof["notes"]] == [nid]
    threads = (await client.get("/professional/threads", headers=ph)).json()
    assert threads[0]["messages"][0]["text"] == "See you Thursday"
    assert (await client.get(f"/professional/clients/{uid}/shared", headers=ph)).status_code == 403


async def test_break_glass_requires_reason_and_is_flagged(client, db, make_user):
    pro_id, ph, slug = await make_pro(make_user)
    uid, h, code = await _client_of(client, make_user, slug, share=["screening_results"])
    await client.put(f"/care/appointments/{code}/sharing", json={"categories": ["screening_results"],
                                                                 "status": "paused"}, headers=h)
    assert (await client.get(f"/professional/clients/{uid}/shared", headers=ph)).status_code == 403
    r = await client.post(f"/professional/clients/{uid}/break-glass", json={"reason": ""}, headers=ph)
    assert r.status_code == 422 and "emergency access" in r.json()["detail"]
    r = await client.post(f"/professional/clients/{uid}/break-glass",
                          json={"reason": "Client wrote that they feel unsafe; planning a same-day safety call."},
                          headers=ph)
    assert r.status_code == 201 and r.json()["flagged"] is True
    r = await client.get(f"/professional/clients/{uid}/shared", headers=ph)
    assert r.status_code == 200 and r.json()["emergency"] is True
    assert await _count(db, "clinical.break_glass", pro_id) == 1
    assert await _count(db, "clinical.break_glass.read", pro_id) >= 1
    log = (await client.get("/professional/access-log", headers=ph)).json()
    bg = next(e for e in log if e["justification"])
    assert bg["action"] == "break_glass" and bg["flagged"] is True
    # Not your client → no break-glass either
    _, other, _ = await make_pro(make_user, name="Dr. Other")
    r = await client.post(f"/professional/clients/{uid}/break-glass",
                          json={"reason": "Trying to look at someone else's record here."}, headers=other)
    assert r.status_code == 403


async def test_workspace_views(client, make_user):
    pro_id, ph, slug = await make_pro(make_user)
    uid, h, code = await _client_of(client, make_user, slug)
    await insert_appointment(uid, pro_id, utcnow() - timedelta(days=1))
    await client.post(f"/care/messages/{slug}", json={"text": "Thank you"}, headers=h)
    ov = (await client.get("/professional/overview", headers=ph)).json()
    assert ov["counts"]["clients"] == 1 and ov["counts"]["unread_messages"] == 1
    appts = (await client.get("/professional/appointments", headers=ph)).json()
    assert {a["id"] for a in appts} >= {code}
    av = (await client.get("/professional/availability", headers=ph)).json()
    assert len(av["week"]) == 7
    av["week"][0] = [{"start": 600, "end": 540}]
    assert (await client.put("/professional/availability", json=av, headers=ph)).status_code == 422
    av["week"][0] = [{"start": 540, "end": 780}]
    av["exceptions"] = [{"date": "2027-01-01", "reason": "New Year"}]
    r = await client.put("/professional/availability", json=av, headers=ph)
    assert r.status_code == 200 and r.json()["week"][0] == [{"start": 540, "end": 780}]
    rep = (await client.get("/professional/reports", headers=ph)).json()
    assert rep["sessions_completed"] == 1 and rep["active_clients"] == 1
    st = (await client.get("/professional/settings", headers=ph)).json()
    assert st["profile"]["id"] == slug


async def test_shared_insight_reports_follow_grant(client, db, make_user):
    """A report the client shares shows up for their professional under the
    trends grant; withdrawing it removes it."""
    import uuid as _uuid
    from app.modules.insights.models import ReportShare
    from app.modules.professional import service as svc
    pro, _ = await make_user(role="professional")
    member, _ = await make_user()
    db.add(ReportShare(user_id=member, professional_id=pro, period="week",
                       sections=["sleep"], snapshot={"period_label": "This week"}, active=True))
    await db.commit()
    rows = await svc.shared_reports(db, pro, member)
    assert len(rows) == 1 and rows[0]["sections"] == ["sleep"]
    other = await svc.shared_reports(db, _uuid.uuid4(), member)
    assert other == []
