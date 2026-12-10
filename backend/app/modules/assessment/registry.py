"""Versioned instrument registry (blueprint §6.3), ported from the app's
display registry. This is the source of truth for scoring.

Licensed instruments never carry their item wording here: items read
`[LICENSED ITEM TEXT]` until the approved, licensed text and validated
translation are loaded. `topic` is our own plain-language description.
Thresholds (`cuts`, `review_at`) are placeholders that clinical governance
confirms per instrument version before release.

Scoring follows each instrument's published method:
* `report` says how the official score is reported: a total, an average
  (BRS: 1–5) or a percentage (WHO-5: raw × 4).
* `method` "bands" puts the score in the neutral ranges with `cuts`;
  "pcptsd5", "mdq" and "asrs" apply the instrument's own screening rule
  (a positive screen is "elevated" and suggests a professional review).

Commercial use: every third-party instrument carries a `Licence`. Nothing
here is legal advice: `terms` records our understanding, and `cleared` is
set only once legal has confirmed the terms (or a licence is signed) and the
reference is recorded. See `release_blockers` and docs/ASSESSMENT_RELEASE.md."""

from dataclasses import dataclass
from fractions import Fraction

LICENSED_TEXT = "[LICENSED ITEM TEXT]"

# Neutral band keys and labels — never disorder names.
BANDS = ("typical", "mild", "elevated")
BAND_LABELS = {"typical": "Typical", "mild": "Somewhat elevated", "elevated": "Elevated"}

AREAS = ("wellbeing", "mood", "anxiety", "stress", "sleep", "resilience", "loneliness", "focused")


# Clinical sign-off value for `review_status`.
APPROVED = "approved"
PENDING_REVIEW = "placeholder_thresholds_pending_clinical_review"


@dataclass(frozen=True)
class Licence:
    """Rights to use an instrument commercially. `commercial` is our reading
    of the terms: "own" (our wording), "free" (no fee or permission for
    commercial use), "permission" (written permission needed) or "paid"
    (a licence fee). `cleared` is True only after legal sign-off, with the
    agreement or confirmation recorded in `reference`."""

    holder: str
    commercial: str
    terms: str
    cleared: bool = False
    reference: str = ""


OWN = Licence(holder="Mettafy", commercial="own", terms="Our own wording.", cleared=True,
              reference="Mettafy original")


@dataclass(frozen=True)
class Option:
    label: str
    value: int


@dataclass(frozen=True)
class Item:
    text: str
    topic: str | None = None
    why: str | None = None
    skippable: bool = False
    safety: bool = False  # any answer above the lowest option → safety workflow
    reverse: bool = False
    domain: str | None = None
    options: tuple[Option, ...] | None = None  # otherwise the instrument scale
    # Entry question: answering with the lowest option ends the check there
    # (PC-PTSD-5: no stressful event → the symptom questions do not apply).
    gate: bool = False
    # Rule scoring (ASRS Part A): the lowest answer that counts toward a
    # positive screen for this item.
    threshold: int | None = None
    # Not part of the score (PHQ-9 / GAD-7 closing question on daily life).
    scored: bool = True
    # Asked only when an earlier scored answer is above its lowest option
    # ("If you checked off any problems…").
    ask_if_any: bool = False


@dataclass(frozen=True)
class Instrument:
    id: str
    title: str
    area: str
    code: str
    minutes: int
    timeframe: str
    stem: str
    summary: str
    concern: str
    items: tuple[Item, ...] = ()
    scale: tuple[Option, ...] = ()
    # Inclusive upper bounds of typical / mild on the difficulty-oriented
    # score: the total, or the average when `report` is "mean" (as Fractions,
    # so band edges are exact).
    cuts: tuple[int | Fraction, int | Fraction] = (0, 0)
    higher_is_better: bool = False
    review_at: int | None = None  # difficulty score at which a professional review is suggested
    report: str = "total"  # total | mean | percent
    method: str = "bands"  # bands | subscales | pcptsd5 | mdq | asrs
    # method "subscales" (DASS-21): (area, typical up to, mild up to, review
    # at), on the published subscale score (item sum × `multiplier`).
    subscales: tuple[tuple[str, int, int, int], ...] = ()
    multiplier: int = 1
    positive_at: int | None = None  # rule methods: count needed for a positive screen
    version: str = "2026.1"
    scoring_version: str = "v1.2"
    interpretation_version: str = "v1.1"
    language: str = "en"
    licensed: bool = True
    locked: bool = False
    why: str = ""
    question_count: int | None = None
    domains: tuple[str, ...] = ()
    short_title: str | None = None
    review_status: str = PENDING_REVIEW
    licence: Licence = OWN

    @property
    def count(self) -> int:
        return self.question_count if self.question_count is not None else len(self.items)

    def options_for(self, i: int) -> tuple[Option, ...]:
        return self.items[i].options or self.scale

    @property
    def scored_items(self) -> list[int]:
        return [i for i, q in enumerate(self.items) if q.scored]

    @property
    def allows_skip(self) -> bool:
        return any(q.skippable for q in self.items)


