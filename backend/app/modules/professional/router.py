"""/professional: the workspace (blueprint §11.1). A professional sees only
clients in a care relationship with them, and of those only what each
client shared; every read of client data is audited."""

import uuid
from datetime import date, datetime, timedelta
from typing import Literal

from fastapi import APIRouter, Depends, HTTPException
from pydantic import BaseModel, Field
from sqlalchemy import func, select
from sqlalchemy.ext.asyncio import AsyncSession

from app.core.audit import AuditEntry, audit
from app.core.db import get_db
from app.core.deps import professional_only
from app.modules.care import service as care
from app.modules.care.models import (
    Appointment,
    AvailabilityException,
    AvailabilityRule,
    CarePlan,
    CarePlanGoal,
    CarePlanTask,
    Message,
    ProfessionalProfile,
    Relationship,
)
from app.modules.care.router import message_json
from app.modules.care.schemas import GoalIn, MessageIn, PlanPatch, TaskIn, TaskPatch
from app.modules.identity.models import User

from . import service as svc
from .models import BreakGlass, EncounterNote, NoteAddendum, ResultReview

router = APIRouter(prefix="/professional", tags=["professional"])


def _id(s: str) -> uuid.UUID:
    try:
        return uuid.UUID(s)
    except ValueError:
        raise HTTPException(404, "We couldn't find that") from None


async def _profile(db: AsyncSession, pro: User) -> ProfessionalProfile:
    p = await care.profile_of(db, pro.id)
    if p is None:
        raise HTTPException(409, "Finish your professional profile first")
    return p


def _audit_meta(record: str, **kw) -> dict:
    return {"record": record, **kw}


# ── Me, overview ───────────────────────────────────────────────────────────


@router.get("/me")
async def me(pro: User = Depends(professional_only), db: AsyncSession = Depends(get_db)):
    return care.profile_json(await _profile(db, pro), pro)


@router.get("/overview")
async def overview(pro: User = Depends(professional_only), db: AsyncSession = Depends(get_db)):
    at = care.now()
    today = care.ist(at).date()
    appts = await care.appointments_between(db, pro.id)
    todays = [a for a in appts if care.ist(a.start).date() == today and a.status != "cancelled"]
    week = [a for a in appts if at <= a.start < at + timedelta(days=7) and a.status == "upcoming"]
    clients = await svc.my_clients(db, pro)
    unread = await db.scalar(
        select(func.count()).select_from(Message).join(Relationship, Relationship.id == Message.relationship_id)
        .where(Relationship.professional_id == pro.id, Message.from_professional.is_(False), Message.read_at.is_(None))
    )
    drafts = await db.scalar(select(func.count()).select_from(EncounterNote).where(
        EncounterNote.professional_id == pro.id, EncounterNote.status == "draft"))
    expiring = 0
    shared_changed = 0
    for u, r in clients:
        acc = await care.access_for(db, pro.id, u.id)
        expiring += acc.state == "expiring"
        changed = acc.changed_at or acc.granted_at
        shared_changed += bool(acc.can_see and changed and (r.pro_viewed_at is None or changed > r.pro_viewed_at))
    return {
        "counts": {
            "appointments_today": len(todays),
            "appointments_week": len(week),
            "clients": len(clients),
            "unread_messages": unread or 0,
            "draft_notes": drafts or 0,
            "sharing_expiring": expiring,
            "shared_updates": shared_changed,
        },
        "today": [await _pro_appt(db, a) for a in todays],
    }


# ── Clients ────────────────────────────────────────────────────────────────


@router.get("/clients")
async def clients(pro: User = Depends(professional_only), db: AsyncSession = Depends(get_db)):
    out = []
    for u, r in await svc.my_clients(db, pro):
        acc = await care.access_for(db, pro.id, u.id)
        appts = await care.appointments_between(db, pro.id, u.id)
        out.append(await svc.client_summary(db, pro, u, r, acc, appts))
    await audit(db, "clinical.client_list.viewed", actor_id=pro.id, actor_role="professional",
                meta=_audit_meta("client_list"))
    await db.commit()
    return out


async def _notes_for(db, pro_id, client_id=None) -> list[EncounterNote]:
    q = select(EncounterNote).where(EncounterNote.professional_id == pro_id)
    if client_id:
        q = q.where(EncounterNote.client_id == client_id)
    return list((await db.execute(q.order_by(EncounterNote.at.desc()))).scalars().all())


