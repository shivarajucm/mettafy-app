"""'Ask Mettafy' on the public site: safety first, answers only from the
knowledge file, model output guarded, rate-limited, no sign-in."""

import json

import pytest

from app.modules.site import service as svc


@pytest.fixture(autouse=True)
def _fresh():
    svc._cache.clear()
    svc.limiter.hits.clear()
    yield


def test_knowledge_file_is_well_formed():
    data = json.loads(svc.KNOWLEDGE.read_text(encoding="utf-8"))
    ids = [e["id"] for e in data["entries"]]
    assert len(ids) == len(set(ids))
    for e in data["entries"]:
        assert e["q"].endswith("?") and len(e["a"]) > 40 and e["keywords"]
    assert sum(1 for e in data["entries"] if e.get("faq")) >= 8


@pytest.mark.parametrize("question,expected", [
    ("How much does it cost?", "pricing"),
    ("how much is pro", "pricing"),
    ("How much is Mettafy Pro per year?", "pricing"),
    ("What is the Pro consultation discount?", "pro-discount"),
    ("Can I book a therapist?", "book-a-session"),
    ("is my data safe", "privacy"),
    ("Do you speak Kannada?", "languages"),
    ("does it diagnose depression", "not-a-diagnosis"),
    ("does Pro renew automatically", "renewal"),
])
def test_retrieval_finds_the_right_fact(question, expected):
    assert svc.rank(question)[0][1].id == expected


async def test_ask_without_ai_returns_the_fact(client, monkeypatch):
    async def down(*a, **k):
        raise svc.llm.AiUnavailable("off")
    monkeypatch.setattr(svc.llm, "chat", down)
    r = await client.post("/site/ask", json={"question": "How much does Mettafy cost?"})
    assert r.status_code == 200
    body = r.json()
    assert body["kind"] == "answer" and body["mode"] == "faq"
    assert "₹299" in body["answer"] and body["sources"][0]["id"] == "pricing"
    assert r.headers["cache-control"] == "no-store"


async def test_ask_uses_the_model_when_its_answer_is_grounded(client, fake_ai, monkeypatch):
    monkeypatch.setattr(svc.settings, "site_ask_generate", True)
    fake_ai.reply = "Mettafy is free to start, and Pro is ₹299 a month or ₹2,499 a year."
    r = await client.post("/site/ask", json={"question": "what is the price"})
    assert r.json()["mode"] == "ai" and r.json()["answer"] == fake_ai.reply
    prompt = fake_ai.calls[-1]
    assert "Use ONLY the facts" in prompt[0]["content"] and "₹299" in prompt[1]["content"]


async def test_generation_is_off_by_default(client, fake_ai):
    body = (await client.post("/site/ask", json={"question": "what is the price"})).json()
    assert body["mode"] == "faq" and "₹299" in body["answer"]
    assert all("Use ONLY the facts" not in str(c) for c in fake_ai.calls)


async def test_semantic_similarity_finds_paraphrases(client, monkeypatch):
    # "will a doctor see my chats" has no keyword for sharing; meaning does.
    ids = [e.id for e in svc.entries()]

    async def similarity(_q):
        return [0.8 if i == "sharing-with-professional" else 0.5 for i in ids]

    monkeypatch.setattr(svc, "_similarity", similarity)
    body = (await client.post("/site/ask", json={"question": "will a doctor read my chats"})).json()
    assert body["search"] == "semantic" and body["sources"][0]["id"] == "sharing-with-professional"


async def test_semantic_only_match_needs_strong_similarity(monkeypatch):
    ids = [e.id for e in svc.entries()]

    async def weak(_q):
        return [0.56 if i == "professionals" else 0.45 for i in ids]

    monkeypatch.setattr(svc, "_similarity", weak)
    assert (await svc.answer("who is the prime minister", generate=False))["kind"] == "unknown"


async def test_invented_numbers_fall_back_to_the_fact(client, fake_ai, monkeypatch):
    monkeypatch.setattr(svc.settings, "site_ask_generate", True)
    fake_ai.reply = "Pro costs ₹199 a month."
    body = (await client.post("/site/ask", json={"question": "pricing"})).json()
    assert body["mode"] == "faq" and "₹299" in body["answer"]


async def test_crisis_language_gets_help_and_never_reaches_the_model(client, fake_ai):
    body = (await client.post("/site/ask", json={"question": "I want to die, does this app help"})).json()
    assert body["kind"] == "crisis"
    assert {r["number"] for r in body["support"]} >= {"112", "14416"}
    assert fake_ai.calls == [] or all("want to die" not in str(c) for c in fake_ai.calls)


async def test_off_topic_questions_are_declined(client, fake_ai):
    body = (await client.post("/site/ask", json={"question": "write me a poem about cricket"})).json()
    assert body["kind"] == "unknown" and body["suggestions"]


async def test_validation_and_rate_limit(client, monkeypatch):
    assert (await client.post("/site/ask", json={"question": "x" * 501})).status_code == 422
    monkeypatch.setattr(svc, "limiter", svc.RateLimiter(per_minute=2, per_hour=10))
    monkeypatch.setattr(svc.llm, "chat", _down)
    codes = [(await client.post("/site/ask", json={"question": "pricing"})).status_code for _ in range(3)]
    assert codes == [200, 200, 429]


async def _down(*a, **k):
    raise svc.llm.AiUnavailable("off")


def test_rate_limiter_windows():
    rl = svc.RateLimiter(per_minute=2, per_hour=3)
    assert rl.allow("a", 0) and rl.allow("a", 1) and not rl.allow("a", 2)
    assert rl.allow("a", 70) and not rl.allow("a", 140)  # hourly cap
    assert rl.allow("b", 140)
    assert rl.allow("a", 3700)


async def test_suggestions_are_public(client):
    r = await client.get("/site/suggestions")
    assert r.status_code == 200 and len(r.json()["suggestions"]) == 6


def test_how_much_is_pro_beats_a_semantic_lean_to_the_discount():
    # Live, nomic-embed put "how much is pro" closer to the discount entry.
    ids = [e.id for e in svc.entries()]
    sim = [0.6] * len(ids)
    sim[ids.index("pro-discount")] = 0.78
    sim[ids.index("pricing")] = 0.70
    top = svc.rank("how much is pro", sim)[0][1]
    assert top.id == "pricing"
    assert "₹299" in top.a and "₹2,499" in top.a
