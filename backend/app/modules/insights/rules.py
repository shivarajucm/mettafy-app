"""Insight cards: deterministic rules over the person's own entries.

Every card carries the §9.4 explainability fields: what data it used, when
it was collected, what it may mean, what it cannot tell, and a next step
(a route key the app maps to a screen). Associations are phrased as
associations, never as causes. Wording stays neutral: "your recent
check-ins suggest…", never a diagnosis.
"""

from __future__ import annotations

from datetime import date, timedelta

from .engine import WEEKDAYS_LONG, Baseline, Data, days_between, fmt, mean, span_text

SLEEP_LOW_DAYS = 3  # of the last 7
STRESS_HIGH_DAYS = 3  # of the last 7
WEEKDAY_GAP = 0.75  # mood points below the other days
WEEKDAY_MIN_ENTRIES = 3
WEEKDAY_MIN_TOTAL = 10
PRACTICE_GAP = 0.5
PRACTICE_MIN_EACH = 4
REVIEW_SLEEP_DAYS = 8  # of the last 14, below the usual range
SCREENING_REVIEW_DAYS = 30
MAX_CARDS = 4


def iso_week(d: date) -> str:
    y, w, _ = d.isocalendar()
    return f"{y}-W{w:02d}"


def _card(rule: str, key: str, metric: str, title: str, body: str, *, used: str, when: str, may: str,
          cannot: str, next_label: str, route: str) -> dict:
    return {
        "id": f"{rule}:{key}",
        "rule": rule,
        "metric": metric,
        "title": title,
        "headline_source": "rule",
        "body": body,
        "data_used": used,
        "collected_when": when,
        "may_mean": may,
        "cannot_tell": cannot,
        "next_step": {"label": next_label, "route": route},
    }


def _last(today: date, n: int) -> list[date]:
    return days_between(today - timedelta(days=n - 1), today)


def _values(data: Data, metric: str, days: list[date]) -> list[float]:
    return [v for d in days if (v := data.value(metric, d)) is not None]


# ── rules ───────────────────────────────────────────────────────────────────
def sleep_below_usual(data: Data, today: date, b: Baseline) -> dict | None:
    """Sleep below the usual range on ≥3 of the last 7 days."""
    if not b.ready or b.low is None:
        return None
    week = _last(today, 7)
    vals = _values(data, "sleep", week)
    below = sum(1 for v in vals if v < b.low)
    if below < SLEEP_LOW_DAYS:
        return None
    return _card(
        "sleep_below_usual", iso_week(today), "sleep",
        "Sleep has been a little shorter than your usual",
        f"Your recent check-ins suggest sleep has been harder this week: below your usual range on {below} "
        f"of the last 7 days, about {fmt('sleep', mean(vals))} a night against your usual "
        f"{fmt('sleep', b.median)}.",
        used=f"{len(vals)} check-in answers about sleep",
        when=f"{span_text(week[0], week[-1])}, compared with the four weeks before",
        may="Later evenings or a busier week may be leaving less time to wind down.",
        cannot="These are your own estimates, not a sleep measurement. They cannot say why sleep changed "
               "or whether anything is wrong.",
        next_label="Try the wind-down audio tonight", route="activity:wind-down",
    )


def stress_above_usual(data: Data, today: date, b: Baseline) -> dict | None:
    """Stress above the usual range on ≥3 of the last 7 days."""
    if not b.ready or b.high is None:
        return None
    week = _last(today, 7)
    vals = _values(data, "stress", week)
    above = sum(1 for v in vals if v > b.high)
    if above < STRESS_HIGH_DAYS:
        return None
    return _card(
        "stress_above_usual", iso_week(today), "stress",
        "Stress has felt higher than your usual",
        f"Your recent check-ins suggest days have felt more stressful: above your usual range on {above} of "
        f"the last 7 days.",
        used=f"{len(vals)} check-in answers about stress",
        when=f"{span_text(week[0], week[-1])}, compared with the four weeks before",
        may="This week may have asked more of you than usual.",
        cannot="It is not a clinical measure and cannot say what is behind it. A professional can help you "
               "read it in context.",
        next_label="Try a three-minute breathing reset", route="activity:breathing-reset",
    )


def mood_weekday_pattern(data: Data, today: date) -> dict | None:
    """One weekday's mood ≥0.75 below the other days over the last 28 days
    (at least 3 entries on that weekday and 10 in total)."""
    days = _last(today, 28)
    by_wd: dict[int, list[float]] = {}
    for d in days:
        v = data.value("mood", d)
        if v is not None:
            by_wd.setdefault(d.weekday(), []).append(v)
    total = sum(len(v) for v in by_wd.values())
    if total < WEEKDAY_MIN_TOTAL:
        return None
    best: tuple[float, int, float, float] | None = None
    for wd, vals in by_wd.items():
        if len(vals) < WEEKDAY_MIN_ENTRIES:
            continue
        others = [v for w, vs in by_wd.items() if w != wd for v in vs]
        if not others:
            continue
        gap = mean(others) - mean(vals)
        if gap >= WEEKDAY_GAP and (best is None or gap > best[0]):
            best = (gap, wd, mean(vals), mean(others))
    if best is None:
        return None
    _, wd, on, off = best
    name = WEEKDAYS_LONG[wd]
    n = len(by_wd[wd])
    return _card(
        "mood_weekday_pattern", f"{iso_week(today)}:{wd}", "mood",
        f"Mood tends to be lower on {name}s",
        f"Across the last four weeks you rated mood {on:.1f} on average on {name}s, against {off:.1f} on "
        f"other days.",
        used=f"{total} mood check-ins, {n} of them on a {name}",
        when=span_text(days[0], days[-1]),
        may=f"Something about {name}s may be harder. It could help to notice what tends to happen then.",
        cannot="It does not show what makes that day harder, and four weeks is a short time. Mood ratings are "
               "a snapshot of how you felt, not a clinical measure.",
        next_label=f"Plan something gentle for {name}", route="routine",
    )


