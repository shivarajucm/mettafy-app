"""Deterministic daily planner (blueprint §5.1, §5.4, §5.6).

Plain code, no model: eligible activities → hard exclusions → score →
one item per slot → fit the time budget → explain each choice. The score is
a ranking aid, never a clinical measure. Same inputs, same plan.

Inputs come from the person's profile (goals, daily minutes, comfort
preferences) and their own history (feedback, recent practice)."""

from dataclasses import dataclass, field

SLOTS = ["morning", "midday", "afternoon", "evening", "before_sleep"]


@dataclass(frozen=True)
class SlotRule:
    categories: tuple[str, ...]  # in order of fit
    lo: int  # minutes
    hi: int
    intent: str  # §5.4 design intent, used when nothing more specific applies


SLOT_RULES: dict[str, SlotRule] = {
    "morning": SlotRule(("yoga", "activation", "breathing"), 3, 10,
                        "A low-barrier start with an achievable movement option."),
    "midday": SlotRule(("breathing", "stress", "meditation"), 2, 5,
                       "A short pause that fits between tasks without disrupting work."),
    "afternoon": SlotRule(("activation", "yoga", "stress"), 5, 15,
                          "Supports routine and meaningful activity. Adjust to your mobility."),
    "evening": SlotRule(("yoga", "meditation", "stress"), 5, 15,
                        "A gentle transition out of the day."),
    "before_sleep": SlotRule(("sleep", "reflection", "meditation"), 3, 12,
                             "Supports a consistent routine before bed."),
}

# Goal → category weights and a few specific practices (§5.3 is a design
# guide, not a protocol: these only nudge the ranking).
GOALS: dict[str, dict] = {
    "sleep": {"cats": {"sleep": 3, "meditation": 1, "yoga": 1},
              "slugs": {"body-scan-sleep": 2, "wind-down-checklist": 2, "restorative-yoga": 1},
              "slots": ("evening", "before_sleep"),
              "why": "Suggested because you would like to sleep better."},
    "calm": {"cats": {"breathing": 2, "stress": 2, "meditation": 1},
             "slugs": {}, "why": "Suggested because you would like to feel calmer."},
    "stress": {"cats": {"stress": 2, "breathing": 1, "yoga": 1},
               "slugs": {"muscle-relaxation": 1}, "why": "Suggested to help you handle stress."},
    "mood": {"cats": {"activation": 3, "yoga": 1},
             "slugs": {"easy-walk": 1}, "why": "Small, achievable activity can support mood."},
    "focus": {"cats": {"stress": 2, "breathing": 1, "meditation": 1},
              "slugs": {"mindful-pause": 2}, "why": "A short reset to help you focus."},
    "habit": {"cats": {}, "slugs": {}, "short": 2, "why": "Short enough to fit into most days."},
    "connection": {"cats": {"activation": 1},
                   "slugs": {"loving-kindness": 2, "loving-kindness-hard-days": 1},
                   "why": "Suggested because you mentioned wanting more connection."},
}

# Onboarding labels and loose wording → goal keys.
_GOAL_WORDS = {
    "sleep": "sleep", "wind": "sleep", "calm": "calm", "anx": "calm", "worry": "calm",
    "stress": "stress", "pressure": "stress", "mood": "mood", "energy": "mood", "low": "mood",
    "focus": "focus", "concentrat": "focus", "habit": "habit", "routine": "habit", "consisten": "habit",
    "lonely": "connection", "connect": "connection",
}

DEFAULT_BUDGET = 45  # minutes a day when the person hasn't said


def normalise_goals(raw) -> list[str]:
    """Accepts keys ("sleep") or onboarding labels ("Sleep better")."""
    out: list[str] = []
    for g in raw or []:
        s = str(g).lower()
        key = s if s in GOALS else next((v for w, v in _GOAL_WORDS.items() if w in s), None)
        if key and key not in out:
            out.append(key)
    return out


