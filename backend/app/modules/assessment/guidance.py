"""What a result means for the person's care over time (guidance v1.0).

Deterministic and versioned, like scoring. Kept apart from it, so that
clinical governance can change these rules without touching any score.
Every value below is a placeholder until clinical governance confirms it
(GUIDANCE_STATUS).

* Change since the last check. Where a minimal important difference is
  published, a change is called meaningful only when it reaches that size;
  smaller differences are "about the same", because scores move a little from
  week to week. Where none is published, a move to a different range counts.
* Stepped care. Each result maps to one support level (self-care, guided
  self-help, talking to a professional, a professional review, urgent support).
  The app, the daily plan and reminders all use the same level.
* When to check again. The interval follows the check's own timeframe:
  sooner when something stood out, later when all is typical. The focused
  checks are rechecked when a professional decides.
* Daily plan. An area that stood out adds a goal to the planner, with a
  reason the person can read, and only with the `trends` consent."""

from dataclasses import dataclass
from datetime import date, datetime, timedelta, timezone

from . import registry
from .registry import Instrument

GUIDANCE_VERSION = "g1.0"
GUIDANCE_STATUS = "placeholder_pending_clinical_review"

# Dates are worked out in India time (the launch market), like the rest of
# the assessment module.
DISPLAY_TZ = timezone(timedelta(hours=5, minutes=30))

# Minimal important change, in reported units.
#   PHQ-9  5 points   Löwe et al. 2004; Kroenke et al. 2001
#   GAD-7  4 points   Toussaint et al. 2020
#   ISI    6 points   Yang et al. 2009
#   WHO-5  10 points  (percentage) Topp et al. 2015
# PSS-10, BRS and UCLA-3 have no well-established value, so only a move to a
# different range counts for them. The rule-scored checks compare
# positive and negative screens.
MEANINGFUL_CHANGE: dict[str, float] = {"phq9": 5, "gad7": 4, "isi": 6, "who5": 10}

# Recheck interval in days: (when something stood out, when typical).
RECHECK_DAYS: dict[str, tuple[int, int]] = {
    "Past two weeks": (14, 28),
    "Past month": (30, 60),
    "In general": (60, 90),
}
WELLBEING_RECHECK = (14, 30)  # a closer focused check is suggested for areas that stood out

# How long a result shapes the daily plan.
PLAN_WINDOW_DAYS = 45

# Check area / wellbeing-check domain → daily-plan goal (wellness recommender).
AREA_GOAL = {
    "mood": "mood", "anxiety": "calm", "stress": "stress", "sleep": "sleep", "loneliness": "connection",
    "resilience": "stress", "wellbeing": "mood",
}
DOMAIN_GOAL = {"Mood": "mood", "Sleep": "sleep", "Stress": "stress", "Connection": "connection"}
GOAL_REASON = {
    "mood": "Suggested because mood stood out in your recent check.",
    "calm": "Suggested because worry stood out in your recent check.",
    "stress": "Suggested because stress stood out in your recent check.",
    "sleep": "Suggested because sleep stood out in your recent check.",
    "connection": "Suggested because feeling connected stood out in your recent check.",
}

_ORDER = {"typical": 0, "mild": 1, "elevated": 2}

# Stepped care, lowest to highest.
SUPPORT_LEVELS = ("self_care", "guided_self_help", "talk_to_professional", "professional_review",
                  "urgent_support")


def _ins(r) -> Instrument | None:
    return registry.get(r.instrument_id)


# ── Support level ───────────────────────────────────────────────────────────
def support_level(r) -> str:
    """Stepped-care level for a stored result."""
    if r.safety_flag:
        return "urgent_support"
    if r.outcome == "review":
        return "professional_review"
    return {"elevated": "talk_to_professional", "mild": "guided_self_help"}.get(r.band or "", "self_care")


# ── Recheck ─────────────────────────────────────────────────────────────────
def recheck_on(r) -> date | None:
    """The day a recheck is suggested, or None when a professional decides."""
    ins = _ins(r)
    if ins is None or ins.area == "focused":
        return None
    flagged = r.outcome != "typical"
    if ins.domains:
        days = WELLBEING_RECHECK[0 if flagged else 1]
    else:
        soon, later = RECHECK_DAYS.get(ins.timeframe, (30, 60))
        days = soon if flagged else later
    return r.completed_at.astimezone(DISPLAY_TZ).date() + timedelta(days=days)


