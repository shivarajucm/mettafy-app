"""Assessment logic. Other modules may call `shared_results_for`,
`latest_results` and `instrument_title`."""

import uuid
from dataclasses import asdict
from datetime import date, datetime, timedelta, timezone

from sqlalchemy import delete, select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.db import utcnow
from app.modules.identity.models import Role, User

from . import guidance, registry
from .models import AssessmentResult, AssessmentSession, AssessmentShare
from .registry import BAND_LABELS, Instrument
from .scoring import ScoreResult, applicable, score

SESSION_TTL = timedelta(days=7)
REVIEW_STATUS = "screening_result_not_diagnosis"
STATUS_NOTE = "A screening result, not a diagnosis."
SUGGEST_RECENT_DAYS = 14

# Wellbeing area → focused check for a closer look.
AREA_FOLLOW_UP = {"Mood": "phq9", "Sleep": "isi", "Stress": "pss10", "Connection": "ucla3"}
# Dates in reasons are written in India time (the launch market).
DISPLAY_TZ = timezone(timedelta(hours=5, minutes=30))
_MONTHS = ("Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec")


def instrument_title(instrument_id: str) -> str:
    ins = registry.get(instrument_id)
    return ins.title if ins else instrument_id


# ── Sessions ────────────────────────────────────────────────────────────────
def answers_of(s: AssessmentSession) -> dict[int, int]:
    return {int(k): int(v) for k, v in (s.answers or {}).items()}


def skipped_of(s: AssessmentSession) -> set[int]:
    return {int(i) for i in (s.skipped or [])}


async def purge_expired(db: AsyncSession, user_id: uuid.UUID) -> None:
    """Unfinished answers are kept for 7 days."""
    await db.execute(
        delete(AssessmentSession).where(
            AssessmentSession.user_id == user_id,
            AssessmentSession.status == "in_progress",
            AssessmentSession.last_activity_at < utcnow() - SESSION_TTL,
        )
    )


async def open_sessions(db: AsyncSession, user_id: uuid.UUID) -> list[AssessmentSession]:
    await purge_expired(db, user_id)
    return list((await db.execute(
        select(AssessmentSession)
        .where(AssessmentSession.user_id == user_id, AssessmentSession.status == "in_progress")
        .order_by(AssessmentSession.last_activity_at.desc())
    )).scalars())


async def open_session_for(db: AsyncSession, user_id: uuid.UUID, instrument_id: str) -> AssessmentSession | None:
    await purge_expired(db, user_id)
    return (await db.execute(
        select(AssessmentSession).where(
            AssessmentSession.user_id == user_id,
            AssessmentSession.instrument_id == instrument_id,
            AssessmentSession.status == "in_progress",
        )
    )).scalar_one_or_none()


def session_out(s: AssessmentSession) -> dict:
    ins = registry.get(s.instrument_id)
    return {
        "id": str(s.id),
        "instrument_id": s.instrument_id,
        "instrument_version": s.instrument_version,
        "answers": {str(k): v for k, v in sorted(answers_of(s).items())},
        "skipped": sorted(skipped_of(s)),
        "position": s.position,
        "answered": len(s.answers or {}),
        "question_count": ins.count if ins else 0,
        "consents": s.consents or {},
        "safety_flag": s.safety_flag,
        "language": s.language,
        "updated_at": s.last_activity_at.isoformat(),
        "expires_at": (s.last_activity_at + SESSION_TTL).isoformat(),
    }


