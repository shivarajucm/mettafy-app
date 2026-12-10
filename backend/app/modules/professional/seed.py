"""Dr. Ananya Rao's encounter notes (one with an unconfirmed AI draft) and
a past break-glass access for the access log."""

from datetime import datetime

from sqlalchemy.ext.asyncio import AsyncSession

from app.core.audit import audit
from app.modules.care.service import IST

from .models import BreakGlass, EncounterNote

ORDER = 31


def t(m: int, d: int, h: int = 0, mi: int = 0) -> datetime:
    return datetime(2027 if m <= 2 else 2026, m, d, h, mi, tzinfo=IST)


def _s(text: str, prov: str) -> dict:
    return {"text": text, "provenance": prov, "ai_unconfirmed": False}


NOTES = [
    ("neha", t(12, 6, 18, 30), "brief", "draft", None, "apt-p-209",
     {"observation": _s("Calm, good eye contact. Speech normal rate.", "clinician_observed")},
     "From Neha’s shared check-ins: fewer evening worry spells this week; used the grounding exercise on four "
     "days; describes the first full week back at work as “tiring but okay”."),
    ("imran", t(12, 4, 15), "follow_up", "draft", None, "apt-p-208",
     {"subjective": _s("Sleeping about an hour longer on weekdays. Shift pattern now fixed to days.", "user_reported"),
      "observation": _s("Brighter affect. Engaged, reactive.", "clinician_observed")}, None),
    ("maya", t(11, 26, 18, 30), "follow_up", "signed", t(11, 26, 19, 40), "apt-0990",
     {"subjective": _s("Takes over an hour to fall asleep on work nights. Replays the working day at bedtime.",
                       "user_reported"),
      "observation": _s("Engaged throughout. Mildly anxious affect.", "clinician_observed"),
      "assessment": _s("Sleep-onset difficulty linked to work-related rumination.", "clinician_observed"),
      "diagnosis": _s("[Entered by the treating clinician]", "clinician_diagnosis"),
      "plan": _s("Evening wind-down routine daily. Repeat mood check before next session. Follow-up 10 Dec.",
                 "clinician_diagnosis")}, None),
    ("priya", t(11, 30, 17), "follow_up", "signed", t(11, 30, 18, 5), "apt-p-203",
     {"subjective": _s("Low mood persists; some days easier since starting walks.", "user_reported"),
      "observation": _s("Tearful when speaking about her father.", "clinician_observed"),
      "assessment": _s("Grief-related low mood, gradual engagement.", "clinician_observed"),
      "diagnosis": _s("[Entered by the treating clinician]", "clinician_diagnosis"),
      "plan": _s("Medication review 7 Dec. Continue activation goals.", "clinician_diagnosis")}, None),
    ("fatima", t(12, 1, 9, 30), "initial", "signed", t(12, 1, 10, 50), "apt-p-204",
     {"subjective": _s("Primary carer for mother and two children. Little time for herself.", "user_reported"),
      "observation": _s("Speaks quickly, fatigued.", "clinician_observed"),
      "assessment": _s("Carer stress. No immediate safety concerns raised.", "clinician_observed"),
      "diagnosis": _s("[Entered by the treating clinician]", "clinician_diagnosis"),
      "plan": _s("Brief check-in 7 Dec. Explore respite options.", "clinician_diagnosis")}, None),
]


async def seed(db: AsyncSession, ctx: dict) -> None:
    ananya = ctx.get("ananya")
    if ananya is None or "neha" not in ctx:
        return
    for key, at, typ, status, signed, code, sections, draft in NOTES:
        db.add(EncounterNote(professional_id=ananya.id, client_id=ctx[key].id, appointment_code=code, at=at,
                             session_type=typ, status=status, sections=sections, ai_draft=draft, signed_at=signed,
                             created_at=at, updated_at=signed or at))
    # A past emergency access (expired), reviewed by clinical governance.
    rohan = ctx["rohan"]
    bg = BreakGlass(professional_id=ananya.id, client_id=rohan.id, reviewed=True,
                    reason="Client described feeling unsafe in a message after pausing sharing. Opened the latest "
                           "result to plan a same-day safety call. Reviewed by clinical governance on 3 Dec.",
                    expires_at=t(12, 2, 23, 41), created_at=t(12, 2, 22, 41), updated_at=t(12, 3, 9))
    db.add(bg)
    await db.flush()
    await audit(db, "clinical.break_glass", actor_id=ananya.id, actor_role="professional",
                target_type="break_glass", target_id=bg.id,
                meta={"client": str(rohan.id), "flagged": True, "minutes": 60})
    maya = ctx["maya"]
    await audit(db, "clinical.record.viewed", actor_id=ananya.id, actor_role="professional",
                target_type="client", target_id=maya.id,
                meta={"record": "client_profile", "purpose": "care", "flagged": False})