def _o(*pairs) -> tuple[Option, ...]:
    return tuple(Option(label, value) for label, value in pairs)


FREQ4 = _o(("Not at all", 0), ("Several days", 1), ("More than half the days", 2), ("Nearly every day", 3))
OFTEN5 = _o(("Not at all", 0), ("Rarely", 1), ("Sometimes", 2), ("Often", 3), ("Most of the time", 4))
NEVER5 = _o(("Never", 0), ("Almost never", 1), ("Sometimes", 2), ("Fairly often", 3), ("Very often", 4))
SEVERITY5 = _o(("None", 0), ("Mild", 1), ("Moderate", 2), ("Severe", 3), ("Very severe", 4))
MUCH5 = _o(("Not at all", 0), ("A little", 1), ("Somewhat", 2), ("Much", 3), ("Very much", 4))
SATISFIED5 = _o(("Very satisfied", 0), ("Satisfied", 1), ("Neither", 2), ("Dissatisfied", 3),
                ("Very dissatisfied", 4))
AGREE5 = _o(("Strongly disagree", 1), ("Disagree", 2), ("Neutral", 3), ("Agree", 4), ("Strongly agree", 5))
HARDLY3 = _o(("Hardly ever", 1), ("Some of the time", 2), ("Often", 3))
YESNO = _o(("No", 0), ("Yes", 1))
DIFFICULTY4 = _o(("Not difficult at all", 0), ("Somewhat difficult", 1), ("Very difficult", 2),
                 ("Extremely difficult", 3))
PROBLEM4 = _o(("No problem", 0), ("Minor problem", 1), ("Moderate problem", 2), ("Serious problem", 3))
ASRS5 = _o(("Never", 0), ("Rarely", 1), ("Sometimes", 2), ("Often", 3), ("Very often", 4))
TIME6 = _o(("At no time", 0), ("Some of the time", 1), ("Less than half of the time", 2),
           ("More than half of the time", 3), ("Most of the time", 4), ("All of the time", 5))


def _l(topic: str, *, safety=False, reverse=False, options=None, gate=False, threshold=None) -> Item:
    return Item(text=LICENSED_TEXT, topic=topic, safety=safety, reverse=reverse, options=options, gate=gate,
                threshold=threshold)


def _daily_life() -> Item:
    """PHQ-9 / GAD-7 closing question: how much the problems get in the way
    of daily life. Not scored; asked only when a problem was reported, and
    optional. It tells the person and their professional how much the
    problems affect everyday functioning."""
    return Item(text=LICENSED_TEXT, topic="How difficult these problems have made work, home life or "
                "getting along with others", options=DIFFICULTY4, scored=False, ask_if_any=True,
                skippable=True)


# Licence records. `terms` is our current understanding, to be confirmed by
# legal before `cleared` is set; none of these is cleared yet.
_PHQ_LICENCE = Licence(
    holder="Pfizer Inc. (PHQ Screeners)", commercial="free",
    terms=("Published as free to reproduce, translate, display and distribute without permission. Confirm "
           "the current terms and attribution wording; use only official translations."))
_PSS_LICENCE = Licence(
    holder="Sheldon Cohen (Carnegie Mellon University)", commercial="permission",
    terms=("Free for academic and non-profit use. Commercial use in a paid app needs written permission "
           "or a commercial licence: confirm with the rights holder."))
_ISI_LICENCE = Licence(
    holder="Charles M. Morin (Université Laval), distributed by Mapi Research Trust", commercial="paid",
    terms=("Copyrighted. Commercial use, digital administration and each translation need a licence "
           "agreement (and usually a fee) through Mapi Research Trust / ePROVIDE."))
