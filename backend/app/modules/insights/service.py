"""Insights logic. Reads other modules only through their service.py.

Other modules may call `shared_reports_for(db, client_id, professional_id)`
(the professional workspace; the caller checks the sharing grant and audits
the read)."""

from __future__ import annotations

import asyncio
import logging
import re
import uuid
from datetime import date, timedelta

from fastapi import HTTPException
from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession

from app.ai import llm
from app.core.db import utcnow
from app.modules.checkins import service as checkins
from app.modules.consent.models import Purpose
from app.modules.consent.service import has_consent
from app.modules.identity.models import User
from app.modules.wellness import service as wellness

from . import engine as E
from . import rules
from .models import InsightDismissal, ReportShare

log = logging.getLogger("mettafy.insights")

TRENDS_403 = ("Insights need your permission to look for patterns in your check-ins. "
              "Turn on trends and insights to see them.")
SHARING_403 = ("Sharing needs your permission first. Turn on sharing with a professional "
               "to send this summary.")
LOOKBACK_DAYS = 90  # covers the quarter range and the baseline window


async def require_trends(db: AsyncSession, user: User) -> None:
    if not await has_consent(db, user.id, Purpose.trends):
        raise HTTPException(403, TRENDS_403)


# ── data ────────────────────────────────────────────────────────────────────
async def load(db: AsyncSession, user_id: uuid.UUID, today: date) -> tuple[E.Data, list]:
    """Per-day entries for the last 90 days, plus the raw check-in rows
    (kept server-side; only used for the opt-in notes section)."""
    start = today - timedelta(days=LOOKBACK_DAYS)
    rows = await checkins.in_range(db, user_id, start, today)
    practice = await wellness.practice_minutes(db, user_id, start, today)
    return E.Data(days={r.day: E.day_from_checkin(r) for r in rows}, practice=practice), rows


def baselines(data: E.Data, today: date) -> dict[str, E.Baseline]:
    return {m: E.baseline_for(m, data, today) for m in E.METRICS}


def markers(data: E.Data, s: E.Series) -> list[dict]:
    """Days with a note. Only the fact of a note, never its text."""
    out = []
    for i, bucket in enumerate(s.buckets):
        for d in bucket:
            if (day := data.days.get(d)) and day.noted:
                out.append({"index": i, "day": d.isoformat(), "label": E.short_day(d),
                            "text": "You added a note"})
    return out


def trend(metric: str, rng: str, data: E.Data, today: date, b: E.Baseline) -> dict:
    s = E.series(metric, rng, data, today)
    start, end = E.range_window(rng, today)
    head, caption = E.headline(metric, rng, data, today)
    mk = markers(data, s) if metric in E.LINE_METRICS else []
    present = [i for i, v in enumerate(s.values) if v is not None]
    if metric in E.BAR_METRICS:
        highlight = max(present, key=lambda i: s.values[i]) if present and max(s.values) > 0 else None
    else:
        highlight = mk[0]["index"] if mk else None
    days = E.days_between(start, end)
    if metric == "practice":
        entries = sum(1 for d in days if data.practice.get(d, 0) > 0)
    elif metric == "checkins":
        entries = sum(1 for d in days if d in data.days)
    else:
        entries = sum(1 for d in days if data.value(metric, d) is not None)
    value = E.range_value(metric, rng, data, today)
    return {
        "metric": metric,
        "range": rng,
        "start": start.isoformat(),
        "end": end.isoformat(),
        "period": E.span_text(start, end),
        "values": s.values,
        "point_labels": s.point_labels,
        "axis_labels": s.axis_labels,
        "average": round(value, 2) if value is not None else None,
        "headline": head,
        "headline_caption": caption,
        "baseline": b.out(metric),
        "comparison": E.comparison(metric, value, b),
        "reading": E.reading(metric, rng, s),
        "entries": entries,
        "markers": mk,
        "highlight": highlight,
    }