@router.get("/clients/{client_id}")
async def client_profile(client_id: str, pro: User = Depends(professional_only),
                         db: AsyncSession = Depends(get_db)):
    """Basics, own notes/plan/messages always; shared sections only as
    granted (and gone when sharing is paused or ended)."""
    ctx = await svc.load_client(db, pro, _id(client_id))
    appts = await care.appointments_between(db, pro.id, ctx.client.id)
    out = await svc.client_summary(db, pro, ctx.client, ctx.rel, ctx.access, appts)
    shared = await svc.shared_sections(db, pro, ctx) if ctx.can_see else {}
    plan = await care.plan_for(db, pro.id, ctx.client.id)
    notes = await _notes_for(db, pro.id, ctx.client.id)
    at = care.now()
    timeline = []
    for a in appts:
        st = care.display_status(a, at)
        if st in ("completed", "no_show", "cancelled") or a.start <= at:
            timeline.append({"source": "user_reported", "title": {
                "completed": "Consultation", "no_show": "Did not attend", "cancelled": "Consultation cancelled",
            }.get(st, "Consultation"), "when": care.iso(a.start), "body": ""})
    for n in notes:
        if n.status == "signed":
            timeline.append({"source": "clinician_observed", "title": "Session note", "when": care.iso(n.signed_at),
                             "body": f"Signed by {pro.full_name}."})
    for r in shared.get("screening_results", []):
        title = r.get("instrument_title") or r.get("instrument") or "Screening result"
        if r.get("band_label"):
            title = f"{title}: {r['band_label']}"
        when = r.get("completed_at") or r.get("date") or ""
        if when:
            when = care.iso(datetime.fromisoformat(str(when)))
        timeline.append({"source": "validated_score", "title": str(title), "when": when,
                         "body": "A screening result, not a diagnosis."})
    if ctx.access.state in ("paused", "ended") and ctx.access.changed_at:
        timeline.append({"source": "user_reported", "title": f"Sharing {ctx.access.state}",
                         "when": care.iso(ctx.access.changed_at), "body": svc.no_access_message(ctx)})
    timeline.sort(key=lambda e: e["when"] or "", reverse=True)
    ctx.rel.pro_viewed_at = care.now()
    await svc.audit_read(db, pro, ctx.client.id, "client_profile", emergency=ctx.emergency is not None)
    await db.commit()
    return out | {
        "access": {
            "can_see": ctx.can_see,
            "message": None if ctx.can_see else svc.no_access_message(ctx),
            "emergency_until": care.iso(ctx.emergency.expires_at) if ctx.emergency else None,
        },
        "shared": shared,
        "appointments": [await _pro_appt(db, a) for a in appts],
        "notes": [await _note_json(db, n) for n in notes],
        "care_plan": await care.plan_json(db, plan, for_client=False) if plan else None,
        "timeline": timeline,
    }


@router.get("/clients/{client_id}/shared")
async def client_shared(client_id: str, pro: User = Depends(professional_only), db: AsyncSession = Depends(get_db)):
    """Only what the client shared. 403 without an active grant."""
    ctx = await svc.load_client(db, pro, _id(client_id))
    svc.require_shared(ctx)
    out = await svc.shared_sections(db, pro, ctx)
    await db.commit()
    return {"categories": ctx.categories, "sections": out, "emergency": ctx.emergency is not None}


@router.get("/clients/{client_id}/results")
async def client_results(client_id: str, pro: User = Depends(professional_only), db: AsyncSession = Depends(get_db)):
    ctx = await svc.load_client(db, pro, _id(client_id))
    svc.require_shared(ctx, "screening_results")
    rows = await svc.shared_results(db, pro.id, ctx.client.id)
    await svc.audit_read(db, pro, ctx.client.id, "screening_results", emergency=ctx.emergency is not None)
    await db.commit()
    return rows


@router.get("/clients/{client_id}/reports")
async def client_reports(client_id: str, pro: User = Depends(professional_only), db: AsyncSession = Depends(get_db)):
    """Insight reports the client shared. Needs the trends category."""
    ctx = await svc.load_client(db, pro, _id(client_id))
    svc.require_shared(ctx, "trends")
    rows = await svc.shared_reports(db, pro.id, ctx.client.id)
    await svc.audit_read(db, pro, ctx.client.id, "trends", emergency=ctx.emergency is not None)
    await db.commit()
    return rows


@router.get("/results")
async def all_results(pro: User = Depends(professional_only), db: AsyncSession = Depends(get_db)):
    """Shared screening results across your caseload — only clients who
    currently share them. Each client's read is audited."""
    out = []
    for u, _ in await svc.my_clients(db, pro):
        ctx = await svc.load_client(db, pro, u.id)
        if "screening_results" not in ctx.categories:
            continue
        rows = await svc.shared_results(db, pro.id, u.id)
        if rows:
            await svc.audit_read(db, pro, u.id, "screening_results", emergency=ctx.emergency is not None)
        out += [r | {"client_id": str(u.id)} for r in rows]
    await db.commit()
    return out


class ReviewIn(BaseModel):
    client_id: str
    status: Literal["needs_review", "reviewed", "discussed"]


@router.put("/results/{result_id}/review")
async def review_result(result_id: str, body: ReviewIn, pro: User = Depends(professional_only),
                        db: AsyncSession = Depends(get_db)):
    ctx = await svc.load_client(db, pro, _id(body.client_id))
    svc.require_shared(ctx, "screening_results")
    r = await db.scalar(select(ResultReview).where(ResultReview.professional_id == pro.id,
                                                   ResultReview.result_id == result_id))
    if r is None:
        r = ResultReview(professional_id=pro.id, result_id=result_id[:80])
        db.add(r)
    r.status = body.status
    await audit(db, "clinical.result.reviewed", actor_id=pro.id, actor_role="professional",
                target_type="client", target_id=ctx.client.id, meta=_audit_meta("screening_results", status=body.status))
    await db.commit()
    return {"id": result_id, "review": r.status}


class BreakGlassIn(BaseModel):
    reason: str = Field(default="", max_length=2000)