_BRS_LICENCE = Licence(
    holder="Bruce W. Smith (University of New Mexico)", commercial="free",
    terms=("No licence statement found in the developer's translation guide (2020). Understood to be free to "
           "use with citation. Confirm commercial use with the author (Bruce W. Smith, University of New "
           "Mexico)."))
_UCLA_LICENCE = Licence(
    holder="Hughes, Waite, Hawkley & Cacioppo (2004), from the UCLA Loneliness Scale (Russell)",
    commercial="free",
    terms=("No licence statement in the article or in the UK ONS guidance whose self-completion wording we "
           "use. Understood to be free to use with citation. Confirm commercial use."))
_WHO5_LICENCE = Licence(
    holder="World Health Organization (copyright assigned by Psychiatric Centre North Zealand in 2024)",
    commercial="permission",
    terms=("2024 edition published under CC BY-NC-SA 3.0 IGO: free for non-commercial use only. A paid app "
           "needs WHO's permission (https://www.who.int/copyright). No WHO logo and no suggestion of WHO "
           "endorsement; translations not made by WHO carry WHO's disclaimer."))
_ASRS_LICENCE = Licence(
    holder="World Health Organization / Ronald C. Kessler (Harvard Medical School)", commercial="permission",
    terms="Copyrighted by WHO. Commercial use needs permission: confirm with the rights holders.")
_PCPTSD_LICENCE = Licence(
    holder="U.S. Department of Veterans Affairs, National Center for PTSD", commercial="free",
    terms="U.S. government work, understood to be in the public domain. Confirm and cite the source.")
_DASS_LICENCE = Licence(
    holder="Lovibond & Lovibond (1995), Psychology Foundation of Australia / UNSW", commercial="free",
    terms=("Published as public domain: the questionnaire and scoring key may be copied without permission. "
           "Confirm that a paid app may present it, use the official English wording and translations listed "
           "on the DASS website, and cite the source."))
_K10_LICENCE = Licence(
    holder="Ronald C. Kessler (Harvard Medical School)", commercial="free",
    terms=("Published for free use with citation through the Harvard NCS site. Confirm commercial digital use "
           "with the rights holder; the Australian score ranges used here are from Andrews & Slade (2001)."))
_MDQ_LICENCE = Licence(
    holder="Robert M. A. Hirschfeld et al. (2000)", commercial="permission",
    terms="Copyrighted. Confirm whether commercial digital use needs permission from the rights holder.")


# ── Wellbeing check (our own wording, multi-area, every item skippable) ────
_WHY_MOOD = ("Mood sets the tone for most days. Asking about good and harder moments together gives a "
             "fairer picture than either alone.")
_WHY_SLEEP = ("Sleep affects energy, mood and concentration. Your answers help us suggest the right "
              "wind-down activities.")
_WHY_STRESS = ("Stress that does not switch off tends to show up in sleep and mood. This helps us see "
               "whether it is building up.")
_WHY_CONN = "Feeling connected to others is one of the strongest protectors of wellbeing."


def _w(text: str, domain: str, why: str, reverse=False) -> Item:
    return Item(text=text, domain=domain, why=why, reverse=reverse, skippable=True)


