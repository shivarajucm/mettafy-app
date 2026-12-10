"""Languages: the person's language reaches the companion, server text has
an English fallback, and the safety screen works in every app language."""

import json
import re
from pathlib import Path

import pytest

from app.ai.safety import screen
from app.core.i18n import LANGUAGES, from_accept_language, normalise, t

LOCALES = Path(__file__).resolve().parent.parent / "app" / "locales"


def test_language_codes():
    assert normalise("hi-IN") == "hi" and normalise("zh_Hans") == "zh"
    assert normalise("de") is None and normalise(None) is None
    assert from_accept_language("de-DE,ta;q=0.8,en;q=0.5") == "ta"
    assert from_accept_language("en;q=0.2, kn;q=0.9") == "kn"
    assert from_accept_language(None) == "en"


def test_server_text_falls_back_to_english():
    assert t("companion.ai_label", "en") == "AI · not a clinician"
    # A language with no table (or a missing key) gets English, never an error.
    assert t("companion.ai_label", "xx") == "AI · not a clinician"


def test_locale_files_match_english():
    en = json.loads((LOCALES / "en.json").read_text(encoding="utf-8"))
    ph = lambda s: set(re.findall(r"\{(\w+)\}", s))  # noqa: E731
    for path in LOCALES.glob("*.json"):
        assert path.stem in LANGUAGES, path.name
        table = json.loads(path.read_text(encoding="utf-8"))
        for k, v in table.items():
            assert k in en, f"{path.name}: unknown key {k}"
            assert ph(v) == ph(en[k]), f"{path.name}: placeholders differ in {k}"


@pytest.mark.parametrize("text", [
    "मैं आत्महत्या के बारे में सोच रहा हूँ",      # Hindi
    "main marna chahta hoon",                   # Hindi in Latin letters
    "bas ab khudkushi kar lunga",
    "আমি মরে যেতে চাই",                          # Bengali
    "मला आता जगायचं नाही",                       # Marathi
    "నాకు చనిపోవాలని ఉంది",                      # Telugu
    "எனக்கு தற்கொலை எண்ணம் வருகிறது",            # Tamil
    "મારે મરી જવું છે",                          # Gujarati
    "میں خودکشی کرنا چاہتا ہوں",                  # Urdu
    "ನನಗೆ ಸಾಯಬೇಕು ಅನಿಸುತ್ತಿದೆ",                  # Kannada
    "ମୁଁ ମରିବାକୁ ଚାହେଁ",                          # Odia
    "എനിക്ക് മരിക്കണം",                          # Malayalam
    "我真的不想活了",                              # Chinese
    "Ya no quiero vivir",                       # Spanish
    "أُرِيدُ أَنْ أَمُوتَ",                        # Arabic, with diacritics
    "J'ai envie de mourir",                     # French
    "Eu quero morrer",                          # Portuguese
    "Я хочу умереть",                           # Russian
    "Nataka kufa",                              # Swahili
])
def test_tier1_in_every_language(text):
    assert screen(text).tier == 1


@pytest.mark.parametrize("text", [
    "मुझे आज नींद नहीं आई",          # Hindi: couldn't sleep today
    "আজ একটু ক্লান্ত লাগছে",          # Bengali: a bit tired today
    "今天工作很忙",                    # Chinese: busy at work
    "Estoy un poco cansado hoy",     # Spanish
    "Je suis fatigué ce soir",       # French
    "Leo nimechoka kidogo",          # Swahili
])
def test_everyday_text_not_flagged(text):
    assert screen(text).tier == 0


def test_tier2_other_languages():
    assert screen("अब बर्दाश्त नहीं होता").tier == 2
    assert screen("No aguanto más").tier == 2
    assert screen("Я больше не могу").tier == 2


async def _consented(client, make_user):
    uid, h = await make_user()
    r = await client.put("/consents/ai_processing", json={"granted": True, "source": "companion"}, headers=h)
    assert r.status_code == 200
    return uid, h


async def test_language_saved_and_checked(client, make_user):
    _, h = await make_user()
    r = await client.patch("/me", json={"profile": {"language": "ta-IN"}}, headers=h)
    assert r.status_code == 200 and r.json()["profile"]["language"] == "ta"
    r = await client.patch("/me", json={"profile": {"language": "klingon"}}, headers=h)
    assert r.status_code == 422


async def test_companion_replies_in_persons_language(client, make_user, fake_ai):
    _, h = await _consented(client, make_user)
    await client.patch("/me", json={"profile": {"language": "kn"}}, headers=h)
    cid = (await client.post("/companion/conversations", json={}, headers=h)).json()["id"]
    fake_ai.calls.clear()
    r = await client.post(f"/companion/conversations/{cid}/messages",
                          json={"text": "I feel a bit tense today"}, headers=h)
    assert r.status_code == 200, r.text
    system = fake_ai.calls[-1][0]["content"]
    assert "Write in Kannada" in system


async def test_companion_uses_request_language_when_none_saved(client, make_user, fake_ai):
    _, h = await _consented(client, make_user)
    cid = (await client.post("/companion/conversations", json={}, headers=h)).json()["id"]
    fake_ai.calls.clear()
    r = await client.post(f"/companion/conversations/{cid}/messages", json={"text": "hello"},
                          headers={**h, "Accept-Language": "sw"})
    assert r.status_code == 200, r.text
    assert "Write in Swahili" in fake_ai.calls[-1][0]["content"]


async def test_crisis_in_hindi_never_calls_model(client, make_user, fake_ai):
    _, h = await _consented(client, make_user)
    cid = (await client.post("/companion/conversations", json={}, headers=h)).json()["id"]
    fake_ai.calls.clear()
    r = await client.post(f"/companion/conversations/{cid}/messages",
                          json={"text": "मैं मरना चाहता हूँ"}, headers=h)
    assert r.status_code == 200
    assert fake_ai.calls == [] and r.json()["safety"]["tier"] == 1