@router.post("/clients/{client_id}/break-glass", status_code=201)
async def break_glass(client_id: str, body: BreakGlassIn, pro: User = Depends(professional_only),
                      db: AsyncSession = Depends(get_db)):
    """Emergency access for a client in your care, for 60 minutes. The
    written reason is mandatory; the access is flagged for review."""
    reason = body.reason.strip()
    if len(reason) < 20:
        raise HTTPException(422, "Write why you need emergency access (at least 20 characters). "
                                 "It is recorded and reviewed by clinical governance.")
    ctx = await svc.load_client(db, pro, _id(client_id))
    bg = BreakGlass(professional_id=pro.id, client_id=ctx.client.id, reason=reason,
                    expires_at=care.now() + timedelta(minutes=svc.BREAK_GLASS_MINUTES))
    db.add(bg)
    await db.flush()
    await audit(db, "clinical.break_glass", actor_id=pro.id, actor_role="professional",
                target_type="break_glass", target_id=bg.id,
                meta={"client": str(ctx.client.id), "flagged": True, "minutes": svc.BREAK_GLASS_MINUTES})
    await db.commit()
    return {"id": str(bg.id), "expires_at": care.iso(bg.expires_at), "flagged": True}


# ── Appointments ───────────────────────────────────────────────────────────


async def _pro_appt(db: AsyncSession, a: Appointment) -> dict:
    u = await db.get(User, a.client_id)
    return care.appointment_core(a, care.now()) | {
        "client_id": str(a.client_id),
        "client_name": u.full_name if u else "",
        "client_note": a.note or None,
    }


@router.get("/appointments")
async def appointments(start: date | None = None, end: date | None = None,
                       pro: User = Depends(professional_only), db: AsyncSession = Depends(get_db)):
    rows = await care.appointments_between(db, pro.id)
    at = care.now()
    out = []
    for a in rows:
        if a.status == "pending_payment" and not care.holds_time(a, at):
            continue
        d = care.ist(a.start).date()
        if (start and d < start) or (end and d > end):
            continue
        out.append(await _pro_appt(db, a))
    return out


class ApptStatusIn(BaseModel):
    status: Literal["completed", "no_show", "cancelled"]


@router.patch("/appointments/{code}")
async def set_appointment_status(code: str, body: ApptStatusIn, pro: User = Depends(professional_only),
                                 db: AsyncSession = Depends(get_db)):
    a = await care.appointment_by_code(db, code)
    if a is None or a.professional_id != pro.id:
        raise HTTPException(404, "We couldn't find that appointment")
    at = care.now()
    if body.status in ("completed", "no_show") and a.start > at:
        raise HTTPException(409, "This consultation hasn't started yet")
    a.status = body.status
    if body.status == "cancelled":
        a.cancelled_at, a.cancelled_by = at, "professional"
        if a.payment_state == "paid":
            # A professional's cancellation is always refunded in full.
            try:
                from app.modules.billing.service import refund_reference
            except ImportError:
                refund_reference = None
            if refund_reference is not None:
                await refund_reference(db, "consultation", a.code, pro)
            a.payment_state = "refunded"
    await audit(db, f"care.appointment.{body.status}", actor_id=pro.id, actor_role="professional",
                target_type="appointment", target_id=a.code)
    await db.commit()
    return await _pro_appt(db, a)


# ── Encounter notes ────────────────────────────────────────────────────────


async def _note_json(db: AsyncSession, n: EncounterNote) -> dict:
    adds = (await db.execute(select(NoteAddendum).where(NoteAddendum.note_id == n.id)
                             .order_by(NoteAddendum.created_at))).scalars().all()
    return {
        "id": str(n.id),
        "client_id": str(n.client_id),
        "appointment_id": n.appointment_code,
        "date": care.iso(n.at),
        "session_type": n.session_type,
        "status": n.status,
        "sections": n.sections or {},
        "ai_draft": n.ai_draft,
        "ai_draft_provenance": "ai_summary" if n.ai_draft else None,
        "signed_at": care.iso(n.signed_at),
        "addenda": [{"text": x.text, "at": care.iso(x.created_at)} for x in adds],
    }


async def _own_note(db: AsyncSession, pro: User, note_id: str) -> EncounterNote:
    n = await db.get(EncounterNote, _id(note_id))
    if n is None or n.professional_id != pro.id:
        raise HTTPException(404, "We couldn't find that note")
    return n


def _locked(n: EncounterNote) -> None:
    if n.status == "signed":
        raise HTTPException(409, "Signed notes are locked. Add an addendum instead.")


@router.get("/notes")
async def notes(pro: User = Depends(professional_only), db: AsyncSession = Depends(get_db)):
    rows = await _notes_for(db, pro.id)
    await audit(db, "clinical.notes.viewed", actor_id=pro.id, actor_role="professional",
                meta=_audit_meta("encounter_notes", count=len(rows)))
    await db.commit()
    return [await _note_json(db, n) for n in rows]


class NoteCreate(BaseModel):
    client_id: str
    session_type: Literal["initial", "follow_up", "review", "brief"] = "follow_up"
    appointment_id: str | None = None