def summary(rng: str, data: E.Data, today: date) -> dict:
    start, end = E.range_window(rng, today)
    days = E.days_between(start, end)
    sleep = E.mean([v for d in days if (v := data.value("sleep", d)) is not None])
    mood = E.mean([v for d in days if (v := data.value("mood", d)) is not None])
    return {
        "checkin_days": sum(1 for d in days if d in data.days),
        "days": len(days),
        "practice_minutes": sum(data.practice.get(d, 0) for d in days),
        "average_sleep_hours": round(sleep, 2) if sleep is not None else None,
        "average_sleep": E.hours_text(sleep) if sleep is not None else None,
        "average_mood": round(mood, 1) if mood is not None else None,
    }


def goals(data: E.Data, today: date) -> list[dict]:
    """Two gentle weekly goals, measured from this week (Monday on)."""
    monday = today - timedelta(days=today.weekday())
    week = E.days_between(monday, today)
    checked = sum(1 for d in week if d in data.days)
    practised = sum(1 for d in week if data.practice.get(d, 0) > 0)
    return [
        {"id": "checkins_5", "title": "Check in on five days a week", "done": checked, "target": 5,
         "progress": min(1.0, checked / 5), "caption": f"{min(checked, 5)} of 5 this week"},
        {"id": "practice_3", "title": "Practise on three days a week", "done": practised, "target": 3,
         "progress": min(1.0, practised / 3), "caption": f"{min(practised, 3)} of 3 this week"},
    ]


# ── cards ───────────────────────────────────────────────────────────────────
async def dismissed(db: AsyncSession, user_id: uuid.UUID) -> set[str]:
    return set((await db.execute(
        select(InsightDismissal.card_id).where(InsightDismissal.user_id == user_id))).scalars())


async def dismiss(db: AsyncSession, user_id: uuid.UUID, card_id: str) -> None:
    if card_id not in await dismissed(db, user_id):
        db.add(InsightDismissal(user_id=user_id, card_id=card_id[:160]))


async def review_prompt(db: AsyncSession, user_id: uuid.UUID, data: E.Data, today: date,
                        b: dict[str, E.Baseline]) -> dict | None:
    try:
        from app.modules.assessment import service as assess
    except ImportError:  # module not installed
        results = []
    else:
        results = await assess.results_for(db, user_id)
    return rules.review_from_screening(results, utcnow()) or rules.review_from_sleep(data, today, b["sleep"])


# Optional warmer headline from the local model. It may only re-word the
# rule's headline: no new numbers, no causes, no clinical words, one line.
AI_TIMEOUT_S = 8
_BANNED = re.compile(
    r"\b(because|caus\w*|due to|leads? to|diagnos\w*|disorder|depress\w*|anxiety|illness|symptom\w*|"
    r"worsen\w*|always|never|should|must)\b", re.I)


def accept_warm(rule_title: str, ai: str) -> str | None:
    t = (ai or "").strip().strip('"').strip()
    if not t or "\n" in t or len(t) > 90 or len(t) < 8:
        return None
    if _BANNED.search(t):
        return None
    if set(re.findall(r"\d+(?:\.\d+)?", t)) - set(re.findall(r"\d+(?:\.\d+)?", rule_title)):
        return None
    return t


async def warm_titles(cards: list[dict]) -> None:
    async def one(c: dict) -> None:
        try:
            ai = await asyncio.wait_for(llm.chat([
                {"role": "system", "content": "Rewrite the headline warmly in plain English, at most 12 words. "
                 "Keep the meaning. Do not add facts, numbers, causes or advice. Reply with the headline only."},
                {"role": "user", "content": c["title"]},
            ], temperature=0.3, max_tokens=40), timeout=AI_TIMEOUT_S)
        except Exception:  # model down or slow: keep the rule text
            return
        if (t := accept_warm(c["title"], ai)) is not None:
            c["rule_title"], c["title"], c["headline_source"] = c["title"], t, "ai"

    await asyncio.gather(*(one(c) for c in cards))


async def cards_for(db: AsyncSession, user: User, data: E.Data, today: date, b: dict[str, E.Baseline], *,
                    warm: bool = False) -> tuple[list[dict], dict | None]:
    hidden = await dismissed(db, user.id)
    out = [c for c in rules.cards(data, today, b) if c["id"] not in hidden]
    prompt = await review_prompt(db, user.id, data, today, b)
    if prompt and prompt["id"] in hidden:
        prompt = None
    if warm and out and await has_consent(db, user.id, Purpose.ai_processing):
        await warm_titles(out)
    return out, prompt


