"""Fixed content for the companion: the self-help snippets it may ground
answers in, the deterministic activity-suggestion rules and the fixed
replies used when the model must not, or cannot, answer.

The snippets are general wellbeing information in neutral language, written
for the prototype. The clinical safety lead must review them before launch."""

import re

from app.ai.safety import crisis_resources
from app.core.i18n import t

# slug, title, body, keywords (lower-case, matched on word starts)
KNOWLEDGE: list[tuple[str, str, str, list[str]]] = [
    (
        "sleep-wind-down",
        "A steady wind-down for sleep",
        "Going to bed and getting up at roughly the same times, with a calm half hour "
        "before bed away from screens and work, helps many people settle. If sleep does "
        "not come after about 20 minutes, getting up to do something quiet in dim light "
        "and going back when sleepy can help more than lying awake trying.",
        ["sleep", "bed", "insomnia", "awake", "night", "wake", "tired", "restless"],
    ),
    (
        "sleep-daytime",
        "Daytime habits that shape sleep",
        "Morning daylight, regular meals and some movement during the day support sleep at "
        "night. Caffeine after early afternoon, alcohol close to bedtime and long late naps "
        "often make sleep lighter or shorter.",
        ["sleep", "caffeine", "coffee", "nap", "tired", "energy", "alcohol"],
    ),
    (
        "paced-breathing",
        "Slow paced breathing",
        "Breathing in gently for about four counts and out for about six, for two or three "
        "minutes, can help the body settle when it feels on edge. A longer out-breath is the "
        "useful part; there is no need to hold the breath. Stop if you feel dizzy.",
        ["anxious", "anxiety", "panic", "nervous", "breath", "heart", "calm", "tense", "on edge", "stress"],
    ),
    (
        "five-senses",
        "Grounding with the five senses",
        "When everything feels like too much, naming five things you can see, four you can "
        "feel, three you can hear, two you can smell and one you can taste brings attention "
        "back to the present moment. Going slowly matters more than getting the numbers right.",
        ["overwhelm", "panic", "spiral", "too much", "unreal", "stress", "chaos", "everything"],
    ),
    (
        "worry-time",
        "Setting aside worry time",
        "Some people find it helps to give worries a fixed 15-minute slot each day. When a "
        "worry shows up at other times, jot it down and park it for later. In the slot, look "
        "at each one: is there a small step to take, or is it something to let be for now?",
        ["worry", "worried", "worrying", "overthink", "ruminat", "replay", "what if", "mind"],
    ),
    (
        "noticing-thoughts",
        "Noticing thoughts as thoughts",
        "Racing or harsh thoughts can feel like facts. Saying 'I am having the thought "
        "that…' before a thought creates a little distance, so you can choose what to do "
        "next instead of arguing with it.",
        ["thought", "racing", "replay", "critical", "unprepared", "stupid", "mind", "loop"],
    ),
    (
        "reaching-out",
        "Reaching out to someone you trust",
        "Telling one person how things are, even briefly, often eases the weight. It can be "
        "a short message: 'Rough week, could we talk?' People usually want to help and are "
        "glad to be asked.",
        ["lonely", "alone", "isolated", "friend", "family", "nobody", "talk to", "support"],
    ),
    (
        "professional-help",
        "When to talk to a professional",
        "If difficult feelings last more than a couple of weeks, get in the way of daily "
        "life, or keep getting worse, talking to a doctor, counsellor or psychologist is a "
        "good next step. In India, Tele-MANAS (14416) offers free support at any hour.",
        ["therapist", "counsellor", "counselor", "doctor", "professional", "weeks", "months",
         "worse", "therapy", "help"],
    ),
    (
        "gentle-movement",
        "Gentle movement and mood",
        "A short walk, ideally outdoors in daylight, is one of the simplest things that can "
        "lift energy a little. Ten minutes counts. It works best as a small, kind habit "
        "rather than a goal to hit.",
        ["low", "sad", "flat", "down", "unmotivated", "energy", "walk", "exercise", "heavy"],
    ),
    (
        "small-steps",
        "Breaking things into small steps",
        "When a task feels too big, writing down the very first physical step (open the "
        "file, write one line) makes starting easier. Planning tomorrow as three small items "
        "can quieten the evening mind.",
        ["work", "task", "deadline", "procrastinat", "stuck", "plan", "tomorrow", "overwhelm", "exam"],
    ),
    (
        "self-kindness",
        "Talking to yourself like a friend",
        "After a setback, many people are far harsher with themselves than they would be "
        "with a friend. Asking 'what would I say to a friend in this spot?' and saying it to "
        "yourself is a simple way to soften that voice.",
        ["failure", "fail", "ashamed", "guilty", "stupid", "mistake", "embarrass", "unprepared", "hard on"],
    ),
    (
        "switching-off",
        "Switching off after work",
        "A small end-of-day ritual (writing down open tasks for tomorrow, closing the laptop, "
        "a short walk or a change of clothes) tells the mind that work is over. It helps "
        "most when done the same way each day.",
        ["work", "switch off", "evening", "late", "office", "meeting", "job", "boss", "wind down"],
    ),
]