# ── Results ─────────────────────────────────────────────────────────────────
def build_result(user_id: uuid.UUID, ins: Instrument, answers: dict[int, int], skipped: set[int],
                 r: ScoreResult, *, session_id: uuid.UUID | None = None,
                 completed_at: datetime | None = None, language: str = "en") -> AssessmentResult:
    # Answers to questions that no longer apply (after an entry question
    # answered "No", or a daily-life question once no problem is reported)
    # are not kept.
    apply = set(applicable(ins, answers))
    answers = {i: v for i, v in answers.items() if i in apply}
    skipped = {i for i in skipped if i in apply}
    flags = []
    if r.safety_flag:
        flags.append("safety_item_endorsed")
    if r.review_recommended:
        flags.append("review_threshold_reached")
    if r.outcome == "review":
        flags.append("professional_review")
    return AssessmentResult(
        user_id=user_id,
        session_id=session_id,
        instrument_id=ins.id,
        instrument_version=ins.version,
        scoring_version=ins.scoring_version,
        interpretation_version=ins.interpretation_version,
        language=language,
        raw_responses={str(k): v for k, v in sorted(answers.items())},
        skipped_items=sorted(i for i in skipped if i not in answers),
        answered=r.answered,
        question_count=r.total,
        score=r.score,
        min_score=r.min_score,
        max_score=r.max_score,
        band=r.band,
        domains=[{"name": d.name, "band": d.band, "answered": d.answered, "mean": d.mean,
                  **({"score": d.score, "max_score": d.max_score} if d.score is not None else {})}
                 for d in r.domains],
        reported=asdict(r.reported) if r.reported else None,
        criteria=list(r.criteria),
        review_recommended=r.review_recommended,
        safety_flag=r.safety_flag,
        outcome=r.outcome,
        flags=flags,
        review_status=REVIEW_STATUS,
        completed_at=completed_at or utcnow(),
    )


def reported_of(r: AssessmentResult) -> dict | None:
    """Stored reported score; results from before it was recorded report
    their total."""
    if r.reported:
        return r.reported
    if r.score is None:
        return None
    return {"value": r.score, "min": r.min_score, "max": r.max_score, "unit": "total"}


def previous_of(rows: list[AssessmentResult]) -> dict[uuid.UUID, AssessmentResult]:
    """result id → the same person's previous result of the same check, among
    `rows` (any order)."""
    out: dict[uuid.UUID, AssessmentResult] = {}
    last: dict[str, AssessmentResult] = {}
    for r in sorted(rows, key=lambda x: x.completed_at):
        key = registry.get(r.instrument_id).id if registry.get(r.instrument_id) else r.instrument_id
        if key in last:
            out[r.id] = last[key]
        last[key] = r
    return out


async def previous_result(db: AsyncSession, r: AssessmentResult) -> AssessmentResult | None:
    return (await db.execute(
        select(AssessmentResult).where(
            AssessmentResult.user_id == r.user_id,
            AssessmentResult.instrument_id == r.instrument_id,
            AssessmentResult.completed_at < r.completed_at,
            AssessmentResult.id != r.id,
        ).order_by(AssessmentResult.completed_at.desc()).limit(1)
    )).scalar_one_or_none()


def functional_of(r: AssessmentResult) -> dict | None:
    """The answer to the unscored daily-life question, with its label."""
    ins = registry.get(r.instrument_id)
    if ins is None:
        return None
    for i, q in enumerate(ins.items):
        v = (r.raw_responses or {}).get(str(i))
        if not q.scored and v is not None:
            label = next((o.label for o in ins.options_for(i) if o.value == v), None)
            return {"value": v, "max": max(o.value for o in ins.options_for(i)), "label": label}
    return None


def result_out(r: AssessmentResult, share: AssessmentShare | None = None,
               professional: User | None = None, *, include_answers: bool = True,
               previous: AssessmentResult | None = None) -> dict:
    ins = registry.get(r.instrument_id)
    out = {
        "id": str(r.id),
        "session_id": str(r.session_id) if r.session_id else None,
        "instrument_id": ins.id if ins else r.instrument_id,
        "instrument_title": ins.title if ins else r.instrument_id,
        "instrument_code": ins.code if ins else None,
        "area": ins.area if ins else None,
        "instrument_version": r.instrument_version,
        "scoring_version": r.scoring_version,
        "interpretation_version": r.interpretation_version,
        "language": r.language,
        "completed_at": r.completed_at.isoformat(),
        "answered": r.answered,
        "question_count": r.question_count,
        "skipped": len(r.skipped_items or []),
        "complete": True,
        "score": r.score,
        "min_score": r.min_score,
        "max_score": r.max_score,
        "reported": reported_of(r),
        "functional_difficulty": functional_of(r),
        "criteria": r.criteria or [],
        "band": r.band,
        "band_label": BAND_LABELS.get(r.band) if r.band else None,
        "domains": [dict(d, band_label=BAND_LABELS.get(d["band"]) if d.get("band") else None)
                    for d in (r.domains or [])],
        "review_recommended": r.review_recommended,
        "safety_flag": r.safety_flag,
        "outcome": r.outcome,
        "flags": r.flags or [],
        "review_status": r.review_status,
        "status_note": STATUS_NOTE,
        "guidance": guidance.guidance_out(r, previous),
        "shared_with": None,
    }
    if include_answers:
        out["raw_responses"] = r.raw_responses or {}
        out["skipped_items"] = r.skipped_items or []
    if share is not None:
        out["shared_with"] = {
            "share_id": str(share.id),
            "professional_id": str(share.professional_id) if share.professional_id else None,
            "name": professional.full_name if professional else None,
            "since": share.created_at.isoformat(),
        }
    return out