@router.post("/notes", status_code=201)
async def create_note(body: NoteCreate, pro: User = Depends(professional_only), db: AsyncSession = Depends(get_db)):
    ctx = await svc.load_client(db, pro, _id(body.client_id))
    n = EncounterNote(professional_id=pro.id, client_id=ctx.client.id, appointment_code=body.appointment_id,
                      at=care.now(), session_type=body.session_type, sections={})
    db.add(n)
    await db.flush()
    await audit(db, "clinical.note.created", actor_id=pro.id, actor_role="professional",
                target_type="encounter_note", target_id=n.id, meta={"client": str(ctx.client.id)})
    await db.commit()
    return await _note_json(db, n)


@router.get("/notes/{note_id}")
async def get_note(note_id: str, pro: User = Depends(professional_only), db: AsyncSession = Depends(get_db)):
    n = await _own_note(db, pro, note_id)
    await audit(db, "clinical.note.viewed", actor_id=pro.id, actor_role="professional",
                target_type="encounter_note", target_id=n.id, meta={"client": str(n.client_id), "record": "encounter_note"})
    await db.commit()
    return await _note_json(db, n)


class SectionIn(BaseModel):
    text: str = Field(default="", max_length=8000)
    provenance: str | None = None


class NotePatch(BaseModel):
    sections: dict[str, SectionIn]


@router.patch("/notes/{note_id}")
async def edit_note(note_id: str, body: NotePatch, pro: User = Depends(professional_only),
                    db: AsyncSession = Depends(get_db)):
    n = await _own_note(db, pro, note_id)
    _locked(n)
    p = await _profile(db, pro)
    sections = dict(n.sections or {})
    for name, s in body.sections.items():
        if name not in svc.SECTIONS:
            raise HTTPException(422, "Unknown note section")
        if name == "diagnosis" and s.text.strip() and not care.is_clinician(p.kind):
            raise HTTPException(403, "Only clinicians record a diagnosis. Counsellors and counselling psychologists "
                                     "can refer on for a clinical assessment.")
        prev = sections.get(name) or {}
        prov = s.provenance or prev.get("provenance") or svc.DEFAULT_PROVENANCE[name]
        if prov not in svc.PROVENANCE:
            raise HTTPException(422, "Unknown source for this section")
        if prov == "ai_summary" and prev.get("provenance") != "ai_summary":
            raise HTTPException(422, "AI text can only come from an AI draft you accept and then confirm")
        if name == "diagnosis":
            prov = "clinician_diagnosis"  # never AI, never inferred
        sections[name] = {
            "text": s.text,
            "provenance": prov,
            "ai_unconfirmed": bool(prev.get("ai_unconfirmed")) and bool(s.text.strip()),
        }
    n.sections = sections
    await audit(db, "clinical.note.edited", actor_id=pro.id, actor_role="professional",
                target_type="encounter_note", target_id=n.id, meta={"client": str(n.client_id)})
    await db.commit()
    return await _note_json(db, n)


@router.post("/notes/{note_id}/ai-draft")
async def make_ai_draft(note_id: str, pro: User = Depends(professional_only), db: AsyncSession = Depends(get_db)):
    """Drafts a subjective summary from what the client shared. Labelled AI;
    it only enters the note when accepted, and must then be confirmed."""
    n = await _own_note(db, pro, note_id)
    _locked(n)
    ctx = await svc.load_client(db, pro, n.client_id)
    svc.require_shared(ctx, "ai_summary")
    results = await svc.shared_results(db, pro.id, ctx.client.id) if "screening_results" in ctx.categories else []
    appts = await care.appointments_between(db, pro.id, ctx.client.id)
    said = next((a.note for a in reversed(appts) if a.note), "")
    parts = []
    if said:
        parts.append(f"Before the session {ctx.client.first_name} wrote: “{said}”")
    if results:
        parts.append(f"{len(results)} shared screening result(s) are available (screening results, not a diagnosis).")
    if not parts:
        parts.append(f"{ctx.client.first_name} has not shared anything that can be summarised yet.")
    n.ai_draft = " ".join(parts)
    await svc.audit_read(db, pro, ctx.client.id, "ai_summary", emergency=ctx.emergency is not None)
    await db.commit()
    return await _note_json(db, n)


class SectionRef(BaseModel):
    section: str


@router.post("/notes/{note_id}/ai-draft/accept")
async def accept_ai_draft(note_id: str, body: SectionRef, pro: User = Depends(professional_only),
                          db: AsyncSession = Depends(get_db)):
    n = await _own_note(db, pro, note_id)
    _locked(n)
    if not n.ai_draft:
        raise HTTPException(409, "There is no AI draft to accept")
    if body.section not in svc.SECTIONS:
        raise HTTPException(422, "Unknown note section")
    if body.section == "diagnosis":
        raise HTTPException(422, "The diagnosis is entered by you only. It is never filled by AI.")
    sections = dict(n.sections or {})
    prev = sections.get(body.section) or {}
    text = (prev.get("text") + "\n" + n.ai_draft) if prev.get("text") else n.ai_draft
    sections[body.section] = {"text": text, "provenance": "ai_summary", "ai_unconfirmed": True}
    n.sections = sections
    n.ai_draft = None
    await audit(db, "clinical.note.ai_accepted", actor_id=pro.id, actor_role="professional",
                target_type="encounter_note", target_id=n.id, meta={"section": body.section})
    await db.commit()
    return await _note_json(db, n)