# Deterministic activity suggestions: first matching rule wins.
# (regex, activity slug, reason key: server string companion.reason.<key>)
SUGGESTION_RULES: list[tuple[str, str, str]] = [
    (r"\bpanic|\banxi|\bnervous|\bheart (?:is )?racing|\bcan'?t breathe|\bon edge", "breathing-reset",
     "breathing-reset"),
    (r"\boverwhelm|\btoo much\b|\bspiral|\bfalling apart|\beverything at once", "five-senses",
     "five-senses"),
    (r"\bsleep|\binsomnia|\bawake at night|\bbedtime|\bnightmare|\bcan'?t (?:get to )?sleep", "body-scan-sleep",
     "body-scan-sleep"),
    (r"\bworr(?:y|ied|ying)|\boverthink|\breplay|\bruminat|\bwhat if\b", "worry-parking",
     "worry-parking"),
    (r"\bswitch(?:ing)? off|\bwind(?:ing)? down|\bafter work|\bwork ran late", "wind-down",
     "wind-down"),
    (r"\blonely|\balone\b|\bisolated|\bno ?one to talk", "loving-kindness",
     "loving-kindness"),
    (r"\blow\b|\bsad\b|\bflat\b|\bfeeling down|\bunmotivated|\bno energy", "easy-walk",
     "easy-walk"),
    (r"\btense\b|\btension|\bstiff|\btight\b|\baching|\bsore\b", "restorative-yoga",
     "restorative-yoga"),
    (r"\bstress", "breathing-reset", "stress"),
]
_RULES = [(re.compile(p, re.I), slug, reason) for p, slug, reason in SUGGESTION_RULES]

def activity_name(slug: str, lang: str | None = None) -> str:
    return t(f"activity.{slug}", lang)


REASONS = {slug: reason for _, slug, reason in SUGGESTION_RULES}


def suggest(text: str) -> str | None:
    """Activity slug for a message, or None. Plain rules, no model.
    (English wording only for now; other languages get no suggestion.)"""
    for rx, slug, _ in _RULES:
        if rx.search(text or ""):
            return slug
    return None


def suggestion_out(slug: str | None, lang: str | None = None) -> dict | None:
    if not slug:
        return None
    reason = REASONS.get(slug)
    return {"slug": slug, "title": activity_name(slug, lang),
            "reason": t(f"companion.reason.{reason}", lang) if reason else ""}


def title_for(text: str, lang: str | None = None) -> str:
    slug = suggest(text)
    if slug:
        return t(f"companion.topic_title.{slug}", lang)
    words = re.sub(r"\s+", " ", text or "").strip().split(" ")
    title = " ".join(words[:6]).rstrip(".,!?;:")
    return ((title[:1].upper() + title[1:] + ("…" if len(words) > 6 else ""))
            if title else t("companion.title.conversation", lang))


def crisis_reply(lang: str | None = None) -> str:
    emergency, helpline = crisis_resources(lang)[:2]
    line = lambda r: t("companion.resource_line", lang, name=r["name"], number=r["number"])  # noqa: E731
    return t("companion.crisis_reply", lang, emergency=line(emergency), helpline=line(helpline))


def human_support_card(lang: str | None = None) -> dict:
    return {
        "title": t("companion.support_card.title", lang),
        "body": t("companion.support_card.body", lang),
        "actions": ["find_professional", "crisis_resources"],
    }


def fallback_reply(lang: str | None = None) -> str:
    return t("companion.fallback_reply", lang)


def ai_label(lang: str | None = None) -> str:
    return t("companion.ai_label", lang)


def summary_label(lang: str | None = None) -> str:
    return t("companion.summary_label", lang)


def fallback_summary_label(lang: str | None = None) -> str:
    return t("companion.fallback_summary_label", lang)


def source_label(lang: str | None = None) -> str:
    return t("companion.source_label", lang)
