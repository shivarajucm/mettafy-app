"""The trend engine (blueprint §9.2–9.4): plain, deterministic code.

Everything here works on simple per-day values, so it is easy to test and
never touches the database. Trends are relative to the person's own
baseline: the median and usual range of the 28 days before the last week.
A baseline needs at least 14 days with data; until then it is "still
forming" and no comparison is made. Gaps are never filled with estimates.
"""

from __future__ import annotations

import statistics
from dataclasses import dataclass, field
from datetime import date, timedelta

from app.modules.checkins.service import sleep_hours

BASELINE_DAYS = 28  # the window the usual range is drawn from
BASELINE_MIN_DAYS = 14  # fewer days than this → "still forming"
LINE_MIN_ENTRIES = 3  # fewer check-ins than this → no line yet

METRICS = ("mood", "sleep", "stress", "energy", "practice", "checkins")
LINE_METRICS = ("mood", "sleep", "stress", "energy")
BAR_METRICS = ("practice", "checkins")
RANGES = {"week": 7, "month": 28, "quarter": 91}
HEATMAP_DAYS = {"week": 7, "month": 28, "quarter": 84}

# Three-option answers (0, 1, 2) shown on the app's 1–5 scale.
THREE_TO_FIVE = {0: 1.0, 1: 3.0, 2: 5.0}
# Chart scales (also used to rescale a compared line).
SCALE = {"mood": (1.0, 5.0), "stress": (1.0, 5.0), "energy": (1.0, 5.0), "sleep": (4.0, 9.0)}

_MONTHS = ("Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec")
_MONTHS_LONG = ("January", "February", "March", "April", "May", "June", "July", "August", "September",
                "October", "November", "December")
WEEKDAYS = ("Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun")
WEEKDAYS_LONG = ("Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday")


# ── days and labels ─────────────────────────────────────────────────────────
def short_day(d: date) -> str:
    return f"{d.day} {_MONTHS[d.month - 1]}"


def long_day(d: date) -> str:
    return f"{d.day} {_MONTHS_LONG[d.month - 1]}"


def span_text(start: date, end: date) -> str:
    return f"{long_day(start)} to {long_day(end)}"


def days_between(start: date, end: date) -> list[date]:
    return [start + timedelta(days=i) for i in range((end - start).days + 1)]


def range_window(rng: str, today: date) -> tuple[date, date]:
    return today - timedelta(days=RANGES[rng] - 1), today


def baseline_window(today: date) -> tuple[date, date]:
    """The four weeks before the last seven days."""
    end = today - timedelta(days=7)
    return end - timedelta(days=BASELINE_DAYS - 1), end


def hours_text(h: float) -> str:
    hh = int(h)
    mm = round((h - hh) * 60)
    if mm == 60:
        hh, mm = hh + 1, 0
    return f"{hh} h {mm:02d} m"


def fmt(metric: str, v: float) -> str:
    if metric == "sleep":
        return hours_text(v)
    if metric == "practice":
        return f"{round(v)} min"
    if metric == "checkins":
        return f"{v:g} days"
    return f"{v:.1f}"


# ── per-day inputs ──────────────────────────────────────────────────────────
@dataclass
class Day:
    """One day's own entries. None = not answered; never estimated."""

    mood: float | None = None
    sleep: float | None = None  # rough hours from the sleep answer
    stress: float | None = None  # 1–5
    energy: float | None = None  # 1–5
    noted: bool = False  # the person added a note (the text never leaves checkins)
    checked_in: bool = False


def day_from_checkin(c) -> Day:
    """From a checkins.models.CheckIn row (or anything with the same fields)."""
    return Day(
        mood=float(c.mood) if c.mood is not None else None,
        sleep=sleep_hours(c.sleep),
        stress=THREE_TO_FIVE.get(c.stress) if c.stress is not None else None,
        energy=THREE_TO_FIVE.get(c.energy) if c.energy is not None else None,
        noted=bool((c.note or "").strip()),
        checked_in=True,
    )


@dataclass
class Data:
    days: dict[date, Day] = field(default_factory=dict)
    practice: dict[date, int] = field(default_factory=dict)  # minutes, 0 when none

    def value(self, metric: str, d: date) -> float | None:
        if metric == "practice":
            return float(self.practice.get(d, 0))
        if metric == "checkins":
            return 1.0 if d in self.days else 0.0
        day = self.days.get(d)
        return getattr(day, metric) if day else None

    def active(self, d: date) -> bool:
        return d in self.days or self.practice.get(d, 0) > 0