async def active_shares(db: AsyncSession, result_ids: list[uuid.UUID]) -> dict[uuid.UUID, tuple]:
    """result_id → (share, professional user or None) for active shares."""
    if not result_ids:
        return {}
    rows = (await db.execute(
        select(AssessmentShare, User)
        .outerjoin(User, User.id == AssessmentShare.professional_id)
        .where(AssessmentShare.result_id.in_(result_ids), AssessmentShare.active.is_(True))
        .order_by(AssessmentShare.created_at)
    )).all()
    return {s.result_id: (s, u) for s, u in rows}


async def results_for(db: AsyncSession, user_id: uuid.UUID, area: str | None = None) -> list[AssessmentResult]:
    q = select(AssessmentResult).where(AssessmentResult.user_id == user_id)
    if area:
        ids = [i.id for i in registry.ALL if i.area == area]
        q = q.where(AssessmentResult.instrument_id.in_(ids))
    return list((await db.execute(q.order_by(AssessmentResult.completed_at.desc()))).scalars())


async def latest_results(db: AsyncSession, user_id: uuid.UUID) -> dict[str, AssessmentResult]:
    """Newest result per instrument."""
    latest: dict[str, AssessmentResult] = {}
    for r in await results_for(db, user_id):
        latest.setdefault(r.instrument_id, r)
    return latest


async def valid_professional(db: AsyncSession, professional_id: uuid.UUID) -> User | None:
    u = await db.get(User, professional_id)
    return u if u is not None and u.role == Role.professional else None


async def create_share(db: AsyncSession, result: AssessmentResult, professional_id: uuid.UUID | None,
                       source: str) -> AssessmentShare:
    """Replaces any active share of this result (one recipient at a time)."""
    for s in (await db.execute(select(AssessmentShare).where(
            AssessmentShare.result_id == result.id, AssessmentShare.active.is_(True)))).scalars():
        s.active = False
        s.revoked_at = utcnow()
    share = AssessmentShare(user_id=result.user_id, result_id=result.id, professional_id=professional_id,
                            active=True, source=source)
    db.add(share)
    await db.flush()
    return share


async def shared_results_for(db: AsyncSession, client_id: uuid.UUID,
                             professional_id: uuid.UUID) -> list[dict]:
    """Results `client_id` has actively shared with `professional_id`
    (including shares addressed to "my professional", professional_id null).
    Summary only: result, date, instrument and version — never raw answers.
    The caller (care module) checks the active sharing grant and audits the read."""
    rows = (await db.execute(
        select(AssessmentResult, AssessmentShare)
        .join(AssessmentShare, AssessmentShare.result_id == AssessmentResult.id)
        .where(
            AssessmentShare.user_id == client_id,
            AssessmentResult.user_id == client_id,
            AssessmentShare.active.is_(True),
            (AssessmentShare.professional_id == professional_id) | AssessmentShare.professional_id.is_(None),
        )
        .order_by(AssessmentResult.completed_at.desc())
    )).all()
    seen: set = set()
    out = []
    # Change is worked out only between results shared with this professional,
    # so it never reveals anything about a result that was not shared.
    prev = previous_of(list({r.id: r for r, _ in rows}.values()))
    for r, s in rows:
        if r.id in seen:
            continue
        seen.add(r.id)
        d = result_out(r, include_answers=False, previous=prev.get(r.id))
        d["shared_with"] = {"share_id": str(s.id),
                            "professional_id": str(s.professional_id) if s.professional_id else None,
                            "name": None, "since": s.created_at.isoformat()}
        out.append(d)
    return out