@router.post("/notes/{note_id}/ai-draft/dismiss")
async def dismiss_ai_draft(note_id: str, pro: User = Depends(professional_only), db: AsyncSession = Depends(get_db)):
    n = await _own_note(db, pro, note_id)
    _locked(n)
    n.ai_draft = None
    await db.commit()
    return await _note_json(db, n)


@router.post("/notes/{note_id}/confirm")
async def confirm_ai_text(note_id: str, body: SectionRef, pro: User = Depends(professional_only),
                          db: AsyncSession = Depends(get_db)):
    """The clinician has read and stands behind the AI-drafted text. It
    stays labelled as AI-drafted (never silently becomes a clinician fact)."""
    n = await _own_note(db, pro, note_id)
    _locked(n)
    sections = dict(n.sections or {})
    s = sections.get(body.section)
    if not s or not s.get("ai_unconfirmed"):
        raise HTTPException(409, "Nothing to confirm in this section")
    sections[body.section] = {**s, "ai_unconfirmed": False, "confirmed_by": str(pro.id),
                              "confirmed_at": care.iso(care.now())}
    n.sections = sections
    await audit(db, "clinical.note.ai_confirmed", actor_id=pro.id, actor_role="professional",
                target_type="encounter_note", target_id=n.id, meta={"section": body.section})
    await db.commit()
    return await _note_json(db, n)


@router.post("/notes/{note_id}/sign")
async def sign_note(note_id: str, pro: User = Depends(professional_only), db: AsyncSession = Depends(get_db)):
    n = await _own_note(db, pro, note_id)
    _locked(n)
    pending = [svc.SECTION_LABEL[k] for k, v in (n.sections or {}).items() if v.get("ai_unconfirmed")]
    if pending:
        raise HTTPException(409, f"Confirm or remove the AI-drafted text in {', '.join(pending)} before signing.")
    if not any((v.get("text") or "").strip() for v in (n.sections or {}).values()):
        raise HTTPException(409, "Write the note before signing it")
    n.status, n.signed_at, n.ai_draft = "signed", care.now(), None
    await audit(db, "clinical.note.signed", actor_id=pro.id, actor_role="professional",
                target_type="encounter_note", target_id=n.id, meta={"client": str(n.client_id)})
    await db.commit()
    return await _note_json(db, n)


class AddendumIn(BaseModel):
    text: str = Field(min_length=1, max_length=4000)


@router.post("/notes/{note_id}/addenda", status_code=201)
async def add_addendum(note_id: str, body: AddendumIn, pro: User = Depends(professional_only),
                       db: AsyncSession = Depends(get_db)):
    n = await _own_note(db, pro, note_id)
    if n.status != "signed":
        raise HTTPException(409, "Edit the draft directly. Addenda are for signed notes.")
    db.add(NoteAddendum(note_id=n.id, author_id=pro.id, text=body.text.strip()))
    await audit(db, "clinical.note.addendum", actor_id=pro.id, actor_role="professional",
                target_type="encounter_note", target_id=n.id, meta={"client": str(n.client_id)})
    await db.commit()
    return await _note_json(db, n)


# ── Care plans (authored by clinicians) ────────────────────────────────────


async def _clinician(db: AsyncSession, pro: User) -> ProfessionalProfile:
    p = await _profile(db, pro)
    if not care.is_clinician(p.kind):
        raise HTTPException(403, "Care plans are written by clinicians (psychiatrists and clinical psychologists).")
    return p


async def _own_plan(db: AsyncSession, pro: User, plan_id: str) -> CarePlan:
    plan = await db.get(CarePlan, _id(plan_id))
    if plan is None or plan.professional_id != pro.id:
        raise HTTPException(404, "We couldn't find that care plan")
    return plan


@router.get("/care-plans")
async def care_plans(pro: User = Depends(professional_only), db: AsyncSession = Depends(get_db)):
    rows = (await db.execute(select(CarePlan).where(CarePlan.professional_id == pro.id)
                             .order_by(CarePlan.updated_at.desc()))).scalars().all()
    await audit(db, "clinical.care_plans.viewed", actor_id=pro.id, actor_role="professional",
                meta=_audit_meta("care_plans", count=len(rows)))
    await db.commit()
    return [await care.plan_json(db, p, for_client=False) for p in rows]


class PlanCreate(BaseModel):
    title: str = Field(default="Care plan", max_length=160)


@router.post("/clients/{client_id}/care-plan", status_code=201)
async def create_plan(client_id: str, body: PlanCreate, pro: User = Depends(professional_only),
                      db: AsyncSession = Depends(get_db)):
    await _clinician(db, pro)
    ctx = await svc.load_client(db, pro, _id(client_id))
    if await care.plan_for(db, pro.id, ctx.client.id):
        raise HTTPException(409, "This client already has a care plan with you")
    plan = CarePlan(client_id=ctx.client.id, professional_id=pro.id, title=body.title, shared=False)
    db.add(plan)
    await db.flush()
    await audit(db, "clinical.care_plan.created", actor_id=pro.id, actor_role="professional",
                target_type="care_plan", target_id=plan.id, meta={"client": str(ctx.client.id)})
    await db.commit()
    return await care.plan_json(db, plan, for_client=False)