# ── statistics ──────────────────────────────────────────────────────────────
def percentile(values: list[float], p: float) -> float:
    """Linear interpolation between closest ranks (same as numpy's default)."""
    xs = sorted(values)
    if not xs:
        raise ValueError("no values")
    k = (len(xs) - 1) * p
    lo = int(k)
    hi = min(lo + 1, len(xs) - 1)
    return xs[lo] + (xs[hi] - xs[lo]) * (k - lo)


def mean(values: list[float]) -> float | None:
    return statistics.fmean(values) if values else None


@dataclass
class Baseline:
    median: float | None
    low: float | None
    high: float | None
    days: int  # days with data in the window
    ready: bool
    per: str = "day"  # "day" for line metrics, "week" for practice and check-ins

    def out(self, metric: str) -> dict:
        return {
            "ready": self.ready,
            "median": round(self.median, 2) if self.median is not None else None,
            "low": round(self.low, 2) if self.low is not None else None,
            "high": round(self.high, 2) if self.high is not None else None,
            "days": self.days,
            "needed": BASELINE_MIN_DAYS,
            "per": self.per,
            "label": fmt(metric, self.median) if self.ready and self.median is not None else None,
            "progress": f"{min(self.days, BASELINE_MIN_DAYS)} of {BASELINE_MIN_DAYS} days",
        }


def line_baseline(values: list[float]) -> Baseline:
    """Median and usual range (25th–75th percentile) of the days with data."""
    n = len(values)
    if n < BASELINE_MIN_DAYS:
        return Baseline(None, None, None, n, False)
    return Baseline(statistics.median(values), percentile(values, 0.25), percentile(values, 0.75), n, True)


def weekly_baseline(weekly_totals: list[float], data_days: int) -> Baseline:
    """Per-week figure for practice minutes and check-in days."""
    if data_days < BASELINE_MIN_DAYS or not weekly_totals:
        return Baseline(None, None, None, data_days, False, per="week")
    return Baseline(statistics.median(weekly_totals), min(weekly_totals), max(weekly_totals), data_days, True,
                    per="week")


def baseline_for(metric: str, data: Data, today: date) -> Baseline:
    start, end = baseline_window(today)
    days = days_between(start, end)
    if metric in LINE_METRICS:
        return line_baseline([v for d in days if (v := data.value(metric, d)) is not None])
    weeks = [days[i:i + 7] for i in range(0, len(days), 7)]
    totals = [sum(data.value(metric, d) or 0 for d in w) for w in weeks]
    return weekly_baseline(totals, sum(1 for d in days if data.active(d)))


def data_state(total_checkins: int, total_practice_days: int, mood_baseline: Baseline) -> str:
    if total_checkins == 0 and total_practice_days == 0:
        return "empty"
    return "ready" if mood_baseline.ready else "building_baseline"


# ── series ──────────────────────────────────────────────────────────────────
def _pick_axis(labels: list[str], n: int = 5) -> list[str]:
    if len(labels) <= 7:
        return labels
    idx = sorted({round(i * (len(labels) - 1) / (n - 1)) for i in range(n)})
    return [labels[i] for i in idx]


@dataclass
class Series:
    values: list[float | None]
    point_labels: list[str]
    axis_labels: list[str]
    buckets: list[list[date]]  # the days behind each point


def series(metric: str, rng: str, data: Data, today: date) -> Series:
    """Week: one point a day. Month: daily for lines, weekly totals for bars.
    Quarter: weekly averages (lines) or totals (bars). Lines average only the
    days that have an entry; an empty bucket stays empty (None)."""
    start, end = range_window(rng, today)
    days = days_between(start, end)
    bars = metric in BAR_METRICS
    weekly = rng == "quarter" or (rng == "month" and bars)
    buckets = [days[i:i + 7] for i in range(0, len(days), 7)] if weekly else [[d] for d in days]
    values: list[float | None] = []
    for b in buckets:
        vals = [v for d in b if (v := data.value(metric, d)) is not None]
        if bars:
            values.append(float(sum(vals)))
        else:
            m = mean(vals)
            values.append(round(m, 2) if m is not None else None)
    if rng == "week":
        labels = [WEEKDAYS[b[0].weekday()] for b in buckets]
    else:
        labels = [short_day(b[-1]) for b in buckets]
    return Series(values, labels, _pick_axis(labels), buckets)