# ── overview and detail ─────────────────────────────────────────────────────
async def overview(db: AsyncSession, user: User, rng: str, today: date, *, warm: bool = False) -> dict:
    data, _ = await load(db, user.id, today)
    total, _last = await checkins.stats(db, user.id)
    b = baselines(data, today)
    state = E.data_state(total, sum(1 for v in data.practice.values() if v > 0), b["mood"])
    cards, prompt = await cards_for(db, user, data, today, b, warm=warm)
    return {
        "range": rng,
        "today": today.isoformat(),
        "state": state,
        "checkins_total": total,
        "min_checkins_for_line": E.LINE_MIN_ENTRIES,
        "baseline_window": dict(zip(("start", "end"), (d.isoformat() for d in E.baseline_window(today)))),
        "summary": summary(rng, data, today),
        "metrics": {m: trend(m, rng, data, today, b[m]) for m in E.METRICS},
        "heatmaps": {m: E.heatmap(m, rng, data, today) for m in E.BAR_METRICS},
        "cards": cards,
        "review_prompt": prompt,
        "goals": goals(data, today),
        "note": "Built from your own check-ins and activity. Not a clinical assessment.",
    }


INFO = {
    "mood": {
        "source": "Your daily check-ins",
        "scale": "1 (very low) to 5 (very good)",
        "cannot": "Mood ratings are a snapshot of how you felt when you checked in. They are not a clinical "
                  "measure, and they cannot say why a day felt harder.",
        "related": ["loving-kindness", "easy-walk", "worry-parking"],
        "next": ("If harder days keep coming, the companion or a professional can help you look at them.",
                 "companion"),
        "compare": "sleep",
    },
    "sleep": {
        "source": "Your check-in answer about how you slept, turned into rough hours (poorly about 5 h, "
                  "lightly 6 h, okay 7 h, well 7 h 45 m)",
        "scale": "Hours, estimated from your answer",
        "cannot": "These are your own estimates, not a sleep measurement. They cannot tell whether anything "
                  "is wrong or why sleep changed.",
        "related": ["wind-down", "body-scan-sleep", "sleep-basics"],
        "next": ("A steady wind-down time is the change most people find easiest to keep.", "activity:wind-down"),
        "compare": "stress",
    },
    "stress": {
        "source": "Your check-in answer about how stressful the day felt (very little, some, quite a lot)",
        "scale": "Shown as 1 (very little), 3 (some) and 5 (quite a lot)",
        "cannot": "It does not show that one thing causes another, and it is not a clinical measure. "
                  "A professional can help you read it in context.",
        "related": ["breathing-reset", "five-senses", "worry-parking"],
        "next": ("A three-minute breathing reset fits between meetings.", "activity:breathing-reset"),
        "compare": "sleep",
    },
    "energy": {
        "source": "Your check-in answer about your energy (low, steady, high)",
        "scale": "Shown as 1 (low), 3 (steady) and 5 (high)",
        "cannot": "Energy changes with sleep, food, work and much else. It cannot point to a single cause.",
        "related": ["morning-stretch", "easy-walk", "breathing-reset"],
        "next": ("A short morning stretch is a low-effort way to start the day.", "activity:morning-stretch"),
        "compare": "sleep",
    },
    "practice": {
        "source": "Sessions you finished in Mettafy and chose to count",
        "scale": "Minutes of practice",
        "cannot": "Minutes show what you did, not how helpful it felt. Skipped days never count against you.",
        "related": ["breathing-reset", "morning-stretch", "body-scan-sleep"],
        "next": ("Small and regular tends to matter more than long sessions.", "routine"),
        "compare": None,
    },
    "checkins": {
        "source": "Days you made a check-in",
        "scale": "Days with a check-in",
        "cannot": "Missed days are fine. Trends use what is there and never fill gaps with estimates.",
        "related": [],
        "next": ("A check-in takes about ten seconds.", "checkin"),
        "compare": None,
    },
}
UNITS = {"mood": "mood, 1 to 5", "stress": "stress, 1 to 5", "energy": "energy, 1 to 5",
         "sleep": "sleep, hours"}