async def _touch(db: AsyncSession, pro: User, plan: CarePlan, what: str) -> dict:
    plan.updated_at = care.now()
    await audit(db, "clinical.care_plan.edited", actor_id=pro.id, actor_role="professional",
                target_type="care_plan", target_id=plan.id, meta={"client": str(plan.client_id), "change": what})
    await db.commit()
    return await care.plan_json(db, plan, for_client=False)


@router.patch("/care-plans/{plan_id}")
async def patch_plan(plan_id: str, body: PlanPatch, pro: User = Depends(professional_only),
                     db: AsyncSession = Depends(get_db)):
    await _clinician(db, pro)
    plan = await _own_plan(db, pro, plan_id)
    for k, v in body.model_dump(exclude_unset=True).items():
        setattr(plan, k, v)
    return await _touch(db, pro, plan, "plan")


@router.post("/care-plans/{plan_id}/goals", status_code=201)
async def add_goal(plan_id: str, body: GoalIn, pro: User = Depends(professional_only),
                   db: AsyncSession = Depends(get_db)):
    await _clinician(db, pro)
    plan = await _own_plan(db, pro, plan_id)
    n = await db.scalar(select(func.count()).select_from(CarePlanGoal).where(CarePlanGoal.plan_id == plan.id))
    db.add(CarePlanGoal(plan_id=plan.id, title=body.title, measure=body.measure, progress=body.progress, position=n))
    return await _touch(db, pro, plan, "goal_added")


@router.delete("/care-plans/{plan_id}/goals/{goal_id}")
async def remove_goal(plan_id: str, goal_id: str, pro: User = Depends(professional_only),
                      db: AsyncSession = Depends(get_db)):
    await _clinician(db, pro)
    plan = await _own_plan(db, pro, plan_id)
    g = await db.get(CarePlanGoal, _id(goal_id))
    if g is None or g.plan_id != plan.id:
        raise HTTPException(404, "We couldn't find that goal")
    await db.delete(g)
    return await _touch(db, pro, plan, "goal_removed")


@router.post("/care-plans/{plan_id}/tasks", status_code=201)
async def add_task(plan_id: str, body: TaskIn, pro: User = Depends(professional_only),
                   db: AsyncSession = Depends(get_db)):
    await _clinician(db, pro)
    plan = await _own_plan(db, pro, plan_id)
    n = await db.scalar(select(func.count()).select_from(CarePlanTask).where(CarePlanTask.plan_id == plan.id))
    db.add(CarePlanTask(plan_id=plan.id, title=body.title, owner=body.owner, due_label=body.due,
                        visible_to_client=body.visible_to_client, route=body.route, position=n))
    return await _touch(db, pro, plan, "task_added")


@router.patch("/care-plans/{plan_id}/tasks/{task_id}")
async def patch_task(plan_id: str, task_id: str, body: TaskPatch, pro: User = Depends(professional_only),
                     db: AsyncSession = Depends(get_db)):
    await _clinician(db, pro)
    plan = await _own_plan(db, pro, plan_id)
    t = await db.get(CarePlanTask, _id(task_id))
    if t is None or t.plan_id != plan.id:
        raise HTTPException(404, "We couldn't find that task")
    d = body.model_dump(exclude_unset=True)
    if "due" in d:
        t.due_label = d.pop("due")
    for k, v in d.items():
        setattr(t, k, v)
    return await _touch(db, pro, plan, "task_edited")


@router.delete("/care-plans/{plan_id}/tasks/{task_id}")
async def remove_task(plan_id: str, task_id: str, pro: User = Depends(professional_only),
                      db: AsyncSession = Depends(get_db)):
    await _clinician(db, pro)
    plan = await _own_plan(db, pro, plan_id)
    t = await db.get(CarePlanTask, _id(task_id))
    if t is None or t.plan_id != plan.id:
        raise HTTPException(404, "We couldn't find that task")
    await db.delete(t)
    return await _touch(db, pro, plan, "task_removed")


# ── Messages (stay after sharing ends: part of your own record) ────────────


@router.get("/threads")
async def threads(pro: User = Depends(professional_only), db: AsyncSession = Depends(get_db)):
    out = []
    for u, r in await svc.my_clients(db, pro):
        msgs = (await db.execute(select(Message).where(Message.relationship_id == r.id)
                                 .order_by(Message.created_at))).scalars().all()
        if msgs:
            out.append({"client_id": str(u.id), "client_name": u.full_name, "messages": [message_json(m) for m in msgs]})
    await audit(db, "clinical.messages.viewed", actor_id=pro.id, actor_role="professional",
                meta=_audit_meta("messages"))
    await db.commit()
    out.sort(key=lambda t: t["messages"][-1]["at"], reverse=True)
    return out


@router.post("/threads/{client_id}", status_code=201)
async def send(client_id: str, body: MessageIn, pro: User = Depends(professional_only),
               db: AsyncSession = Depends(get_db)):
    ctx = await svc.load_client(db, pro, _id(client_id))
    m = Message(relationship_id=ctx.rel.id, sender_id=pro.id, from_professional=True, body=body.text.strip())
    db.add(m)
    await audit(db, "care.message.sent", actor_id=pro.id, actor_role="professional",
                target_type="care_relationship", target_id=ctx.rel.id)
    await db.commit()
    return message_json(m)