WELLBEING = Instrument(
    id="wellbeing", title="Wellbeing check", area="wellbeing", code="Mettafy Wellbeing",
    version="mwb-1.0", scoring_version="v1.0", interpretation_version="v1.0", licensed=False,
    minutes=5, timeframe="Past two weeks", stem="Over the last two weeks",
    summary=("A broad look at four everyday areas: mood, sleep, stress and connection. It shows which areas "
             "are going well and which might be worth some attention, with suggestions for each."),
    concern="one or more areas",
    why=("This check looks across everyday areas so your plan can focus on what matters most to you "
         "right now."),
    domains=("Mood", "Sleep", "Stress", "Connection"), scale=OFTEN5,
    items=(
        _w("How often have you felt cheerful and in good spirits?", "Mood", _WHY_MOOD, reverse=True),
        _w("How often have you felt low, flat or down?", "Mood", _WHY_MOOD),
        _w("How often have you enjoyed the things you usually like doing?", "Mood", _WHY_MOOD, reverse=True),
        _w("How often have you felt hopeful about the days ahead?", "Mood", _WHY_MOOD, reverse=True),
        _w("How often have you woken up feeling rested?", "Sleep", _WHY_SLEEP, reverse=True),
        _w("How often has it been hard to fall asleep or stay asleep?", "Sleep", _WHY_SLEEP),
        _w("How often have you felt sleepy or drained during the day?", "Sleep", _WHY_SLEEP),
        _w("How often have you kept a fairly regular bedtime?", "Sleep", _WHY_SLEEP, reverse=True),
        _w("How often have you felt on edge or unable to switch off?", "Stress", _WHY_STRESS),
        _w("How often have you felt able to handle what the day asked of you?", "Stress", _WHY_STRESS,
           reverse=True),
        _w("How often have you felt irritable or short-tempered?", "Stress", _WHY_STRESS),
        _w("How often have you had time that felt like your own?", "Stress", _WHY_STRESS, reverse=True),
        _w("How often have you felt close to the people around you?", "Connection", _WHY_CONN, reverse=True),
        _w("How often have you felt lonely or left out?", "Connection", _WHY_CONN),
        _w("How often have you had someone to talk to when you needed it?", "Connection", _WHY_CONN,
           reverse=True),
        _w("How often have you wanted to keep to yourself more than usual?", "Connection", _WHY_CONN),
    ),
)

# ── Licensed screening instruments ─────────────────────────────────────────
PHQ9 = Instrument(
    id="phq9", title="Mood check", area="mood", code="PHQ-9", minutes=3, version="2026.2",
    timeframe="Past two weeks", stem="Over the last two weeks",
    summary=("Looks at how often low mood, tiredness and loss of interest have been getting in your way. "
             "It gives you a range, with an explanation, and suggestions for what to do next."),
    concern="low mood",
    why=("These questions are part of a widely used mood screening. Together they show how much low mood "
         "has been affecting everyday life."),
    scale=FREQ4, cuts=(4, 9), review_at=15, licence=_PHQ_LICENCE,
    items=(
        _l("Interest or pleasure in doing things"),
        _l("Feeling low or without hope"),
        _l("Sleep: too little or too much"),
        _l("Tiredness or having little energy"),
        _l("Appetite: too little or too much"),
        _l("How you have been feeling about yourself"),
        _l("Concentrating on everyday things"),
        _l("Moving or speaking more slowly, or feeling restless"),
        _l("Thoughts of being better off not here, or of hurting yourself", safety=True),
        _daily_life(),
    ),
)

GAD7 = Instrument(
    id="gad7", title="Anxiety check", area="anxiety", code="GAD-7", minutes=2, version="2026.2",
    timeframe="Past two weeks", stem="Over the last two weeks",
    summary=("Looks at how often worry, nervousness and feeling on edge have been getting in your way. "
             "It gives you a range, with an explanation, and suggestions for what to do next."),
    concern="worry and nervousness",
    why=("These questions are part of a widely used anxiety screening. They show how much worry has been "
         "affecting everyday life."),
    scale=FREQ4, cuts=(4, 9), review_at=15, licence=_PHQ_LICENCE,
    items=(
        _l("Feeling nervous or on edge"),
        _l("Not being able to stop or control worrying"),
        _l("Worrying about many different things"),
        _l("Trouble relaxing"),
        _l("Feeling so restless it is hard to sit still"),
        _l("Becoming easily annoyed or irritable"),
        _l("Feeling as if something awful might happen"),
        _daily_life(),
    ),
)

PSS10 = Instrument(
    id="pss10", title="Stress check", area="stress", code="PSS-10", minutes=3,
    timeframe="Past month", stem="In the last month",
    summary=("Looks at how unpredictable, uncontrollable and overloaded life has felt lately. It measures "
             "perceived stress, not an illness."),
    concern="stress",
    why=("These questions measure how stressful life has felt to you, which is different from how much "
         "is going on."),
    scale=NEVER5, cuts=(13, 26), licence=_PSS_LICENCE,
    items=(
        _l("Being upset by something unexpected"),
        _l("Feeling unable to control important things"),
        _l("Feeling nervous and stressed"),
        _l("Feeling confident handling personal problems", reverse=True),
        _l("Feeling things were going your way", reverse=True),
        _l("Feeling unable to cope with everything"),
        _l("Being able to control irritations", reverse=True),
        _l("Feeling on top of things", reverse=True),
        _l("Being angered by things outside your control"),
        _l("Difficulties piling up too high"),
    ),
)