# ── Change since the previous check ─────────────────────────────────────────
@dataclass
class Change:
    previous_id: str
    previous_on: str  # ISO date (India time)
    direction: str  # better | worse | same
    meaningful: bool
    basis: str  # points | range | areas
    by: float | None = None  # size of the change in reported units (points basis)
    unit: str | None = None
    threshold: float | None = None
    areas: list[dict] | None = None  # wellbeing check: per-area moves

    def out(self) -> dict:
        d = {"previous_id": self.previous_id, "previous_on": self.previous_on, "direction": self.direction,
             "meaningful": self.meaningful, "basis": self.basis}
        if self.basis == "points":
            d.update(by=self.by, unit=self.unit, threshold=self.threshold)
        if self.areas is not None:
            d["areas"] = self.areas
        return d


def _reported(r) -> dict | None:
    if r.reported:
        return r.reported
    if r.score is None:
        return None
    return {"value": r.score, "min": r.min_score, "max": r.max_score, "unit": "total"}


def _band_direction(prev: str | None, cur: str | None) -> str | None:
    if prev is None or cur is None:
        return None
    d = _ORDER[cur] - _ORDER[prev]
    return "same" if d == 0 else ("worse" if d > 0 else "better")


def compare(prev, cur) -> Change | None:
    """`cur` against the person's previous result of the same check. None
    when the two cannot be compared fairly (different checks, or a different
    scoring version that reports a different kind of score)."""
    ins = _ins(cur)
    if ins is None or _ins(prev) is not ins:
        return None
    base = {"previous_id": str(prev.id), "previous_on": prev.completed_at.astimezone(DISPLAY_TZ).date().isoformat()}

    if ins.domains:
        before = {d["name"]: d.get("band") for d in prev.domains or []}
        moves = []
        for d in cur.domains or []:
            way = _band_direction(before.get(d["name"]), d.get("band"))
            if way is not None:
                moves.append({"name": d["name"], "direction": way})
        if not moves:
            return None
        worse = any(m["direction"] == "worse" for m in moves)
        better = any(m["direction"] == "better" for m in moves)
        direction = "worse" if worse else "better" if better else "same"
        return Change(**base, direction=direction, meaningful=direction != "same", basis="areas", areas=moves)

    a, b = _reported(prev), _reported(cur)
    threshold = MEANINGFUL_CHANGE.get(ins.id)
    if threshold is not None and a and b and a["unit"] == b["unit"]:
        delta = round(float(b["value"]) - float(a["value"]), 2)
        # A higher reported score is better for WHO-5 and BRS.
        harder = -delta if ins.higher_is_better else delta
        meaningful = abs(delta) >= threshold
        direction = "same" if not meaningful else ("worse" if harder > 0 else "better")
        return Change(**base, direction=direction, meaningful=meaningful, basis="points", by=abs(delta),
                      unit=b["unit"], threshold=threshold)

    # Ranges are only comparable under the same scoring rules.
    if prev.scoring_version != cur.scoring_version:
        return None
    way = _band_direction(prev.band, cur.band)
    if way is None:
        return None
    return Change(**base, direction=way, meaningful=way != "same", basis="range")


# ── Daily plan ──────────────────────────────────────────────────────────────
def plan_goals(latest: dict[str, object], today: date) -> dict[str, str]:
    """goal → reason, from recent results that stood out (newest result per
    check). Callers check the `trends` consent first."""
    out: dict[str, str] = {}
    since = today - timedelta(days=PLAN_WINDOW_DAYS)
    ranked = sorted(latest.values(), key=lambda r: r.completed_at, reverse=True)
    for r in ranked:
        ins = _ins(r)
        if ins is None or r.completed_at.astimezone(DISPLAY_TZ).date() < since:
            continue
        if ins.domains:
            goals = [DOMAIN_GOAL.get(d["name"]) for d in r.domains or [] if d.get("band") in ("mild", "elevated")]
        elif r.band in ("mild", "elevated"):
            goals = [AREA_GOAL.get(ins.area)]
        else:
            goals = []
        for g in goals:
            if g and g not in out:
                out[g] = GOAL_REASON[g]
    return out


# ── Reminders ───────────────────────────────────────────────────────────────
def due_rechecks(latest: dict[str, object], today: date) -> list[dict]:
    """Checks whose suggested recheck day has come, oldest first."""
    due = []
    for iid, r in latest.items():
        when = recheck_on(r)
        if when is not None and when <= today:
            due.append({"instrument_id": _ins(r).id, "since": r.completed_at, "due": when})
    return sorted(due, key=lambda d: d["due"])


def guidance_out(r, previous=None) -> dict:
    """Guidance block added to a result."""
    when = recheck_on(r)
    change = compare(previous, r) if previous is not None else None
    return {
        "version": GUIDANCE_VERSION,
        "status": GUIDANCE_STATUS,
        "support_level": support_level(r),
        "recheck_on": when.isoformat() if when else None,
        "change": change.out() if change else None,
    }


def now_day(at: datetime | None = None) -> date:
    return (at or datetime.now(timezone.utc)).astimezone(DISPLAY_TZ).date()
