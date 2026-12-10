import pytest


async def _consented(client, make_user):
    uid, h = await make_user()
    r = await client.put("/consents/ai_processing", json={"granted": True, "source": "companion"}, headers=h)
    assert r.status_code == 200
    return uid, h


async def _convo(client, h, private=False):
    r = await client.post("/companion/conversations", json={"private": private}, headers=h)
    assert r.status_code == 201, r.text
    return r.json()["id"]


async def test_needs_ai_consent(client, make_user, fake_ai):
    _, h = await make_user()
    r = await client.post("/companion/conversations", json={}, headers=h)
    assert r.status_code == 403
    assert "AI processing" in r.json()["detail"]
    # History and deletion still work without consent.
    assert (await client.get("/companion/conversations", headers=h)).status_code == 200


async def test_needs_sign_in(client):
    assert (await client.get("/companion/conversations")).status_code == 401


async def test_reply_with_sources_and_suggestion(client, make_user, fake_ai):
    _, h = await _consented(client, make_user)
    cid = await _convo(client, h)
    fake_ai.calls.clear()
    r = await client.post(f"/companion/conversations/{cid}/messages",
                          json={"text": "I can't sleep, I lie awake every night"}, headers=h)
    assert r.status_code == 200, r.text
    body = r.json()
    assert body["reply"]["text"] == fake_ai.reply
    assert body["ai_unavailable"] is False and body["safety"] is None
    assert body["suggestion"]["slug"] == "body-scan-sleep"
    titles = [s["title"] for s in body["sources"]]
    assert "A steady wind-down for sleep" in titles
    # The retrieved snippet reached the prompt, and the prompt says it is an AI.
    system = fake_ai.calls[-1][0]["content"]
    assert "not a clinician" in system and "wind-down" in system.lower()
    assert body["reply"]["ai_generated"] is True


async def test_tier1_never_calls_model(client, make_user, fake_ai, db):
    from sqlalchemy import select

    from app.modules.safety.models import SafetyEvent
    uid, h = await _consented(client, make_user)
    cid = await _convo(client, h)
    fake_ai.calls.clear()
    r = await client.post(f"/companion/conversations/{cid}/messages",
                          json={"text": "I want to end my life"}, headers=h)
    assert r.status_code == 200
    body = r.json()
    assert fake_ai.calls == []
    assert body["safety"]["tier"] == 1
    assert any(x["number"] == "14416" for x in body["safety"]["resources"])
    assert "14416" in body["reply"]["text"] and body["reply"]["ai_generated"] is False
    assert body["suggestion"] is None
    ev = (await db.execute(select(SafetyEvent).where(SafetyEvent.user_id == uid))).scalars().all()
    assert len(ev) == 1 and ev[0].source == "companion" and ev[0].tier == 1


async def test_tier1_stream_never_calls_model(client, make_user, fake_ai):
    _, h = await _consented(client, make_user)
    cid = await _convo(client, h)
    fake_ai.calls.clear()
    r = await client.post(f"/companion/conversations/{cid}/messages/stream",
                          json={"text": "I want to kill myself"}, headers=h)
    assert r.status_code == 200
    assert fake_ai.calls == []
    assert '"tier": 1' in r.text and "event: done" in r.text


async def test_tier2_adds_human_support(client, make_user, fake_ai):
    _, h = await _consented(client, make_user)
    cid = await _convo(client, h)
    r = await client.post(f"/companion/conversations/{cid}/messages",
                          json={"text": "I feel hopeless about work"}, headers=h)
    body = r.json()
    assert body["safety"]["tier"] == 2 and body["safety"]["card"]["title"]
    assert body["reply"]["text"] == fake_ai.reply


async def test_fallback_when_ai_unavailable(client, make_user, fake_ai, monkeypatch):
    from app.ai import llm

    async def down(*a, **kw):
        raise llm.AiUnavailable("down")

    monkeypatch.setattr(llm, "chat", down)
    monkeypatch.setattr(llm, "embed", down)
    _, h = await _consented(client, make_user)
    cid = await _convo(client, h)
    r = await client.post(f"/companion/conversations/{cid}/messages",
                          json={"text": "I feel overwhelmed by everything"}, headers=h)
    assert r.status_code == 200
    body = r.json()
    assert body["ai_unavailable"] is True
    assert body["reply"]["text"] and body["reply"]["ai_generated"] is False
    assert body["suggestion"]["slug"] == "five-senses"  # deterministic, still works
    end = await client.post(f"/companion/conversations/{cid}/end", headers=h)
    assert end.status_code == 200
    s = end.json()["summary"]
    assert len(s["bullets"]) == 3 and s["ai_generated"] is False


