"""/assessment: instrument registry, resumable sessions, server-side
deterministic scoring, results history, suggestions and sharing."""

import uuid

from fastapi import APIRouter, Depends, HTTPException, Response
from sqlalchemy import select
from sqlalchemy.exc import IntegrityError
from sqlalchemy.ext.asyncio import AsyncSession

from app.ai.safety import crisis_resources
from app.core.audit import audit
from app.core.db import get_db, utcnow
from app.core.deps import admin_only, consumer_only, current_user
from app.core.i18n import language_for
from app.modules.consent.models import Purpose
from app.modules.consent.service import has_consent
from app.modules.identity.models import User
from app.modules.safety.service import record_safety_event

from . import registry, service, wording
from .models import AssessmentResult, AssessmentSession, AssessmentShare
from .schemas import AnswerIn, PositionIn, ShareIn, StartIn, instrument_out
from .scoring import ScoringError, applicable, can_skip, is_safety_response, score, validate_answer

async def _fresh_wording(db: AsyncSession = Depends(get_db)) -> None:
    await wording.refresh(db)


router = APIRouter(prefix="/assessment", tags=["assessment"], dependencies=[Depends(_fresh_wording)])

_LOCKED = "This check opens after a first conversation with a professional"
_NOT_RELEASED = "This check is not available yet"
_SHARING_OFF = ("Sharing with a professional is turned off. Agree to share to turn it on, "
                "or change it in your privacy settings.")


def _instrument(instrument_id: str) -> registry.Instrument:
    """Any known check, including one no longer offered (its sessions and
    results stay readable)."""
    ins = registry.get(instrument_id)
    if ins is None:
        raise HTTPException(404, "We could not find this check")
    return ins


def _offered(instrument_id: str) -> registry.Instrument:
    """A check people may see and start: in production its licence, approved
    wording and clinical sign-off must be in place (release gate)."""
    ins = _instrument(instrument_id)
    if not wording.offered(ins):
        raise HTTPException(404, "We could not find this check")
    return ins


def _out(ins: registry.Instrument, user: User, *, items: bool = True) -> dict:
    return instrument_out(ins, items=items, wording=wording.store().best(ins, language_for(user)))


def _safety(event_id: uuid.UUID | None = None) -> dict:
    return {"tier": 1, "resources": crisis_resources(), "event_id": str(event_id) if event_id else None}


# ── Instruments ─────────────────────────────────────────────────────────────
@router.get("/instruments")
async def list_instruments(items: bool = False, user: User = Depends(current_user)):
    """`?items=true` includes every item and option (one call for the app).
    Approved wording comes in the person's language when a validated
    translation is loaded, else in English."""
    offered = [i for i in registry.ALL if wording.offered(i)]
    return {
        "instruments": [_out(i, user, items=items) for i in offered],
        "catalogue": [i.id for i in registry.CATALOGUE if i in offered],
        "note": "Screening results are not a diagnosis.",
    }


@router.get("/admin/instruments")
async def admin_instruments(_: User = Depends(admin_only)):
    """Staff view of every check and its release status: licence, approved
    wording per language and clinical sign-off. No member data."""
    gate = wording.gate_enabled()
    store = wording.store()
    out = []
    for i in registry.ALL:
        blockers = wording.release_blockers(i)
        out.append({
            "id": i.id, "code": i.code, "title": i.title, "short_title": i.short_title, "area": i.area,
            "version": i.version, "scoring_version": i.scoring_version,
            "interpretation_version": i.interpretation_version, "language": i.language,
            "question_count": i.count, "minutes": i.minutes, "licensed": i.licensed, "locked": i.locked,
            "in_catalogue": i in registry.CATALOGUE, "review_status": i.review_status,
            "approved": i.review_status == registry.APPROVED,
            "licence": {"holder": i.licence.holder, "commercial": i.licence.commercial, "terms": i.licence.terms,
                        "cleared": i.licence.cleared, "reference": i.licence.reference},
            "wording_languages": sorted(store.languages(i.id)),
            "wording_verified": sorted(lang for lang in store.languages(i.id) if store.verified(i.id, lang)),
            "blockers": blockers, "offered": not gate or not blockers,
        })
    return {"gate_enabled": gate, "instruments": out}