ISI = Instrument(
    id="isi", title="Sleep check", area="sleep", code="ISI", minutes=2,
    timeframe="Past two weeks", stem="Over the last two weeks",
    summary=("Looks at falling asleep, staying asleep, waking early and how sleep affects your days. It "
             "gives you a range and suggestions for better nights."),
    concern="sleep difficulties",
    why=("These questions are part of a widely used sleep screening. They show how much sleep has been "
         "affecting your days."),
    scale=SEVERITY5, cuts=(7, 14), review_at=22, licence=_ISI_LICENCE,
    items=(
        _l("Difficulty falling asleep"),
        _l("Difficulty staying asleep"),
        _l("Waking up too early"),
        _l("Satisfaction with your current sleep", options=SATISFIED5),
        _l("How noticeable sleep problems are to others", options=MUCH5),
        _l("Worry or distress about your sleep", options=MUCH5),
        _l("How sleep affects your day-to-day functioning", options=MUCH5),
    ),
)

BRS = Instrument(
    id="brs", title="Resilience check", area="resilience", code="BRS", minutes=2,
    timeframe="In general", stem="Thinking about yourself in general",
    summary=("Looks at how you tend to bounce back after hard times. It describes a strength you can "
             "build, not a weakness."),
    concern="bouncing back from hard times",
    why=("Knowing how you usually recover from setbacks helps us suggest practices that build on what "
         "already works."),
    # Reported as the average of the six items (1–5), as the scale defines.
    # Below 3.00 is the scale's "low resilience" range ("somewhat elevated"
    # here); 3.00 and above (normal and high) is typical. The scale has no
    # range beyond "low", so "elevated" is never used. On the difficulty
    # average (6 − average): typical ≤ 3, somewhat elevated ≤ 5 (always).
    scale=AGREE5, higher_is_better=True, report="mean", cuts=(Fraction(3), Fraction(5)),
    scoring_version="v2.0", licence=_BRS_LICENCE,
    items=(
        _l("Bouncing back quickly after hard times"),
        _l("Having a hard time getting through stressful events", reverse=True),
        _l("Recovering from a stressful event"),
        _l("Finding it hard to snap back when something bad happens", reverse=True),
        _l("Coming through difficult times"),
        _l("Taking a long time to get over setbacks", reverse=True),
    ),
)

UCLA3 = Instrument(
    id="ucla3", title="Loneliness check", area="loneliness", code="UCLA-3", minutes=1,
    timeframe="In general", stem="How often do you feel",
    summary=("Three short questions about feeling connected to others. Loneliness is common and it can "
             "change."),
    concern="feeling disconnected",
    why=("Feeling disconnected affects sleep, mood and stress. Three questions are enough to see whether "
         "it is worth attention."),
    scale=HARDLY3, cuts=(5, 6), licence=_UCLA_LICENCE,
    items=(_l("Lacking companionship"), _l("Feeling left out"), _l("Feeling isolated from others")),
)

WHO5 = Instrument(
    id="who5", title="Wellbeing index", short_title="Wellbeing index", area="wellbeing", code="WHO-5",
    minutes=1, timeframe="Past two weeks", stem="Over the last two weeks",
    summary=("Five short questions about positive wellbeing: mood, calm, energy, rest and interest. Higher "
             "answers mean better wellbeing."),
    concern="low wellbeing",
    why="This is a brief, widely used measure of positive wellbeing.",
    # Reported as a percentage (raw total × 4, 0–100). Raw 13+ (over 50%) is
    # typical; 8–12 (32–48%) is low wellbeing; 7 or less (28% or less) is
    # the range where a depression screening is advised.
    scale=TIME6, higher_is_better=True, report="percent", cuts=(12, 17), scoring_version="v1.3",
    licence=_WHO5_LICENCE,
    items=(
        _l("Feeling cheerful and in good spirits"),
        _l("Feeling calm and relaxed"),
        _l("Feeling active and vigorous"),
        _l("Waking up fresh and rested"),
        _l("Daily life filled with things that interest you"),
    ),
)

SOMETIMES4 = _o(("Did not apply to me at all", 0), ("Applied to me to some degree", 1),
                ("Applied to me a considerable degree", 2), ("Applied to me very much", 3))