# ── Suggested next ──────────────────────────────────────────────────────────
def _fmt_day(d: datetime) -> str:
    d = d.astimezone(DISPLAY_TZ)
    return f"{d.day} {_MONTHS[d.month - 1]}"


def suggest_next(results: list[AssessmentResult], open_ids: set[str], now: datetime | None = None,
                 offered: set[str] | None = None) -> dict | None:
    """Deterministic rule: no wellbeing result yet → the wellbeing check
    (unless one is in progress). Otherwise the focused check for the first
    wellbeing area that stood out, unless it is in progress or was taken in
    the last 14 days. Otherwise the check whose suggested recheck is most
    overdue, when no check is in progress. Results must be newest first. `offered`: ids that may be
    suggested (release gate); None = all."""
    now = now or utcnow()
    open_ids = set(open_ids) | ({i.id for i in registry.ALL} - offered if offered is not None else set())
    wb = next((r for r in results if r.instrument_id == "wellbeing"), None)
    if wb is None:
        if "wellbeing" in open_ids:
            return None
        return {"instrument_id": "wellbeing", "rule": "no_wellbeing_result",
                "reason": "Suggested because it is the quickest way to see where to start."}
    for d in wb.domains or []:
        if d.get("band") in (None, "typical"):
            continue
        iid = AREA_FOLLOW_UP.get(d["name"])
        if iid is None or iid in open_ids:
            continue
        recent = any(r.instrument_id == iid and (now - r.completed_at).days < SUGGEST_RECENT_DAYS
                     for r in results)
        if recent:
            continue
        return {"instrument_id": iid, "rule": "wellbeing_area_stood_out", "area": d["name"],
                "since": wb.completed_at.isoformat(),
                "reason": (f"Suggested because {d['name'].lower()} stood out in your wellbeing check "
                           f"on {_fmt_day(wb.completed_at)}.")}
    if open_ids & {i.id for i in registry.ALL if offered is None or i.id in offered}:
        return None  # a check in progress comes first; the app offers to resume it
    latest: dict[str, AssessmentResult] = {}
    for r in results:
        ins = registry.get(r.instrument_id)
        if ins is not None:
            latest.setdefault(ins.id, r)
    for due in guidance.due_rechecks(latest, guidance.now_day(now)):
        iid = due["instrument_id"]
        if iid in open_ids:
            continue
        title = registry.get(iid).title.lower()
        return {"instrument_id": iid, "rule": "recheck_due", "due": due["due"].isoformat(),
                "since": due["since"].isoformat(),
                "reason": (f"Suggested because it is time to see how things have moved since your {title} "
                           f"on {_fmt_day(due['since'])}.")}
    return None


async def overview(db: AsyncSession, user_id: uuid.UUID, now: datetime | None = None,
                   offered: set[str] | None = None) -> dict:
    """Per check the person has taken: newest result, change since the one
    before, support level and when to check again."""
    rows = await results_for(db, user_id)
    prev = previous_of(rows)
    today = guidance.now_day(now)
    checks, seen = [], set()
    for r in rows:  # newest first
        ins = registry.get(r.instrument_id)
        if ins is None or ins.id in seen:
            continue
        seen.add(ins.id)
        g = guidance.guidance_out(r, prev.get(r.id))
        due_on = g["recheck_on"]
        checks.append({
            "instrument_id": ins.id, "title": ins.title, "area": ins.area, "result_id": str(r.id),
            "completed_at": r.completed_at.isoformat(), "outcome": r.outcome, "band": r.band,
            "band_label": BAND_LABELS.get(r.band) if r.band else None,
            "taken": sum(1 for x in rows if registry.get(x.instrument_id) is ins),
            "due": bool(due_on and date.fromisoformat(due_on) <= today
                        and (offered is None or ins.id in offered)),
            **{k: g[k] for k in ("support_level", "recheck_on", "change")},
        })
    levels = [c["support_level"] for c in checks]
    return {
        "checks": checks,
        "support_level": max(levels, key=guidance.SUPPORT_LEVELS.index) if levels else None,
        "guidance_version": guidance.GUIDANCE_VERSION,
        "guidance_status": guidance.GUIDANCE_STATUS,
        "note": STATUS_NOTE,
    }