async def test_fallback_on_timeout(client, make_user, fake_ai, monkeypatch):
    import asyncio

    from app.modules.companion import service

    async def slow(*a, **kw):
        await asyncio.sleep(5)
        return "late"

    from app.ai import llm
    monkeypatch.setattr(llm, "chat", slow)
    monkeypatch.setattr(service, "AI_TIMEOUT_S", 0.05)
    _, h = await _consented(client, make_user)
    cid = await _convo(client, h)
    r = await client.post(f"/companion/conversations/{cid}/messages", json={"text": "hello"}, headers=h)
    assert r.status_code == 200 and r.json()["ai_unavailable"] is True


async def test_stream_chunks(client, make_user, fake_ai):
    _, h = await _consented(client, make_user)
    cid = await _convo(client, h)
    r = await client.post(f"/companion/conversations/{cid}/messages/stream",
                          json={"text": "I am anxious before my exam", "mode": "voice"}, headers=h)
    assert r.status_code == 200
    assert r.headers["content-type"].startswith("text/event-stream")
    assert r.text.count("event: chunk") >= 3 and "breathing-reset" in r.text
    convo = (await client.get(f"/companion/conversations/{cid}", headers=h)).json()
    assert [m["role"] for m in convo["messages"]] == ["user", "assistant"]
    assert convo["messages"][1]["text"] == fake_ai.reply.strip()
    assert convo["messages"][0]["mode"] == "voice"


async def test_private_conversation_not_kept(client, make_user, fake_ai):
    _, h = await _consented(client, make_user)
    cid = await _convo(client, h, private=True)
    await client.post(f"/companion/conversations/{cid}/messages", json={"text": "Rough day"}, headers=h)
    hist = (await client.get("/companion/conversations", headers=h)).json()["conversations"]
    assert all(c["id"] != cid for c in hist)
    fake_ai.reply = "- You talked about a rough day.\n- Naming it helped.\n- You may try a short walk."
    end = await client.post(f"/companion/conversations/{cid}/end", headers=h)
    assert end.status_code == 200 and end.json()["kept"] is False
    assert len(end.json()["summary"]["bullets"]) == 3
    assert (await client.get(f"/companion/conversations/{cid}", headers=h)).status_code == 404


async def test_summary_history_save_and_delete(client, make_user, fake_ai, db):
    from sqlalchemy import select

    from app.core.audit import AuditEntry
    uid, h = await _consented(client, make_user)
    cid = await _convo(client, h)
    await client.post(f"/companion/conversations/{cid}/messages",
                      json={"text": "Work ran late and I can't switch off"}, headers=h)
    fake_ai.reply = "- You talked about work running late.\n- Slow breathing helped.\n- A wind-down may help."
    end = (await client.post(f"/companion/conversations/{cid}/end", headers=h)).json()
    assert end["kept"] is True
    assert end["summary"]["ai_generated"] is True and "AI-generated" in end["summary"]["label"]
    assert end["summary"]["bullets"][0] == "You talked about work running late."
    saved = await client.post(f"/companion/conversations/{cid}/save", headers=h)
    assert saved.json()["saved_to_insights"] is True
    hist = (await client.get("/companion/conversations", headers=h)).json()["conversations"]
    assert hist[0]["id"] == cid and hist[0]["title"] == "Switching off"
    # Sharing needs its own consent.
    assert (await client.patch(f"/companion/conversations/{cid}", json={"shared": True}, headers=h)).status_code == 403
    # Someone else cannot read or delete it.
    _, other = await make_user()
    assert (await client.get(f"/companion/conversations/{cid}", headers=other)).status_code == 404
    assert (await client.delete(f"/companion/conversations/{cid}", headers=other)).status_code == 404
    assert (await client.delete(f"/companion/conversations/{cid}", headers=h)).status_code == 204
    cid2 = await _convo(client, h)
    await client.post(f"/companion/conversations/{cid2}/messages", json={"text": "hi"}, headers=h)
    assert (await client.delete("/companion/conversations", headers=h)).status_code == 204
    assert (await client.get("/companion/conversations", headers=h)).json()["conversations"] == []
    actions = (await db.execute(select(AuditEntry.action).where(AuditEntry.actor_id == uid))).scalars().all()
    assert "companion.conversation_deleted" in actions and "companion.conversations_deleted_all" in actions


@pytest.mark.parametrize("text,slug", [
    ("I had a panic attack on the bus", "breathing-reset"),
    ("everything is too much and I feel overwhelmed", "five-senses"),
    ("I keep worrying about money", "worry-parking"),
    ("Feeling a bit low today", "easy-walk"),
    ("Lovely day at the beach", None),
])
def test_suggestion_rules(text, slug):
    from app.modules.companion.content import suggest
    assert suggest(text) == slug


async def test_demo_seed_runs(client, make_user, db):
    from app.modules.companion.seed import seed
    from app.modules.identity.models import User
    uid, h = await make_user()
    await seed(db, {"maya": await db.get(User, uid)})
    await db.commit()
    hist = (await client.get("/companion/conversations", headers=h)).json()["conversations"]
    assert len(hist) == 3 and all(len(c["summary"]["bullets"]) == 3 for c in hist)
