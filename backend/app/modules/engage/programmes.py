"""Multi-day programmes (DRAFT content, pending clinical review).

Each day pairs one practice from the wellness catalogue with a short
introduction and a reflection question, in our own words. Days unlock one
after another at the person's pace: nothing is lost by missing a day.

Release: a programme is offered in production only once clinical review
sets `review_status = APPROVED` (see `offered`). In development every
programme is offered so the content can be reviewed in the app. Content is
English; translation follows clinical approval."""

from dataclasses import dataclass

from app.core.config import settings

APPROVED = "approved"
DRAFT = "draft_pending_clinical_review"


@dataclass(frozen=True)
class Day:
    title: str
    intro: str
    activity: str  # wellness catalogue slug
    reflect: str


@dataclass(frozen=True)
class Programme:
    id: str
    title: str
    summary: str
    goal: str  # planner goal it supports (wellness recommender)
    area: str  # assessment area it fits
    minutes_a_day: str
    days: tuple[Day, ...]
    version: str = "0.1"
    review_status: str = DRAFT

    @property
    def length(self) -> int:
        return len(self.days)


SLEEP = Programme(
    id="better-sleep-7", title="Seven nights to better sleep", goal="sleep", area="sleep",
    minutes_a_day="5–15",
    summary=("A week of small, steady changes to your evenings. Each night adds one habit or practice that "
             "helps the body and mind wind down."),
    days=(
        Day("What helps sleep", "Start with how sleep works and the few habits that make the biggest difference.",
            "sleep-basics", "Which one habit would be easiest to change this week?"),
        Day("An evening that slows down", "Tonight, try a simple checklist that tells your body the day is ending.",
            "wind-down-checklist", "What usually keeps you up later than you mean to?"),
        Day("Letting the body rest", "A slow body scan in bed. If you fall asleep before it ends, that is fine.",
            "body-scan-sleep", "Where in your body did you notice tension?"),
        Day("A steady rhythm", "Waking at the same time each day helps sleep more than an early night.",
            "steady-bedtime", "What time could you wake up on most days, including weekends?"),
        Day("Slower breathing", "Longer, slower breaths are one of the quickest ways to settle before bed.",
            "slow-breathing", "How did your body feel after a few minutes?"),
        Day("Something calm to listen to", "A quiet story to give a busy mind something gentle to follow.",
            "sleep-story", "Did your thoughts slow down at any point?"),
        Day("Putting it together", "Your own wind-down: keep what helped this week and leave the rest.",
            "wind-down", "Which part of this week will you keep doing?"),
    ),
)

CALM = Programme(
    id="calm-mind-10", title="Ten days to a calmer mind", goal="calm", area="anxiety",
    minutes_a_day="3–10",
    summary=("Short daily practices for worry and nervousness: ways to settle the body, notice thoughts "
             "and come back to the present."),
    days=(
        Day("One minute", "Begin with a single minute. Calm is a skill that builds from very small practice.",
            "one-minute-reset", "What did you notice in that minute?"),
        Day("A slower breath", "Breathing out for longer than you breathe in tells your body it is safe.",
            "longer-exhale", "Did anything change in your shoulders or chest?"),
        Day("Here and now", "Use your senses to step out of worry and into the room you are in.",
            "five-senses", "Which sense helped you most?"),
        Day("Parking a worry", "Give worries a set time and place, so they do not take the whole day.",
            "worry-parking", "What did you park, and how did it feel to set it aside?"),
        Day("Steady breathing", "A slow, even rhythm you can use anywhere.", "slow-breathing",
            "Where could you use this during a normal day?"),
        Day("A mindful pause", "A short pause between tasks, to notice what you feel before moving on.",
            "mindful-pause", "What did you notice when you paused?"),
        Day("Releasing tension", "Tense and release each muscle group to feel the difference.",
            "muscle-relaxation", "Which part of your body held the most tension?"),
        Day("Eyes open", "A grounding practice you can do with your eyes open, anywhere.",
            "eyes-open-orientation", "How did looking around the room change how you felt?"),
        Day("Walking with attention", "Bring calm into movement: a slow walk, noticing each step.",
            "mindful-walking", "What did you notice on your walk?"),
        Day("Kindness to yourself", "End with kindness: worry is easier to carry when we are gentle with ourselves.",
            "loving-kindness", "What would you say to a friend who worries the way you do?"),
    ),
)

STRESS = Programme(
    id="stress-reset-5", title="Five-day stress reset", goal="stress", area="stress",
    minutes_a_day="3–12",
    summary="Five practical tools for busy days: a quick reset, releasing tension and making room to think.",
    days=(
        Day("A quick reset", "Two minutes of breathing to bring stress down a notch, whenever you need it.",
            "breathing-reset", "When in your day would a reset help most?"),
        Day("Letting go of tension", "Stress lives in the body too. Release it one muscle group at a time.",
            "muscle-relaxation", "Where did you feel the biggest difference?"),
        Day("Pausing between tasks", "A short pause helps you choose your next step instead of rushing into it.",
            "mindful-pause", "What changed after the pause?"),
        Day("Moving gently", "A few minutes of gentle movement you can do in a chair.", "chair-yoga",
            "How did your body feel afterwards?"),
        Day("Room to think", "Write worries down and give them a time, so your head has space again.",
            "worry-parking", "Which of these tools will you keep using?"),
    ),
)

ALL = (SLEEP, CALM, STRESS)
BY_ID = {p.id: p for p in ALL}


def offered(p: Programme) -> bool:
    return p.review_status == APPROVED or settings.env != "production"


def get(programme_id: str) -> Programme | None:
    return BY_ID.get(programme_id)