async def metric_detail(db: AsyncSession, user: User, metric: str, rng: str, today: date,
                        compare: str | None) -> dict:
    if metric not in E.METRICS:
        raise HTTPException(404, "There is no trend with that name")
    data, _ = await load(db, user.id, today)
    b = baselines(data, today)
    info = INFO[metric]
    out = trend(metric, rng, data, today, b[metric])

    cmp = None
    other = compare if compare is not None else info["compare"]
    if compare == "none":
        other = None
    if other is not None:
        if other not in E.LINE_METRICS or metric not in E.LINE_METRICS or other == metric:
            raise HTTPException(422, "That comparison isn't available for this trend")
        t2 = trend(other, rng, data, today, b[other])
        cmp = {
            "metric": other,
            "values": t2["values"],
            "rescaled": E.rescale(t2["values"], E.SCALE[other], E.SCALE[metric]),
            "units": {"primary": UNITS[metric], "compare": UNITS[other]},
            "note": f"The {other} line is drawn on the {metric} scale so both fit one chart. "
                    f"Read each against its own unit: {UNITS[metric]}; {UNITS[other]}.",
            "entries": t2["entries"],
            "source": INFO[other]["source"],
        }

    cat = await wellness.catalog(db)
    related = [wellness.summary(cat[s]) for s in info["related"] if s in cat]
    next_label, route = info["next"]
    used = f"{info['source']}. Scale: {info['scale']}. {out['entries']} entries."
    if cmp:
        used += f" {other.capitalize()} line: {INFO[other]['source']}."
    total, _last = await checkins.stats(db, user.id)
    out.update({
        "state": E.data_state(total, sum(1 for v in data.practice.values() if v > 0), b["mood"]),
        "checkins_total": total,
        "compare": cmp,
        "compare_options": [m for m in E.LINE_METRICS if m != metric] if metric in E.LINE_METRICS else [],
        "related": related,
        "related_slugs": [r["slug"] for r in related],
        "explain": {
            "data_used": used,
            "collected_when": f"{out['period']}. Your usual comes from "
                              f"{E.span_text(*E.baseline_window(today))}.",
            "may_mean": f"{out['reading']} {out['comparison']}",
            "cannot_tell": info["cannot"],
            "next_step": {"label": next_label, "route": route},
        },
        "source": info["source"],
        "scale": info["scale"],
    })
    return out


# ── report ──────────────────────────────────────────────────────────────────
SECTIONS = {
    "mood_stress": ("Mood and stress", True),
    "sleep": ("Sleep", True),
    "practice": ("Practice and routine", True),
    "checkins": ("Check-in consistency", True),
    "notes": ("Your check-in notes", False),
    "screenings": ("Screening results", False),
}
DEFAULT_SECTIONS = [k for k, (_, on) in SECTIONS.items() if on]
DISCLAIMER = "Self-reported data shared with consent. Not a clinical assessment."


def _period_days(period: str, today: date) -> tuple[list[date], list[date]]:
    n = E.RANGES[period]
    cur = E.days_between(today - timedelta(days=n - 1), today)
    prev = E.days_between(today - timedelta(days=2 * n - 1), today - timedelta(days=n))
    return cur, prev