def heatmap(metric: str, rng: str, data: Data, today: date) -> list[int]:
    """Daily levels 0–4, oldest first. Check-ins: 0 or 3."""
    n = HEATMAP_DAYS[rng]
    out = []
    for d in days_between(today - timedelta(days=n - 1), today):
        if metric == "checkins":
            out.append(3 if d in data.days else 0)
        else:
            m = data.practice.get(d, 0)
            out.append(0 if m <= 0 else 1 if m <= 5 else 2 if m <= 10 else 3 if m <= 20 else 4)
    return out


# ── wording ─────────────────────────────────────────────────────────────────
_WORDS = {
    "sleep": ("shorter", "longer"),
    "practice": ("less", "more"),
    "checkins": ("fewer", "more"),
}


def comparison(metric: str, value: float | None, b: Baseline) -> str:
    """Neutral comparison with the person's own usual range."""
    if not b.ready or b.median is None:
        return "Your usual range is still forming."
    if value is None:
        return "No entries in this period to compare with your usual."
    usual = fmt(metric, b.median) + (" a week" if b.per == "week" else "")
    low, high = _WORDS.get(metric, ("lower", "higher"))
    if b.low is not None and value < b.low:
        return f"A little {low} than your usual ({usual})."
    if b.high is not None and value > b.high:
        return f"A little {high} than your usual ({usual})."
    return f"Close to your usual ({usual})."


def range_value(metric: str, rng: str, data: Data, today: date) -> float | None:
    """The figure compared with the baseline: the daily average for lines,
    the weekly average for practice and check-ins."""
    start, end = range_window(rng, today)
    days = days_between(start, end)
    if metric in LINE_METRICS:
        return mean([v for d in days if (v := data.value(metric, d)) is not None])
    return sum(data.value(metric, d) or 0 for d in days) / (len(days) / 7)


def reading(metric: str, rng: str, s: Series) -> str:
    """One plain sentence about the shape of the line. No causes."""
    present = [(i, v) for i, v in enumerate(s.values) if v is not None]
    if metric == "checkins":
        if rng == "week":
            n = int(sum(v for _, v in present))
            return f"{n} of 7 days this week. Missed days are fine."
        n = int(sum(v for _, v in present))
        total = sum(len(b) for b in s.buckets)
        return f"{n} of the last {total} days."
    if metric == "practice":
        active = [(i, v) for i, v in present if v > 0]
        if not active:
            return "No practice in this period. Skipped days never count against you."
        i, _ = max(active, key=lambda p: p[1])
        when = ("on " + WEEKDAYS_LONG[s.buckets[i][0].weekday()]) if rng == "week" else ("in the week to " + s.point_labels[i])
        return f"Practice on {len(active)} of {len(s.values)} {'days' if rng == 'week' else 'weeks'}. Most {when}."
    if len(present) < LINE_MIN_ENTRIES:
        return "Only a few entries so far. The line shows just what you entered."
    if rng == "week":
        lo = min(present, key=lambda p: p[1])
        hi = max(present, key=lambda p: p[1])
        if hi[1] - lo[1] < 0.5:
            return "Fairly steady through the week."
        name = lambda i: WEEKDAYS_LONG[s.buckets[i][0].weekday()]  # noqa: E731
        return f"Highest on {name(hi[0])}, lowest on {name(lo[0])}."
    half = len(s.values) // 2
    a = mean([v for i, v in present if i < half])
    b = mean([v for i, v in present if i >= half])
    if a is None or b is None or abs(b - a) < 0.3:
        return "Fairly steady across the period."
    low, high = _WORDS.get(metric, ("lower", "higher"))
    return f"A little {high if b > a else low} in the second half of the period than the first."


def headline(metric: str, rng: str, data: Data, today: date) -> tuple[str, str]:
    start, end = range_window(rng, today)
    days = days_between(start, end)
    caption = {"week": "this week", "month": "in 4 weeks", "quarter": "in 13 weeks"}[rng]
    if metric == "practice":
        return f"{sum(data.practice.get(d, 0) for d in days)} min", caption
    if metric == "checkins":
        return f"{sum(1 for d in days if d in data.days)} of {len(days)}", "days"
    v = mean([x for d in days if (x := data.value(metric, d)) is not None])
    return ("–" if v is None else fmt(metric, v)), "average"


def rescale(values: list[float | None], src: tuple[float, float], dst: tuple[float, float]) -> list[float | None]:
    (a, b), (c, d) = src, dst
    return [None if v is None else round(c + (v - a) / (b - a) * (d - c), 2) for v in values]
