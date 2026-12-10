"""Is a model reply really written in the language we asked for?

Small local models sometimes drift in the middle of a reply in a language
they saw little of in training (seen with Kannada: Telugu letters, Spanish
words, stray code tokens, and words repeated over and over). Such a reply
must never reach a person in distress. This check is deterministic and
cheap; the companion retries once and otherwise sends its fixed reply.

What counts as wrong:
- letters from another non-Latin script than the expected one (Telugu in a
  Kannada reply), unless the person's own message used that script;
- for non-Latin languages: two or more Latin-letter words that the person
  didn't use and that aren't on the short allow list (AI, Mettafy, …);
- for Latin-script languages: letters from any non-Latin script the person
  didn't use;
- degenerate repetition ("and and", the same short phrase looping).
"""

import re
import unicodedata

# Expected script per app language.
SCRIPT = {
    "hi": "DEVANAGARI", "mr": "DEVANAGARI", "bn": "BENGALI", "te": "TELUGU",
    "ta": "TAMIL", "gu": "GUJARATI", "kn": "KANNADA", "or": "ORIYA",
    "ml": "MALAYALAM", "ur": "ARABIC", "ar": "ARABIC", "zh": "CJK",
    "ru": "CYRILLIC", "en": "LATIN", "es": "LATIN", "fr": "LATIN",
    "pt": "LATIN", "sw": "LATIN",
}
ALLOWED_LATIN = {"ai", "mettafy", "pro", "tele", "manas", "sos", "ok", "app"}
_LATIN_WORD = re.compile(r"[A-Za-z][A-Za-z'-]*")


def _script(ch: str) -> str | None:
    if not ch.isalpha():
        return None
    try:
        name = unicodedata.name(ch)
    except ValueError:
        return None
    if name.startswith("CJK") or "IDEOGRAPH" in name:
        return "CJK"
    first = name.split(" ")[0]
    # Arabic presentation forms, extended Arabic letters all count as ARABIC.
    return "ARABIC" if first.startswith("ARABIC") else first


def scripts_in(text: str) -> set[str]:
    return {s for ch in text if (s := _script(ch))}


def _glued(text: str) -> bool:
    """A Latin letter written straight onto another script's letters with no
    space ("…ರನ್ನುConsulta"): models do this when they slip mid-word."""
    last = None
    for ch in text:
        if unicodedata.category(ch).startswith("M"):
            continue  # vowel signs belong to the letter before them
        s = _script(ch)
        if s and last and s != last and "LATIN" in (s, last) and "CJK" not in (s, last):
            return True
        last = s
    return False


def _repetitive(text: str) -> bool:
    # Split on spaces: \w would break Indic words at their vowel signs.
    words = [w for t in text.lower().split()
             if (w := t.strip(".,!?;:\"'()[]{}«»“”‘’-–—…।॥،؟。，！？、"))]
    if len(words) < 4:
        return False
    doubled = sum(1 for a, b in zip(words, words[1:]) if a == b and not a.isdigit())
    if doubled >= 2:
        return True
    # The same 3-word phrase three times or more.
    grams: dict[tuple, int] = {}
    for g in zip(words, words[1:], words[2:]):
        grams[g] = grams.get(g, 0) + 1
    if grams and max(grams.values()) >= 3:
        return True
    return len(words) >= 15 and len(set(words)) / len(words) < 0.35


def reply_ok(reply: str, lang: str, user_text: str = "") -> bool:
    """True when `reply` reads as `lang` (or as what the person wrote in)."""
    reply = reply or ""
    if not reply.strip():
        return False
    if _repetitive(reply) or _glued(reply):
        return False
    expected = SCRIPT.get(lang, "LATIN")
    theirs = scripts_in(user_text)
    allowed = {expected, "LATIN"} | theirs
    if scripts_in(reply) - allowed:
        return False
    if expected != "LATIN" and "LATIN" not in theirs:
        their_words = {w.lower() for w in _LATIN_WORD.findall(user_text)}
        stray = [w for w in _LATIN_WORD.findall(reply)
                 if w.lower() not in ALLOWED_LATIN and w.lower() not in their_words and len(w) >= 3]
        if len(stray) >= 2:
            return False
    return True


def script_name(lang: str) -> str:
    """For the retry instruction: 'Kannada script', 'Devanagari script'…"""
    s = SCRIPT.get(lang, "LATIN")
    return {"CJK": "Simplified Chinese characters", "ORIYA": "Odia script"}.get(
        s, f"{s.title()} script")