TIME5 = _o(("None of the time", 1), ("A little of the time", 2), ("Some of the time", 3),
           ("Most of the time", 4), ("All of the time", 5))


def _d(topic: str, area: str) -> Item:
    return Item(text=LICENSED_TEXT, topic=topic, domain=area)


DASS21 = Instrument(
    id="dass21", title="Mood, worry and stress check", short_title="Mood, worry & stress", area="stress",
    code="DASS-21", minutes=5, timeframe="Past week", stem="Over the past week",
    summary=("Three short scales in one: low mood, worry and physical tension, and stress. Each gets its own "
             "range, so you can see which one has been weighing on you most."),
    concern="low mood, worry and stress",
    why="A widely used measure that looks at mood, worry and stress side by side.",
    # Published scoring: each subscale is the sum of its 7 items × 2 (0–42).
    # Ranges (Lovibond & Lovibond 1995): normal / mild / moderate and above.
    # Moderate or above is "elevated"; severe or above suggests a review.
    scale=SOMETIMES4, method="subscales", multiplier=2, scoring_version="v1.0", interpretation_version="v1.0",
    subscales=(("mood", 9, 13, 21), ("anxiety", 7, 9, 15), ("stress", 14, 18, 26)),
    licence=_DASS_LICENCE,
    items=(
        _d("Finding it hard to wind down", "stress"),
        _d("Noticing a dry mouth", "anxiety"),
        _d("Not being able to feel anything positive", "mood"),
        _d("Breathing difficulty without physical exertion", "anxiety"),
        _d("Finding it hard to get started on things", "mood"),
        _d("Over-reacting to situations", "stress"),
        _d("Trembling, for example in the hands", "anxiety"),
        _d("Using a lot of nervous energy", "stress"),
        _d("Worrying about situations where you might panic", "anxiety"),
        _d("Feeling there was nothing to look forward to", "mood"),
        _d("Getting agitated", "stress"),
        _d("Finding it difficult to relax", "stress"),
        _d("Feeling down-hearted and blue", "mood"),
        _d("Being intolerant of interruptions", "stress"),
        _d("Feeling close to panic", "anxiety"),
        _d("Not being able to become enthusiastic about anything", "mood"),
        _d("Feeling you were not worth much as a person", "mood"),
        _d("Feeling rather touchy", "stress"),
        _d("Being aware of your heartbeat without exertion", "anxiety"),
        _d("Feeling scared without any good reason", "anxiety"),
        _d("Feeling that life was meaningless", "mood"),
    ),
)

K10 = Instrument(
    id="k10", title="Distress check", area="stress", code="K10", minutes=3,
    timeframe="Past four weeks", stem="During the last 30 days",
    summary=("Ten questions about how often you have felt tired, nervous, hopeless, restless or low in the last "
             "month. It gives a range of how much distress you have been carrying."),
    concern="psychological distress",
    why="A widely used, brief measure of general psychological distress.",
    # Total 10–50 (Andrews & Slade 2001): 10–15 low, 16–21 moderate, 22–29
    # high, 30–50 very high. High or very high is "elevated"; very high
    # suggests a professional review.
    scale=TIME5, cuts=(15, 21), review_at=30, scoring_version="v1.0", interpretation_version="v1.0",
    licence=_K10_LICENCE,
    items=(
        _l("Feeling tired out for no good reason"),
        _l("Feeling nervous"),
        _l("Feeling so nervous that nothing could calm you down"),
        _l("Feeling hopeless"),
        _l("Feeling restless or fidgety"),
        _l("Feeling so restless you could not sit still"),
        _l("Feeling depressed"),
        _l("Feeling that everything was an effort"),
        _l("Feeling so sad that nothing could cheer you up"),
        _l("Feeling worthless"),
    ),
)