@router.get("/instruments/{instrument_id}")
async def get_instrument(instrument_id: str, user: User = Depends(current_user)):
    return _out(_offered(instrument_id), user)


# ── Sessions ────────────────────────────────────────────────────────────────
async def _own_session(db: AsyncSession, user: User, session_id: uuid.UUID) -> AssessmentSession:
    await service.purge_expired(db, user.id)
    s = await db.get(AssessmentSession, session_id)
    if s is None or s.user_id != user.id or s.status != "in_progress":
        raise HTTPException(404, "This check is no longer in progress. Unfinished answers are kept for 7 days.")
    return s


def _touch(s: AssessmentSession) -> None:
    s.last_activity_at = utcnow()


@router.get("/sessions")
async def list_sessions(user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    rows = await service.open_sessions(db, user.id)
    await db.commit()
    return {"sessions": [service.session_out(s) for s in rows]}


@router.post("/sessions", status_code=201)
async def start_session(body: StartIn, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    ins = _offered(body.instrument_id)
    if ins.locked:
        raise HTTPException(403, _LOCKED)
    existing = await service.open_session_for(db, user.id, ins.id)
    if existing is not None:  # resume: one in progress per instrument
        await db.commit()
        return {"session": service.session_out(existing), "resumed": True}
    c = body.consents
    if not (c.screening_ack and c.processing):
        raise HTTPException(422, "Tick the first two boxes to continue")
    if c.share:
        if not await has_consent(db, user.id, Purpose.clinical_sharing):
            raise HTTPException(403, _SHARING_OFF)
        if body.share_with and await service.valid_professional(db, body.share_with) is None:
            raise HTTPException(404, "We could not find that professional")
    shown = wording.store().best(ins, language_for(user))
    s = AssessmentSession(
        user_id=user.id, instrument_id=ins.id, instrument_version=ins.version, status="in_progress",
        answers={}, skipped=[], position=0, language=shown.language if shown else ins.language,
        consents={"screening_ack": True, "processing": True, "share": c.share,
                  "share_with": str(body.share_with) if c.share and body.share_with else None,
                  "at": utcnow().isoformat()},
        last_activity_at=utcnow(),
    )
    db.add(s)
    try:
        await db.flush()
    except IntegrityError:  # a parallel start won the race
        await db.rollback()
        existing = await service.open_session_for(db, user.id, ins.id)
        return {"session": service.session_out(existing), "resumed": True}
    await audit(db, "assessment.started", actor_id=user.id, actor_role=user.role.value,
                target_type="assessment_session", target_id=s.id,
                meta={"instrument_id": ins.id, "share": c.share})
    await db.commit()
    return {"session": service.session_out(s), "resumed": False}


@router.get("/sessions/{session_id}")
async def get_session(session_id: uuid.UUID, user: User = Depends(consumer_only),
                      db: AsyncSession = Depends(get_db)):
    return service.session_out(await _own_session(db, user, session_id))


@router.put("/sessions/{session_id}/answers/{index}")
async def save_answer(session_id: uuid.UUID, index: int, body: AnswerIn, user: User = Depends(consumer_only),
                      db: AsyncSession = Depends(get_db)):
    s = await _own_session(db, user, session_id)
    ins = _instrument(s.instrument_id)
    try:
        validate_answer(ins, index, body.value)
    except ScoringError as e:
        raise HTTPException(422, str(e)) from None
    answers = service.answers_of(s)
    answers[index] = body.value
    s.answers = {str(k): v for k, v in answers.items()}
    s.skipped = sorted(service.skipped_of(s) - {index})
    if body.position is not None:
        s.position = min(body.position, ins.count - 1)
    _touch(s)
    safety = None
    if is_safety_response(ins, index, body.value):
        # Safety first, on this very call: record the event (never the answer
        # itself) and send the crisis resources. The result is forced to a
        # professional review.
        event_id = None
        if not s.safety_flag:
            ev = await record_safety_event(db, user_id=user.id, source="assessment", tier=1,
                                           trigger=f"{ins.id}_item{index + 1}")
            event_id = ev.id
        s.safety_flag = True
        safety = _safety(event_id)
    await db.commit()
    return {"session": service.session_out(s), "safety": safety}


@router.post("/sessions/{session_id}/skip/{index}")
async def skip_item(session_id: uuid.UUID, index: int, body: PositionIn | None = None,
                    user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    s = await _own_session(db, user, session_id)
    ins = _instrument(s.instrument_id)
    if not can_skip(ins, index):
        raise HTTPException(422, "This question cannot be skipped, because the result needs every answer")
    answers = service.answers_of(s)
    answers.pop(index, None)
    s.answers = {str(k): v for k, v in answers.items()}
    s.skipped = sorted(service.skipped_of(s) | {index})
    if body is not None:
        s.position = min(body.position, ins.count - 1)
    _touch(s)
    await db.commit()
    return {"session": service.session_out(s)}


@router.patch("/sessions/{session_id}")
async def move(session_id: uuid.UUID, body: PositionIn, user: User = Depends(consumer_only),
               db: AsyncSession = Depends(get_db)):
    s = await _own_session(db, user, session_id)
    ins = _instrument(s.instrument_id)
    s.position = min(body.position, ins.count - 1)
    _touch(s)
    await db.commit()
    return {"session": service.session_out(s)}


@router.delete("/sessions/{session_id}", status_code=204)
async def discard(session_id: uuid.UUID, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    s = await _own_session(db, user, session_id)
    await db.delete(s)
    await audit(db, "assessment.discarded", actor_id=user.id, actor_role=user.role.value,
                target_type="assessment_session", target_id=session_id,
                meta={"instrument_id": s.instrument_id})
    await db.commit()
    return Response(status_code=204)


@router.post("/sessions/{session_id}/finish", status_code=201)
async def finish(session_id: uuid.UUID, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    s = await _own_session(db, user, session_id)
    ins = _instrument(s.instrument_id)
    answers, skipped = service.answers_of(s), service.skipped_of(s)
    try:
        r = score(ins, answers, skipped, safety_flag=s.safety_flag)
    except ScoringError as e:
        raise HTTPException(422, str(e)) from None
    if not r.complete:
        # Optional questions (the daily-life question) are not counted here.
        need = [i for i in applicable(ins, answers) if ins.items[i].scored or not ins.items[i].skippable]
        got = sum(1 for i in need if i in answers or (ins.domains and i in skipped))
        raise HTTPException(409, f"You have answered {got} of {len(need)} questions. We do not show a "
                                 "result from partial answers, because it could be misleading.")
    result = service.build_result(user.id, ins, answers, skipped, r, session_id=s.id, language=s.language)
    db.add(result)
    s.status = "completed"
    _touch(s)
    await db.flush()
    await audit(db, "assessment.result_created", actor_id=user.id, actor_role=user.role.value,
                target_type="assessment_result", target_id=result.id,
                meta={"instrument_id": ins.id, "outcome": result.outcome})
    share = pro = None
    consents = s.consents or {}
    if consents.get("share") and await has_consent(db, user.id, Purpose.clinical_sharing):
        pid = uuid.UUID(consents["share_with"]) if consents.get("share_with") else None
        pro = await service.valid_professional(db, pid) if pid else None
        share = await service.create_share(db, result, pro.id if pro else None, source="intro")
        await audit(db, "assessment.result_shared", actor_id=user.id, actor_role=user.role.value,
                    target_type="assessment_result", target_id=result.id,
                    meta={"professional_id": str(pro.id) if pro else None, "source": "intro"})
    await db.commit()
    out = service.result_out(result, share, pro, previous=await service.previous_result(db, result))
    out["safety"] = _safety() if result.safety_flag else None
    return out


# ── Results ─────────────────────────────────────────────────────────────────
async def _own_result(db: AsyncSession, user: User, result_id: uuid.UUID) -> AssessmentResult:
    r = await db.get(AssessmentResult, result_id)
    if r is None or r.user_id != user.id:
        raise HTTPException(404, "We could not find this result")
    return r


@router.get("/results")
async def list_results(area: str | None = None, instrument_id: str | None = None,
                       user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    if area is not None and area not in registry.AREAS:
        raise HTTPException(422, "Unknown area")
    rows = await service.results_for(db, user.id, area)
    if instrument_id:
        ins = registry.get(instrument_id)
        rows = [r for r in rows if r.instrument_id == (ins.id if ins else instrument_id)]
    shares = await service.active_shares(db, [r.id for r in rows])
    prev = service.previous_of(rows)  # an area or check filter keeps whole check histories
    return {"results": [service.result_out(r, *shares.get(r.id, (None, None)), previous=prev.get(r.id))
                        for r in rows],
            "note": service.STATUS_NOTE}


@router.get("/results/{result_id}")
async def get_result(result_id: uuid.UUID, user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    r = await _own_result(db, user, result_id)
    shares = await service.active_shares(db, [r.id])
    return service.result_out(r, *shares.get(r.id, (None, None)), previous=await service.previous_result(db, r))


@router.delete("/results/{result_id}", status_code=204)
async def delete_result(result_id: uuid.UUID, user: User = Depends(consumer_only),
                        db: AsyncSession = Depends(get_db)):
    r = await _own_result(db, user, result_id)
    await audit(db, "assessment.result_deleted", actor_id=user.id, actor_role=user.role.value,
                target_type="assessment_result", target_id=r.id, meta={"instrument_id": r.instrument_id})
    await db.delete(r)  # shares go with it (ON DELETE CASCADE)
    await db.commit()
    return Response(status_code=204)


@router.post("/results/{result_id}/share")
async def share_result(result_id: uuid.UUID, body: ShareIn, user: User = Depends(consumer_only),
                       db: AsyncSession = Depends(get_db)):
    r = await _own_result(db, user, result_id)
    if not body.confirm:
        raise HTTPException(422, "Tick the box to agree to share this result")
    if not await has_consent(db, user.id, Purpose.clinical_sharing):
        raise HTTPException(403, _SHARING_OFF)
    pro = None
    if body.professional_id is not None:
        pro = await service.valid_professional(db, body.professional_id)
        if pro is None:
            raise HTTPException(404, "We could not find that professional")
    share = await service.create_share(db, r, pro.id if pro else None, source="result")
    await audit(db, "assessment.result_shared", actor_id=user.id, actor_role=user.role.value,
                target_type="assessment_result", target_id=r.id,
                meta={"professional_id": str(pro.id) if pro else None, "source": "result"})
    await db.commit()
    return service.result_out(r, share, pro, previous=await service.previous_result(db, r))


@router.delete("/results/{result_id}/share")
async def stop_sharing(result_id: uuid.UUID, user: User = Depends(consumer_only),
                       db: AsyncSession = Depends(get_db)):
    r = await _own_result(db, user, result_id)
    rows = (await db.execute(select(AssessmentShare).where(
        AssessmentShare.result_id == r.id, AssessmentShare.active.is_(True)))).scalars().all()
    for s in rows:
        s.active = False
        s.revoked_at = utcnow()
    if rows:
        await audit(db, "assessment.share_stopped", actor_id=user.id, actor_role=user.role.value,
                    target_type="assessment_result", target_id=r.id)
    await db.commit()
    return service.result_out(r, previous=await service.previous_result(db, r))


# ── Suggested next ──────────────────────────────────────────────────────────
@router.get("/suggested")
async def suggested(user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    results = await service.results_for(db, user.id)
    open_ids = {s.instrument_id for s in await service.open_sessions(db, user.id)}
    await db.commit()
    return {"suggestion": service.suggest_next(results, open_ids, offered=_offered_ids())}


def _offered_ids() -> set[str]:
    return {i.id for i in registry.ALL if wording.offered(i) and not i.locked}


@router.get("/overview")
async def overview(user: User = Depends(consumer_only), db: AsyncSession = Depends(get_db)):
    """Each check taken: newest result, change since the previous one,
    stepped-care support level and the suggested recheck day."""
    return await service.overview(db, user.id, offered=_offered_ids())


# ── Multimodal engine: pathways, runs, media, clinician and admin routes ────
from .admin_engine_router import router as _engine_admin  # noqa: E402
from .engine_router import router as _engine  # noqa: E402

router.include_router(_engine)
router.include_router(_engine_admin)
