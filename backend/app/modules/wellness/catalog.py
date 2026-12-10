"""The launch catalogue: every practice the app shows, with the same slugs
the screens link to. Seeded as `published`; new content starts as `draft`
and goes through review (§5.5). Copy never implies a practice treats a
condition."""

from datetime import date

REVIEWED_BY = "Clinically reviewed · Nov 2026"
REVIEWED_AT = date(2026, 11, 15)
REVIEW_DUE = date(2027, 5, 15)

STOP_DEFAULT = "Stop if you feel pain, dizziness, breathlessness or more distressed."
STOP_BREATH = (
    "Stop and breathe normally if you feel dizzy, light-headed, short of breath, panicky or more distressed."
)

# Mettafy Pro: longer yoga, meditation and sleep sessions. Breathing,
# grounding, short sessions and everything the free wind-down routine uses
# stay free on every plan.
PREMIUM = frozenset({"loving-kindness", "mindful-walking", "sleep-story", "gentle-evening-flow",
                     "restorative-yoga"})

PRIYA = "Priya Menon · Meditation teacher"
ARJUN = "Arjun Shah · Yoga teacher (RYT 500)"

EVIDENCE = {
    "yoga": "Gentle yoga and mobility; low intensity, seated variations for every pose.",
    "meditation": "Mindfulness-based practice; eyes-open and movement alternatives offered.",
    "breathing": "Gentle paced breathing without retention; no intense pranayama.",
    "sleep": "Wind-down and relaxation routines; sleep-hygiene education, not insomnia treatment.",
    "stress": "Grounding and relaxation techniques used in stress-management programmes.",
    "activation": "Behavioural-activation principle: small, achievable, meaningful activity.",
    "reflection": "Structured worry and reflection prompts; optional, never mandatory.",
    "learning": "Evidence-reviewed general education, not personalised medical advice.",
}

CONTRA = {
    "yoga": ["pain_or_injury", "pregnancy_check_with_clinician", "recent_surgery"],
    "meditation": ["trauma_related_distress_offer_eyes_open", "stop_if_distressing"],
    "breathing": ["no_breath_retention", "stop_if_dizzy", "respiratory_condition_go_gently"],
    "sleep": ["persistent_insomnia_needs_assessment"],
    "stress": ["stop_if_distressing"],
    "activation": ["adjust_to_mobility"],
    "reflection": ["stop_if_distressing"],
    "learning": [],
}


def _a(slug, title, category, minutes, *, art, icon, formats=("audio",), level="Beginner", reason="",
       description="", steps=(), stages=(), alternatives=(), tags=(), stop_if=STOP_DEFAULT,
       chair=False, eyes_open=False, instructor="Mettafy practice team", needs="", breath=None):
    formats = list(formats)
    return {
        "slug": slug,
        "title": title,
        "category": category,
        "minutes": minutes,
        "art": art,
        "icon": icon,
        "formats": formats,
        "level": level,
        "intensity": "low",
        "reason": reason,
        "description": description,
        "steps": list(steps),
        "stages": [{"title": t, "line": line} for t, line in stages],
        "transcript": " ".join(line for _, line in stages) or description,
        "alternatives": list(alternatives),
        "tags": list(tags),
        "stop_if": stop_if,
        "contraindications": CONTRA[category],
        "chair_friendly": chair,
        "eyes_open": eyes_open,
        "captions": "video" in formats or "audio" in formats,
        "instructor": instructor,
        "needs": needs,
        "breath_in": breath[0] if breath else None,
        "breath_out": breath[1] if breath else None,
        "evidence_note": EVIDENCE[category],
    }