@router.post("/threads/{client_id}/read", status_code=204)
async def mark_read(client_id: str, pro: User = Depends(professional_only), db: AsyncSession = Depends(get_db)):
    ctx = await svc.load_client(db, pro, _id(client_id))
    for m in (await db.execute(select(Message).where(Message.relationship_id == ctx.rel.id,
                                                     Message.from_professional.is_(False),
                                                     Message.read_at.is_(None)))).scalars().all():
        m.read_at = care.now()
    await db.commit()


# ── Availability ───────────────────────────────────────────────────────────


class RangeIn(BaseModel):
    start: int = Field(ge=0, le=24 * 60)
    end: int = Field(ge=0, le=24 * 60)


class ExceptionIn(BaseModel):
    date: date
    reason: str = Field(default="", max_length=120)
    start: int | None = Field(default=None, ge=0, le=24 * 60)
    end: int | None = Field(default=None, ge=0, le=24 * 60)


class OfferingIn(BaseModel):
    type: Literal["initial", "follow_up", "review", "brief"]
    fee_inr: int = Field(ge=0, le=100000)
    modes: list[Literal["video", "audio", "in_person", "chat"]]
    enabled: bool = True


class AvailabilityIn(BaseModel):
    week: list[list[RangeIn]] = Field(min_length=7, max_length=7)
    exceptions: list[ExceptionIn] = []
    offerings: list[OfferingIn] | None = None
    buffer_minutes: int = Field(default=10, ge=0, le=120)
    notice_hours: int = Field(default=12, ge=0, le=24 * 14)
    window_weeks: int = Field(default=6, ge=1, le=26)


async def _availability_json(db: AsyncSession, p: ProfessionalProfile) -> dict:
    rules = (await db.execute(select(AvailabilityRule).where(AvailabilityRule.professional_id == p.user_id)
                              .order_by(AvailabilityRule.weekday, AvailabilityRule.start_min))).scalars().all()
    excs = (await db.execute(select(AvailabilityException).where(
        AvailabilityException.professional_id == p.user_id,
        AvailabilityException.day >= care.ist(care.now()).date())
        .order_by(AvailabilityException.day))).scalars().all()
    return {
        "week": [[{"start": r.start_min, "end": r.end_min} for r in rules if r.weekday == d] for d in range(7)],
        "exceptions": [{"date": e.day.isoformat(), "reason": e.reason, "start": e.start_min, "end": e.end_min}
                       for e in excs],
        "offerings": p.offerings or [],
        "buffer_minutes": p.buffer_minutes,
        "notice_hours": p.notice_hours,
        "window_weeks": p.window_weeks,
        "session_minutes": p.session_minutes,
    }


@router.get("/availability")
async def get_availability(pro: User = Depends(professional_only), db: AsyncSession = Depends(get_db)):
    return await _availability_json(db, await _profile(db, pro))


@router.put("/availability")
async def put_availability(body: AvailabilityIn, pro: User = Depends(professional_only),
                           db: AsyncSession = Depends(get_db)):
    p = await _profile(db, pro)
    for day in body.week:
        rs = sorted(day, key=lambda r: r.start)
        for i, r in enumerate(rs):
            if r.end <= r.start:
                raise HTTPException(422, "Each time range must end after it starts")
            if i and rs[i - 1].end > r.start:
                raise HTTPException(422, "Time ranges on the same day can't overlap")
    for e in body.exceptions:
        if (e.start is None) != (e.end is None) or (e.start is not None and e.end <= e.start):
            raise HTTPException(422, "A time off range needs a start before its end, or no times for the whole day")
    for r in (await db.execute(select(AvailabilityRule).where(AvailabilityRule.professional_id == pro.id))).scalars():
        await db.delete(r)
    for e in (await db.execute(select(AvailabilityException).where(
            AvailabilityException.professional_id == pro.id))).scalars():
        await db.delete(e)
    for d, ranges in enumerate(body.week):
        for r in ranges:
            db.add(AvailabilityRule(professional_id=pro.id, weekday=d, start_min=r.start, end_min=r.end))
    for e in body.exceptions:
        db.add(AvailabilityException(professional_id=pro.id, day=e.date, start_min=e.start, end_min=e.end,
                                     reason=e.reason))
    if body.offerings is not None:
        p.offerings = [o.model_dump() for o in body.offerings]
    p.buffer_minutes, p.notice_hours, p.window_weeks = body.buffer_minutes, body.notice_hours, body.window_weeks
    await audit(db, "pro.availability.updated", actor_id=pro.id, actor_role="professional")
    await db.commit()
    return await _availability_json(db, p)


# ── Reports ────────────────────────────────────────────────────────────────