def report_points(period: str, data: E.Data, today: date, b: dict[str, E.Baseline], cards: list[dict]) -> dict:
    """What went well, what is worth noticing, one suggestion. Deterministic."""
    cur, prev = _period_days(period, today)
    mins = sum(data.practice.get(d, 0) for d in cur)
    mins_prev = sum(data.practice.get(d, 0) for d in prev)
    ci = sum(1 for d in cur if d in data.days)
    ci_prev = sum(1 for d in prev if d in data.days)
    mood = E.mean([v for d in cur if (v := data.value("mood", d)) is not None])

    if mins > 0 and mins > mins_prev:
        well = f"You practised for {mins} minutes, more than the {len(cur)} days before ({mins_prev} minutes)."
    elif ci > 0 and ci >= ci_prev:
        well = f"You checked in on {ci} of {len(cur)} days, as often as or more than the period before."
    elif mood is not None and b["mood"].ready and mood >= (b["mood"].median or 0):
        well = "Mood stayed at or above your usual."
    elif ci > 0:
        well = f"You checked in {ci} times. Every entry makes the picture clearer."
    else:
        well = "Nothing logged in this period yet. A check-in takes about ten seconds."

    focus = next((c for c in cards if c["metric"] in ("sleep", "stress", "mood")), None)
    notice = focus["body"] if focus else "Nothing stood out against your usual in this period."
    metric = focus["metric"] if focus else None
    suggestion = {
        "sleep": ("Keep a fixed wind-down time on busy days",
                  "Suggested because sleep was below your usual on several days.", "activity:wind-down"),
        "stress": ("Add a three-minute breathing reset to your afternoons",
                   "Suggested because stress was above your usual on several days.", "activity:breathing-reset"),
        "mood": ("Plan something gentle for your harder days",
                 "Suggested because mood followed a pattern worth noticing.", "routine"),
    }.get(metric, ("Keep your routine as it is",
                   "Suggested because nothing stood out against your usual.", "routine"))
    return {
        "went_well": well,
        "worth_noticing": notice,
        "suggestion": {"title": suggestion[0], "body": suggestion[1], "route": suggestion[2]},
    }


def section_content(key: str, period: str, data: E.Data, rows: list, today: date, b: dict[str, E.Baseline],
                    screenings: list[dict]) -> dict:
    cur, _ = _period_days(period, today)
    start, end = cur[0], cur[-1]

    def avg(m: str) -> float | None:
        v = E.mean([x for d in cur if (x := data.value(m, d)) is not None])
        return round(v, 1) if v is not None else None

    if key == "mood_stress":
        mood, stress = avg("mood"), avg("stress")
        noted = sum(1 for d in cur if (x := data.days.get(d)) and x.noted)
        line = (f"Mood averaged {mood if mood is not None else '–'} of 5 and stress "
                f"{stress if stress is not None else '–'} of 5, self-rated.")
        if noted:
            line += f" A note was added on {noted} day{'s' if noted != 1 else ''}."
        return {"mood_average": mood, "stress_average": stress, "days_with_note": noted, "line": line,
                "mood_usual": b["mood"].out("mood"), "stress_usual": b["stress"].out("stress")}
    if key == "sleep":
        vals = [v for d in cur if (v := data.value("sleep", d)) is not None]
        m = E.mean(vals)
        bs = b["sleep"]
        below = sum(1 for v in vals if bs.ready and bs.low is not None and v < bs.low)
        line = f"Average {E.hours_text(m)} a night (estimated from check-in answers)." if m else "No sleep answers."
        if m and bs.ready:
            line += f" Usual {E.hours_text(bs.median)}; below the usual range on {below} nights."
        return {"average_hours": round(m, 2) if m else None, "nights_below_usual": below, "line": line,
                "usual": bs.out("sleep")}
    if key == "practice":
        mins = sum(data.practice.get(d, 0) for d in cur)
        days = sum(1 for d in cur if data.practice.get(d, 0) > 0)
        return {"minutes": mins, "days": days, "line": f"{mins} minutes of practice on {days} days."}
    if key == "checkins":
        n = sum(1 for d in cur if d in data.days)
        return {"days": n, "of": len(cur), "line": f"Checked in on {n} of {len(cur)} days."}
    if key == "notes":
        # Only when the person explicitly includes this section. Notes that
        # raised a safety screen stay private.
        notes = [{"day": r.day.isoformat(), "text": r.note.strip()} for r in rows
                 if start <= r.day <= end and (r.note or "").strip() and not r.safety_tier]
        return {"notes": notes, "line": f"{len(notes)} check-in notes, shown in full."}
    if key == "screenings":
        return {"results": screenings,
                "line": (f"{len(screenings)} screening result{'s' if len(screenings) != 1 else ''}. "
                         "A screening result, not a diagnosis.") if screenings else "No screening results yet."}
    raise ValueError(key)


async def _screenings(db: AsyncSession, user_id: uuid.UUID) -> list[dict]:
    try:
        from app.modules.assessment import service as assess
    except ImportError:
        return []
    out = []
    for iid, r in (await assess.latest_results(db, user_id)).items():
        out.append({"instrument": assess.instrument_title(iid), "outcome": r.outcome, "band": r.band,
                    "completed": r.completed_at.date().isoformat(), "note": assess.STATUS_NOTE})
    return out