def practice_mood_association(data: Data, today: date) -> dict | None:
    """Mood ≥0.5 higher on practice days than other days (each ≥4 days)."""
    days = _last(today, 28)
    on, off = [], []
    for d in days:
        v = data.value("mood", d)
        if v is None:
            continue
        (on if data.practice.get(d, 0) > 0 else off).append(v)
    if len(on) < PRACTICE_MIN_EACH or len(off) < PRACTICE_MIN_EACH:
        return None
    a, b = mean(on), mean(off)
    if a - b < PRACTICE_GAP:
        return None
    return _card(
        "practice_mood_association", iso_week(today), "practice",
        "Mood ratings were higher on days you practised",
        f"On the {len(on)} days you did a session you rated mood {a:.1f} on average, against {b:.1f} on "
        f"the {len(off)} days you did not.",
        used=f"{len(on) + len(off)} mood check-ins and your practice minutes",
        when=span_text(days[0], days[-1]),
        may="Short practices may fit well into the days that go better for you.",
        cannot="It does not show that practice improves mood. Days that are going better may also be days "
               "with more time to practise.",
        next_label="Keep a short practice in your routine", route="routine",
    )


def mood_near_usual(data: Data, today: date, b: Baseline) -> dict | None:
    """This week's mood average inside the usual range (≥3 entries)."""
    if not b.ready or b.low is None or b.high is None:
        return None
    week = _last(today, 7)
    vals = _values(data, "mood", week)
    if len(vals) < 3:
        return None
    m = mean(vals)
    if not (b.low <= m <= b.high):
        return None
    return _card(
        "mood_near_usual", iso_week(today), "mood",
        "Mood has stayed close to your usual range",
        f"This week you rated mood {m:.1f} on average. Your usual is {b.median:.1f}.",
        used=f"{len(vals)} mood check-ins",
        when=f"{span_text(week[0], week[-1])}, compared with the four weeks before",
        may="Things may have felt about as steady as usual.",
        cannot="Mood ratings are a snapshot of how you felt when you checked in. They are not a clinical "
               "measure.",
        next_label="See the mood trend", route="insight:mood",
    )


def cards(data: Data, today: date, baselines: dict[str, Baseline]) -> list[dict]:
    out = [
        sleep_below_usual(data, today, baselines["sleep"]),
        stress_above_usual(data, today, baselines["stress"]),
        mood_weekday_pattern(data, today),
        practice_mood_association(data, today),
        mood_near_usual(data, today, baselines["mood"]),
    ]
    return [c for c in out if c][:MAX_CARDS]


# ── review prompt (§9.3) ────────────────────────────────────────────────────
REVIEW_TITLE = "Want to talk it through with someone?"
REVIEW_NOTE = "A suggestion, not a diagnosis. Nothing is shared unless you choose to."


def review_from_screening(results: list, now) -> dict | None:
    """A recent screening result (newest first) that suggests talking to
    someone. Uses only the review flag, never the answers."""
    for r in results:
        if (now - r.completed_at).days >= SCREENING_REVIEW_DAYS:
            break
        if r.review_recommended:
            return {
                "id": f"review:screening:{r.id}",
                "rule": "screening_review_recommended",
                "title": REVIEW_TITLE,
                "body": "A recent screening result suggests it could help to talk things through with a "
                        "professional. A screening result, not a diagnosis.",
                "note": REVIEW_NOTE,
                "next_step": {"label": "Find a professional", "route": "care"},
            }
    return None


def review_from_sleep(data: Data, today: date, b: Baseline) -> dict | None:
    """Sleep below the usual range on ≥8 of the last 14 days."""
    if not b.ready or b.low is None:
        return None
    vals = _values(data, "sleep", _last(today, 14))
    if sum(1 for v in vals if v < b.low) < REVIEW_SLEEP_DAYS:
        return None
    return {
        "id": f"review:sleep:{iso_week(today)}",
        "rule": "sleep_below_usual_two_weeks",
        "title": REVIEW_TITLE,
        "body": "Your check-ins suggest sleep has been below your usual for most of the last two weeks. "
                "A professional can help you look at it in context.",
        "note": REVIEW_NOTE,
        "next_step": {"label": "Find a professional", "route": "care"},
    }