@router.get("/reports")
async def reports(days: int = 30, pro: User = Depends(professional_only), db: AsyncSession = Depends(get_db)):
    """Counts only — no client content."""
    at = care.now()
    since = at - timedelta(days=max(1, min(days, 365)))
    appts = [a for a in await care.appointments_between(db, pro.id) if since <= a.start <= at]
    status = [care.display_status(a, at) for a in appts]
    notes_rows = await _notes_for(db, pro.id)
    signed = [n for n in notes_rows if n.signed_at and n.signed_at >= since]
    sign_hours = [(n.signed_at - n.at).total_seconds() / 3600 for n in signed if n.signed_at and n.at]
    rels = await svc.my_clients(db, pro)
    buckets = 4 if days <= 31 else 12
    size = timedelta(days=days) / buckets
    series = []
    for i in range(buckets):
        a0 = since + size * i
        a1 = a0 + size
        series.append({
            "start": care.iso(a0),
            "completed": sum(1 for a, s in zip(appts, status) if a0 <= a.start < a1 and s == "completed"),
        })
    done = status.count("completed")
    dna = status.count("no_show")
    gaps = []
    for _, r in rels:
        mine = sorted(a.start for a, s in zip(appts, status) if a.client_id == r.client_id and s == "completed")
        gaps += [(b - a).days for a, b in zip(mine, mine[1:])]
    within = [h for h in sign_hours if h <= 24]
    return {
        "days": days,
        "sessions_completed": done,
        "no_shows": dna,
        "cancellations": status.count("cancelled"),
        "dna_rate_pct": round(100 * dna / (done + dna)) if done + dna else None,
        "follow_up_days": round(sum(gaps) / len(gaps)) if gaps else None,
        "signed_within_24h_pct": round(100 * len(within) / len(sign_hours)) if sign_hours else None,
        "new_clients": sum(1 for _, r in rels if r.created_at >= since),
        "active_clients": len(rels),
        "notes_signed": len(signed),
        "notes_draft": sum(1 for n in notes_rows if n.status == "draft"),
        "avg_hours_to_sign": round(sum(sign_hours) / len(sign_hours), 1) if sign_hours else None,
        "series": series,
    }


# ── Settings and access log ────────────────────────────────────────────────


@router.get("/settings")
async def settings_(pro: User = Depends(professional_only), db: AsyncSession = Depends(get_db)):
    p = await _profile(db, pro)
    return {
        "profile": care.profile_json(p, pro),
        "credentials": p.credential_docs or [],
        "prefs": {"mfa": pro.mfa_enabled, **(p.prefs or {})},
    }


@router.patch("/settings/prefs")
async def set_prefs(body: dict[str, bool], pro: User = Depends(professional_only),
                    db: AsyncSession = Depends(get_db)):
    p = await _profile(db, pro)
    allowed = {k: v for k, v in body.items() if k.startswith("notify.")}
    p.prefs = {**(p.prefs or {}), **allowed}
    await db.commit()
    return {"mfa": pro.mfa_enabled, **p.prefs}


_RECORD = {
    "client_profile": "Client profile", "screening_results": "Screening results", "trends": "4-week trends",
    "check_ins": "Check-in notes", "ai_summary": "AI summary", "client_list": "Client list",
    "encounter_notes": "Encounter notes", "encounter_note": "Encounter note", "care_plans": "Care plans",
    "messages": "Messages",
}


@router.get("/access-log")
async def access_log(limit: int = 200, pro: User = Depends(professional_only), db: AsyncSession = Depends(get_db)):
    """Your own reads and changes of client records, newest first."""
    rows = (await db.execute(
        select(AuditEntry).where(AuditEntry.actor_id == pro.id, AuditEntry.action.like("clinical.%"))
        .order_by(AuditEntry.id.desc()).limit(max(1, min(limit, 500)))
    )).scalars().all()
    client_ids = set()
    for r in rows:
        cid = r.target_id if r.target_type == "client" else (r.meta or {}).get("client")
        if cid:
            try:
                client_ids.add(uuid.UUID(cid))
            except ValueError:
                pass
    names = {str(k): v.full_name for k, v in (await care.users_by_id(db, client_ids)).items()}
    bg_ids = [uuid.UUID(r.target_id) for r in rows if r.action == "clinical.break_glass" and r.target_id]
    reasons = {}
    if bg_ids:
        reasons = {str(b.id): b.reason for b in (await db.execute(
            select(BreakGlass).where(BreakGlass.id.in_(bg_ids), BreakGlass.professional_id == pro.id))).scalars()}
    out = []
    for r in rows:
        m = r.meta or {}
        cid = r.target_id if r.target_type == "client" else m.get("client")
        kind = r.action.split(".")[-1]
        action = {
            "viewed": "viewed", "read": "break_glass", "break_glass": "break_glass", "signed": "signed",
            "addendum": "edited", "edited": "edited", "created": "edited", "reviewed": "edited",
            "ai_accepted": "edited", "ai_confirmed": "edited",
        }.get(kind, "viewed")
        record = m.get("record") or r.target_type or ""
        out.append({
            "at": care.iso(r.at),
            "action": action,
            "record": _RECORD.get(record, record.replace("_", " ").capitalize()),
            "client_id": cid,
            "client_name": names.get(cid or "", "All clients" if not cid else ""),
            "purpose": "Emergency access" if m.get("flagged") else
            ("Documentation" if action in ("edited", "signed") else "Care coordination"),
            "flagged": bool(m.get("flagged")),
            "justification": reasons.get(r.target_id or "") if r.action == "clinical.break_glass" else None,
        })
    return out


__all__ = ["router", "datetime"]