@dataclass
class Context:
    """Everything the planner looks at for one person on one day."""

    goals: list[str] = field(default_factory=list)
    budget: int = DEFAULT_BUDGET
    prefer_chair: bool = False
    eyes_open_only: bool = False  # e.g. closed-eye practice feels uncomfortable
    suppressed: set[str] = field(default_factory=set)  # uncomfortable / made worse
    not_helpful: set[str] = field(default_factory=set)
    helpful: dict[str, int] = field(default_factory=dict)  # slug → times rated helpful
    recent: set[str] = field(default_factory=set)  # practised in the last 2 days
    yesterday: dict[str, str] = field(default_factory=dict)  # slot → slug
    # Areas that stood out in recent checks (assessment guidance), with the
    # reason shown: goal → "Suggested because sleep stood out…". Only with
    # the `trends` consent.
    screening_goals: dict[str, str] = field(default_factory=dict)

    @property
    def all_goals(self) -> list[str]:
        return self.goals + [g for g in self.screening_goals if g in GOALS and g not in self.goals]

    @classmethod
    def from_profile(cls, profile: dict | None, **history) -> "Context":
        p = profile or {}
        budget = p.get("daily_minutes") or p.get("time_budget") or DEFAULT_BUDGET
        try:
            budget = max(3, min(int(budget), 120))
        except (TypeError, ValueError):
            budget = DEFAULT_BUDGET
        access = {str(x).lower() for x in (p.get("accessibility") or [])}
        avoid = {str(x).lower() for x in (p.get("avoid") or [])}
        return cls(
            goals=normalise_goals(p.get("goals")),
            budget=budget,
            prefer_chair=bool(p.get("prefer_chair")) or "chair" in access or "mobility" in access,
            eyes_open_only=bool(p.get("eyes_open_only")) or "eyes_closed" in avoid,
            **history,
        )


@dataclass(frozen=True)
class Pick:
    slot: str
    slug: str
    minutes: int
    score: float
    reason: str


def eligible(a: dict, slot: str, ctx: Context) -> bool:
    """Hard rules (§5.6 step 2–3). Never bend these for ranking."""
    rule = SLOT_RULES[slot]
    if a["slug"] in ctx.suppressed:
        return False
    if a["category"] not in rule.categories:
        return False
    if not rule.lo <= a["minutes"] <= rule.hi:
        return False
    if a.get("intensity", "low") != "low":
        return False  # generic plans never include strenuous practice (§5.5)
    if ctx.eyes_open_only and not a.get("eyes_open"):
        return False
    return True


# Content tags that say when a practice suits the day.
_TIME_TAGS = {"morning": {"Morning"}, "evening": {"Evening"}, "before_sleep": {"Evening"}}
_WRONG_TIME = {"evening": {"Morning"}, "before_sleep": {"Morning"}, "morning": {"Evening"}}


def _goal_points(a: dict, slot: str, ctx: Context) -> tuple[float, str | None]:
    pts, best, best_goal = 0.0, 0.0, None
    for g in ctx.all_goals:
        spec = GOALS[g]
        if slot not in spec.get("slots", SLOTS):
            continue
        p = spec["cats"].get(a["category"], 0) + spec["slugs"].get(a["slug"], 0)
        if spec.get("short") and a["minutes"] <= 5:
            p += spec["short"]
        pts += p
        if p > best:
            best, best_goal = p, g
    return pts, best_goal


def score(a: dict, slot: str, ctx: Context) -> tuple[float, str]:
    """Relevance + prior helpfulness + novelty + comfort. Returns the score
    and the reason the person will read."""
    rule = SLOT_RULES[slot]
    s = 1.5 * (len(rule.categories) - rule.categories.index(a["category"]))  # slot fit: 4.5, 3, 1.5
    goal_pts, goal = _goal_points(a, slot, ctx)
    s += goal_pts
    tags = set(a.get("tags") or [])
    if tags & _TIME_TAGS.get(slot, set()):
        s += 1
    elif tags & _WRONG_TIME.get(slot, set()):
        s -= 2
    helped = ctx.helpful.get(a["slug"], 0)
    s += min(helped, 2) * 2
    if a["slug"] in ctx.not_helpful:
        s -= 3
    if ctx.yesterday.get(slot) == a["slug"]:
        s -= 2  # variety: not the same thing in the same slot two days running
    elif a["slug"] in ctx.recent:
        s -= 1
    if a.get("level") == "Beginner":
        s += 0.5
    if ctx.prefer_chair and a.get("chair_friendly"):
        s += 1.5

    if helped and a["slug"] not in ctx.not_helpful:
        reason = "You said this helped before."
    elif goal and goal_pts >= 2:
        reason = GOALS[goal]["why"] if goal in ctx.goals else ctx.screening_goals[goal]
    elif ctx.prefer_chair and a.get("chair_friendly") and a["category"] == "yoga":
        reason = "Every movement has a seated version."
    else:
        reason = a.get("reason") or rule.intent
    return s, reason