# ── Focused screenings: open after a first conversation with a professional ─
ASRS = Instrument(
    id="asrs", title="Attention check", area="focused", code="ASRS v1.1 Part A", minutes=3,
    timeframe="Past six months", stem="Over the past six months",
    summary="Looks at attention and restlessness in everyday life.",
    concern="attention", locked=True, method="asrs", positive_at=4, scale=ASRS5,
    version="2026.1", scoring_version="v1.0", licence=_ASRS_LICENCE,
    why="These questions are part of a widely used screening for attention difficulties in adults.",
    # Part A: items 1–3 count from "Sometimes", items 4–6 from "Often"; four
    # or more items in that range is a positive screen.
    items=(
        _l("Finishing the final details of a task", threshold=2),
        _l("Getting things in order when a task needs organisation", threshold=2),
        _l("Remembering appointments or obligations", threshold=2),
        _l("Putting off starting a task that needs a lot of thought", threshold=3),
        _l("Fidgeting when you have to sit for a long time", threshold=3),
        _l("Feeling overly active, as if driven by a motor", threshold=3),
    ),
)
PCPTSD5 = Instrument(
    id="pcptsd5", title="Trauma-related check", area="focused", code="PC-PTSD-5", minutes=2,
    timeframe="Past month", stem="In the past month",
    summary="Looks at how a difficult past experience may still be affecting you.",
    concern="a difficult experience", locked=True, method="pcptsd5", positive_at=3, scale=YESNO,
    version="2026.1", scoring_version="v1.0", licence=_PCPTSD_LICENCE,
    why="These questions are part of a widely used screening about the effects of very stressful events.",
    # The entry question asks whether such an event ever happened; "No" ends
    # the check. Three or more "Yes" answers to the five questions is a
    # positive screen (the usual cut-point; clinical governance confirms it).
    items=(
        _l("Ever going through a very frightening, horrible or traumatic event", gate=True),
        _l("Nightmares or unwanted thoughts about the event"),
        _l("Trying hard not to think about it, or avoiding reminders"),
        _l("Being constantly on guard, watchful or easily startled"),
        _l("Feeling numb or detached from people, activities or surroundings"),
        _l("Feeling guilty or blaming yourself or others for the event"),
    ),
)
MDQ = Instrument(
    id="mdq", title="Mood swings check", area="focused", code="MDQ", minutes=4,
    timeframe="Ever", stem="Thinking about any time in your life",
    summary="Looks at periods of unusually high energy or mood.",
    concern="mood swings", locked=True, method="mdq", positive_at=7, scale=YESNO,
    version="2026.1", scoring_version="v1.0", licence=_MDQ_LICENCE,
    why="These questions are part of a widely used screening about periods of unusually high mood or energy.",
    # Positive screen: 7 or more of the 13 "Yes", several of them in the same
    # period, and a moderate or serious problem as a result.
    items=(
        _l("Feeling so good or hyper that others thought you were not your normal self"),
        _l("Being so irritable that you shouted at people or started arguments"),
        _l("Feeling much more self-confident than usual"),
        _l("Getting much less sleep than usual and not missing it"),
        _l("Being much more talkative or speaking faster than usual"),
        _l("Thoughts racing through your head"),
        _l("Being so easily distracted that it was hard to concentrate"),
        _l("Having much more energy than usual"),
        _l("Being much more active or doing many more things than usual"),
        _l("Being much more social or outgoing than usual"),
        _l("Being much more interested in sex than usual"),
        _l("Doing things that were unusual for you, or that others found excessive or risky"),
        _l("Spending money in a way that got you or your family into trouble"),
        _l("Several of these happening during the same period of time", options=YESNO),
        _l("How much of a problem any of these caused you", options=PROBLEM4),
    ),
)

# Catalogue order in the assessment centre ("By area").
CATALOGUE = (PHQ9, GAD7, PSS10, ISI, BRS, UCLA3, WHO5, DASS21, K10)
FOCUSED = (ASRS, PCPTSD5, MDQ)
ALL = (WELLBEING, *CATALOGUE, *FOCUSED)
BY_ID = {i.id: i for i in ALL}
# Ids that were renamed; results stored under the old id were migrated.
RENAMED = {"pcl5": "pcptsd5"}


def get(instrument_id: str) -> Instrument | None:
    return BY_ID.get(RENAMED.get(instrument_id, instrument_id))



def release_blockers(ins: Instrument, attributions: dict[str, str] | None = None) -> list[str]:
    """Why a check may not be offered in production yet (empty = ready).
    `attributions`: language → credit line, for each language whose approved
    wording is loaded (see wording.py)."""
    attributions = attributions or {}
    out = []
    if not ins.licence.cleared:
        out.append("licence_not_cleared")
    if ins.licensed and "en" not in attributions:
        out.append("wording_not_loaded")
    elif ins.licensed and not attributions["en"].strip():
        out.append("attribution_missing")
    if ins.review_status != APPROVED:
        out.append("thresholds_not_approved")
    return out