def check_sections(sections: list[str]) -> list[str]:
    bad = [s for s in sections if s not in SECTIONS]
    if bad:
        raise HTTPException(422, "One of the chosen sections isn't available")
    chosen = [s for s in SECTIONS if s in sections]  # canonical order, no repeats
    if not chosen:
        raise HTTPException(422, "Choose at least one section to share")
    return chosen


async def report(db: AsyncSession, user: User, period: str, today: date) -> dict:
    data, rows = await load(db, user.id, today)
    b = baselines(data, today)
    cards = rules.cards(data, today, b)  # dismissing a card does not hide it from the report
    cur, _ = _period_days(period, today)
    return {
        "period": period,
        "start": cur[0].isoformat(),
        "end": cur[-1].isoformat(),
        "period_label": E.span_text(cur[0], cur[-1]),
        "summary": summary(period, data, today),
        **report_points(period, data, today, b, cards),
        "sections": [
            {"key": k, "label": label, "default": on,
             "preview": section_content(k, period, data, rows, today, b, [])["line"]
             if k not in ("notes", "screenings") else None}
            for k, (label, on) in SECTIONS.items()
        ],
        "note": "Built from your own check-ins and activity. Not a clinical assessment.",
    }


async def snapshot(db: AsyncSession, user: User, period: str, sections: list[str], today: date) -> dict:
    """What a recipient sees: only the chosen sections, fixed at share time."""
    chosen = check_sections(sections)
    data, rows = await load(db, user.id, today)
    b = baselines(data, today)
    screenings = await _screenings(db, user.id) if "screenings" in chosen else []
    cur, _ = _period_days(period, today)
    return {
        "kind": "mettafy.insights.report",
        "version": 1,
        "period": period,
        "start": cur[0].isoformat(),
        "end": cur[-1].isoformat(),
        "period_label": E.span_text(cur[0], cur[-1]),
        "first_name": user.first_name,
        "generated_at": utcnow().isoformat(),
        "sections": {k: {"label": SECTIONS[k][0]} | section_content(k, period, data, rows, today, b, screenings)
                     for k in chosen},
        "not_included": [k for k in SECTIONS if k not in chosen],
        "disclaimer": DISCLAIMER,
    }


def share_out(s: ReportShare, name: str | None = None) -> dict:
    return {
        "id": str(s.id),
        "period": s.period,
        "sections": list(s.sections or []),
        "professional_id": str(s.professional_id) if s.professional_id else None,
        "professional_name": name,
        "active": s.active,
        "created_at": s.created_at.isoformat(),
        "revoked_at": s.revoked_at.isoformat() if s.revoked_at else None,
        "period_label": (s.snapshot or {}).get("period_label"),
    }


async def shared_reports_for(db: AsyncSession, client_id: uuid.UUID, professional_id: uuid.UUID) -> list[dict]:
    """Active report snapshots `client_id` shared with `professional_id`
    (including shares addressed to "my professional"). The caller checks the
    active sharing grant and audits the read."""
    rows = (await db.execute(
        select(ReportShare).where(
            ReportShare.user_id == client_id,
            ReportShare.active.is_(True),
            (ReportShare.professional_id == professional_id) | ReportShare.professional_id.is_(None),
        ).order_by(ReportShare.created_at.desc())
    )).scalars().all()
    return [share_out(s) | {"snapshot": s.snapshot} for s in rows]


async def export_for_user(db: AsyncSession, user_id: uuid.UUID) -> dict:
    """The person's own insights data for a data export (privacy module):
    every report they shared (with its snapshot) and the cards they hid."""
    shares = (await db.execute(
        select(ReportShare).where(ReportShare.user_id == user_id).order_by(ReportShare.created_at)
    )).scalars().all()
    hidden = (await db.execute(
        select(InsightDismissal).where(InsightDismissal.user_id == user_id)
    )).scalars().all()
    return {
        "report_shares": [share_out(s) | {"snapshot": s.snapshot} for s in shares],
        "hidden_cards": [{"card_id": d.card_id, "hidden_at": d.created_at.isoformat()} for d in hidden],
    }