def candidates(catalog: list[dict], slot: str, ctx: Context) -> list[tuple[float, dict, str]]:
    """Ranked eligible activities for a slot: best first, ties → shorter,
    then slug, so the order is stable."""
    out = []
    for a in catalog:
        if eligible(a, slot, ctx):
            s, why = score(a, slot, ctx)
            out.append((s, a, why))
    out.sort(key=lambda x: (-x[0], x[1]["minutes"], x[1]["slug"]))
    return out


def plan_day(catalog: list[dict], ctx: Context) -> list[Pick]:
    """One activity per slot, no repeats, within the time budget."""
    ranked = {slot: candidates(catalog, slot, ctx) for slot in SLOTS}
    used: set[str] = set()
    picks: dict[str, Pick] = {}
    for slot in SLOTS:
        for s, a, why in ranked[slot]:
            if a["slug"] not in used:
                picks[slot] = Pick(slot, a["slug"], a["minutes"], s, why)
                used.add(a["slug"])
                break

    def total() -> int:
        return sum(p.minutes for p in picks.values())

    while picks and total() > ctx.budget:
        # 1) Prefer a shorter option in the slot holding the longest item.
        shrunk = False
        for p in sorted(picks.values(), key=lambda p: (-p.minutes, p.slot)):
            for s, a, why in ranked[p.slot]:
                if a["minutes"] < p.minutes and a["slug"] not in used:
                    used.discard(p.slug)
                    used.add(a["slug"])
                    picks[p.slot] = Pick(p.slot, a["slug"], a["minutes"], s, why)
                    shrunk = True
                    break
            if shrunk:
                break
        if shrunk:
            continue
        # 2) Otherwise drop the lowest-ranked slot, keeping at least one.
        if len(picks) <= 1:
            break
        worst = min(picks.values(), key=lambda p: (p.score, -p.minutes, p.slot))
        used.discard(worst.slug)
        del picks[worst.slot]

    if picks and total() > ctx.budget:
        # Very little time: the best single practice that fits, in any slot.
        fits = [(s, slot, a, why) for slot in SLOTS for s, a, why in ranked[slot] if a["minutes"] <= ctx.budget]
        if fits:
            s, slot, a, why = min(fits, key=lambda f: (-f[0], f[2]["minutes"], SLOTS.index(f[1]), f[2]["slug"]))
            picks = {slot: Pick(slot, a["slug"], a["minutes"], s, why)}

    return [picks[s] for s in SLOTS if s in picks]


def best_alternative(catalog_by_slug: dict[str, dict], current: dict, slot: str, ctx: Context,
                     exclude: set[str]) -> dict | None:
    """"Not today?" → the activity's own reviewed alternatives first (shorter
    or gentler), then anything eligible for the slot."""
    for slug in current.get("alternatives") or []:
        a = catalog_by_slug.get(slug)
        if a and slug not in ctx.suppressed and slug not in exclude:
            return a
    for _, a, _ in candidates(list(catalog_by_slug.values()), slot, ctx):
        if a["slug"] != current["slug"] and a["slug"] not in exclude and a["minutes"] <= current["minutes"]:
            return a
    return None


def minimum_slot(items: list[dict]) -> str | None:
    """Minimum viable day keeps the shortest open item (or the shortest
    overall when everything is done)."""
    if not items:
        return None
    open_ = [i for i in items if not i["done"]]
    pool = open_ or items
    return min(pool, key=lambda i: (i["minutes"], SLOTS.index(i["slot"])))["slot"]