ACTIVITIES: list[dict] = [
    # ── shared with Home, Companion and Insights (lib/shared/data/demo_data.dart) ──
    _a("body-scan-sleep", "Body scan for sleep", "meditation", 12, art="meditation", icon="self_improvement",
       reason="Suggested because you mentioned difficulty winding down after work.",
       description="A slow, guided scan from feet to forehead that helps the body settle before sleep. "
                   "Lie down or sit back; you can keep your eyes open.",
       steps=["Settle into a comfortable position", "Notice the feet, legs and hips",
              "Move attention through the back and shoulders", "Soften the face and jaw", "Rest in the whole body"],
       stages=[("Arriving", "Lie down or sit back. Eyes can stay open if you prefer."),
               ("Settling the body", "Let your attention rest on your shoulders. Nothing to fix."),
               ("Softening the face", "Notice the jaw, the eyes and the forehead, and let them loosen."),
               ("Resting", "Rest in the whole body. If you drift off, that is fine.")],
       alternatives=["eyes-open-orientation", "wind-down", "sleep-story"], tags=["Gentle", "Evening"],
       eyes_open=True, instructor=PRIYA),
    _a("morning-stretch", "Morning stretch", "yoga", 8, art="brand", icon="accessibility_new",
       formats=("video", "audio"), reason="A low-barrier start. Every movement has a seated version.",
       description="Gentle mobility for the neck, shoulders, spine and hips. Seated and standing options throughout.",
       steps=["Neck and shoulder rolls", "Seated side bend", "Cat and cow", "Gentle twist",
              "Standing reach (or seated)"],
       alternatives=["chair-yoga", "mindful-walking"], tags=["Gentle", "Mobility", "Morning"],
       chair=True, instructor=ARJUN),
    _a("breathing-reset", "Breathing reset", "breathing", 3, art="breath", icon="air", formats=("guided",),
       reason="A short midday pause that fits between meetings.",
       description="Gentle paced breathing: in for 4, out for 6. No holding. Stop and breathe normally if you feel dizzy.",
       alternatives=["five-senses", "mindful-pause"], tags=["Gentle", "Morning"], stop_if=STOP_BREATH,
       eyes_open=True, breath=(4, 6)),
    _a("five-senses", "Grounding through your senses", "stress", 3, art="breath", icon="visibility",
       formats=("audio", "text"), reason="An eyes-open alternative to breath meditation.",
       description="Notice five things you can see, four you can hear, three you can touch. "
                   "Useful when attention feels scattered.",
       stages=[("Five things you can see", "Let your eyes move slowly. Name five things, out loud or silently."),
               ("Four things you can hear", "Near sounds and far sounds. No need to like them."),
               ("Three things you can touch", "The chair, your sleeve, the floor under your feet."),
               ("Back to the room", "Notice how you feel now, without needing it to be different.")],
       alternatives=["eyes-open-orientation", "easy-walk"], tags=["Gentle"], eyes_open=True, chair=True),
    _a("wind-down", "Wind-down audio", "sleep", 10, art="sleep", icon="bedtime",
       reason="Supports a consistent routine before bed.",
       description="A quiet voice, slow pacing and a fading soundscape to mark the end of the day.",
       stages=[("Closing the day", "Let the day be finished for now. Tomorrow can hold the rest."),
               ("Slowing down", "Each sound in the soundscape is a little quieter than the last."),
               ("Resting", "Nothing to do. The audio fades out on its own.")],
       alternatives=["sleep-story", "body-scan-sleep"], tags=["Evening", "Restorative"]),
    _a("restorative-yoga", "Restorative evening stretch", "yoga", 15, art="meditation", icon="self_improvement",
       formats=("video",), reason="A gentle transition out of the working day.",
       description="Long, supported shapes with cushions or a chair. Skip any movement that causes pain.",
       alternatives=["chair-yoga", "muscle-relaxation"], tags=["Restorative", "Gentle", "Evening"], chair=True,
       instructor=ARJUN),
    _a("loving-kindness", "Loving-kindness", "meditation", 10, art="meditation", icon="favorite",
       level="All levels", reason="Some warmth toward yourself and others, if that feels welcome.",
       description="Kind phrases offered to yourself, someone you know and then more widely. If the phrases "
                   "feel forced, simply listen.",
       alternatives=["eyes-open-orientation", "five-senses"], tags=["Gentle"], instructor=PRIYA),
    _a("easy-walk", "Easy walk outside", "activation", 10, art="brand", icon="directions_walk",
       formats=("guided",), reason="Supports routine and meaningful activity. Adjust to mobility.",
       description="A short, easy walk at your own pace, indoors or outside. Any distance counts.",
       alternatives=["mindful-walking", "chair-yoga"], tags=["Mobility", "Morning"], eyes_open=True,
       needs="Comfortable shoes. Any distance counts."),
    _a("worry-parking", "Worry parking", "reflection", 5, art="brand", icon="edit_note", formats=("text",),
       reason="Gives worries a place to wait, so they need less attention tonight.",
       description="Write down what is on your mind and one small next step for each, then set it aside "
                   "until a chosen time tomorrow.",
       alternatives=["five-senses"], eyes_open=True, chair=True),
    _a("sleep-basics", "Sleep basics", "learning", 4, art="sleep", icon="menu_book", formats=("text",),
       reason="Short, practical reading on routines that support sleep.",
       description="Light, screens, caffeine and a steady wake time: small habits that can support sleep, and "
                   "when it is worth talking to a professional.",
       alternatives=["steady-bedtime"], eyes_open=True, chair=True),
    # ── wellness-only (lib/features/wellness/data/wellness_catalog.dart) ──
    _a("gentle-evening-flow", "Gentle evening flow", "yoga", 15, art="brand", icon="sports_gymnastics",
       formats=("video", "audio"), reason="Suggested because you have been at a desk for most of today.",
       description="Nine slow poses to let go of the day. Every pose has a seated version, so you can follow "
                   "from a chair or the edge of a bed.",
       steps=["Arriving and breathing", "Neck release", "Seated side stretch", "Shoulder circles", "Gentle twist",
              "Cat and cow", "Forward fold (or seated)", "Legs up, or feet on a chair", "Resting pose"],
       stages=[("Arriving", "Sit or stand comfortably. Let your breath find its own pace."),
               ("Neck release", "Let your right ear drift towards your right shoulder. Only as far as is easy."),
               ("Seated side stretch", "Reach your right arm up and lean gently to the left."),
               ("Shoulder circles", "Draw slow circles with both shoulders, forwards and then back."),
               ("Gentle twist", "Turn from the middle of your back, then return to centre."),
               ("Cat and cow", "Round the back, then lengthen it. Hands on knees if you are seated."),
               ("Forward fold", "Fold forward with soft knees, or rest your forearms on your thighs."),
               ("Legs up", "Rest your legs on a wall or your calves on a chair."),
               ("Resting pose", "Let everything be heavy. Stay as long as you like.")],
       alternatives=["chair-yoga", "wind-down"], tags=["Gentle", "Restorative", "Evening"], chair=True,
       instructor=ARJUN, needs="A mat or a sturdy chair, and enough room to stretch your arms."),
    _a("chair-yoga", "Chair yoga", "yoga", 6, art="brand", icon="chair", formats=("video", "audio"),
       reason="Every movement is seated, so it works at a desk or on a bed.",
       description="Six minutes of seated mobility for the neck, shoulders and spine. No mat and no getting "
                   "down to the floor.",
       steps=["Sit tall, feet on the floor", "Shoulder rolls", "Seated side bend", "Seated twist", "Ankle circles",
              "Rest with hands on thighs"],
       alternatives=["morning-stretch", "mindful-pause"], tags=["Gentle", "Mobility", "Morning"], chair=True,
       eyes_open=True, instructor=ARJUN, needs="A sturdy chair without wheels."),
    _a("slow-breathing", "Slow breathing", "breathing", 3, art="breath", icon="air", formats=("guided",),
       reason="A steady, even rhythm with no holding.",
       description="Breathe in and out at the same gentle pace, five seconds each way. You can make it slower "
                   "or faster at any time.",
       alternatives=["five-senses", "mindful-pause"], tags=["Gentle"], stop_if=STOP_BREATH, eyes_open=True,
       breath=(5, 5)),
    _a("longer-exhale", "Longer out-breath", "breathing", 4, art="breath", icon="air", formats=("guided",),
       level="All levels", reason="A slightly longer out-breath, only if it feels comfortable.",
       description="In for 4, out for 7. If the longer out-breath feels effortful, shorten it. There is never "
                   "any holding.",
       alternatives=["five-senses", "slow-breathing"], stop_if=STOP_BREATH, eyes_open=True, breath=(4, 7)),
    _a("one-minute-reset", "One-minute reset", "breathing", 1, art="breath", icon="timer", formats=("guided",),
       reason="The smallest possible pause. One minute still counts.",
       description="Six slow breaths, in for 4 and out for 6. Eyes open or closed, sitting or standing.",
       alternatives=["mindful-pause", "five-senses"], stop_if=STOP_BREATH, eyes_open=True, breath=(4, 6)),
    _a("sleep-story", "Sleep story: the night train", "sleep", 10, art="sleep", icon="headphones",
       reason="Audio only, nothing to follow or do.",
       description="A slow, uneventful journey told in a low voice. The screen can stay dark; the audio fades "
                   "out on its own.",
       alternatives=["wind-down", "body-scan-sleep"], tags=["Evening"]),
    _a("muscle-relaxation", "Progressive muscle relaxation", "stress", 12, art="meditation",
       icon="accessibility_new", formats=("audio", "text"),
       reason="A body-based option for people who dislike sitting still.",
       description="Tense a muscle group gently for five seconds, then let it go. Skip any area that is painful "
                   "or injured.",
       steps=["Hands and forearms", "Shoulders", "Face and jaw", "Legs and feet", "Whole body release"],
       alternatives=["five-senses", "chair-yoga"], tags=["Restorative", "Evening"],
       stop_if="Stop if you feel pain, cramp, dizziness or more distressed. Tense gently, never hard.",
       chair=True, eyes_open=True),
    _a("mindful-pause", "Mindful pause", "stress", 2, art="breath", icon="pause_circle", formats=("audio", "text"),
       reason="Fits between meetings without changing anything around you.",
       description="Stop, notice where you are, take one easy breath and choose what comes next. Eyes stay open.",
       alternatives=["five-senses", "one-minute-reset"], eyes_open=True, chair=True),
    _a("eyes-open-orientation", "Eyes-open orientation", "meditation", 5, art="meditation", icon="visibility",
       reason="An outward-facing practice. Nothing asks you to turn inward.",
       description="Look around the room and name what you see, slowly. Useful when closing your eyes or "
                   "focusing on the body does not feel right.",
       steps=["Let your eyes move around the room", "Name three colours you can see",
              "Notice the furthest thing you can see", "Feel your feet on the floor"],
       alternatives=["five-senses", "mindful-walking"], tags=["Gentle"], eyes_open=True, chair=True,
       instructor=PRIYA),
    _a("loving-kindness-hard-days", "Loving-kindness for hard days", "meditation", 8, art="meditation",
       icon="favorite", reason="Some gentleness for yourself, if that feels welcome today.",
       description="Short, kind phrases offered to yourself and then to someone you know. If the phrases feel "
                   "forced, simply listen.",
       steps=["Settling in", "Phrases for yourself", "Phrases for someone you know", "Resting"],
       alternatives=["eyes-open-orientation", "five-senses"], tags=["Gentle", "Evening"], eyes_open=True,
       instructor=PRIYA),
    _a("mindful-walking", "Mindful walking", "meditation", 10, art="brand", icon="directions_walk",
       reason="Movement-based, for days when sitting still is hard.",
       description="Walk at an easy pace, indoors or out, and notice each step. Adjust the pace and distance to "
                   "what your body allows.",
       alternatives=["easy-walk", "eyes-open-orientation"], tags=["Mobility", "Morning"], eyes_open=True,
       needs="A few metres of space, indoors or outside."),
    _a("wind-down-checklist", "Wind-down checklist", "sleep", 5, art="sleep", icon="bedtime", formats=("text",),
       reason="Supports a consistent routine before bed.",
       description="Three small steps that tell the body the day is ending: lower the lights, quiet the phone, "
                   "and a short practice.",
       steps=["Dim the lights", "Set the phone to Do Not Disturb", "Body scan for sleep · 12 min"],
       alternatives=["wind-down", "sleep-story"], eyes_open=True, chair=True),
    _a("steady-bedtime", "Why a steady bedtime helps", "learning", 3, art="sleep", icon="menu_book",
       formats=("text",), level="All levels", reason="A short read on routines that support sleep.",
       description="How a consistent wake time and a short wind-down can support sleep, and when it is worth "
                   "talking to a professional.",
       alternatives=["sleep-basics"], eyes_open=True, chair=True),
]

SLUGS = {a["slug"] for a in ACTIVITIES}
