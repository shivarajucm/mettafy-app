"""The integrated report of a run, built only from stored results.

Sections follow docs/ASSESSMENT_ENGINE.md: screening (validated
questionnaires, each in its own published form), cognitive tasks, speech,
audio-visual observations, integrated findings, suggestions and change over
time. Each layer stays separate: no combined score, no weighting, and task
or recording measures never alter a questionnaire result. Anything missing
is listed as missing, with the reason.

`narrative` (optional) is AI wording around the structured report, written
in the background, validated against a schema and rejected if it adds
numbers or diagnostic language. The report never depends on it."""

import json
import logging
import re
import uuid

from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession

from app.ai.safety import crisis_resources
from app.core.db import utcnow

from . import guidance, pathways, registry, service, task_scoring
from .engine_models import AssessmentPathway, AssessmentReport, AssessmentRun, AssessmentRunTask
from .models import AssessmentResult

log = logging.getLogger("mettafy.assessment.report")

REPORT_VERSION = "r1.0"
NOT_DIAGNOSIS = "A screening result, not a diagnosis."
REASONS = {
    "microphone_denied": "Microphone permission was not given",
    "microphone_unsupported": "This device or browser cannot record sound",
    "microphone_declined": "You chose to leave out recording",
    "camera_denied": "Camera permission was not given",
    "camera_unsupported": "This device or browser has no usable camera",
    "camera_declined": "You chose to leave out video",
    "speaker_denied": "Sound could not be played",
    "speaker_unsupported": "Sound could not be played on this device",
    "speaker_declined": "You chose to leave out sound",
    "declined_audio": "You chose not to record your voice",
    "declined_video": "You chose not to record video",
    "instrument_not_released": "This questionnaire is not available yet",
    "no_approved_media": "This task's pictures or sounds are not available yet",
    "not_triggered": "Not needed, based on your earlier answers",
    "declined": "You chose to skip it",
    "not_now": "You chose to skip it",
    "could_not_do": "You could not do it this time",
    "technical_problem": "A technical problem stopped it",
    "processing_failed": "The recording could not be processed",
    "recording_unusable": "The recording could not be used",
}
LAYER_NOTE = {
    "cognitive": ("Task results compare you only with your own earlier results on the same kind of device. They "
                  "are not compared with population norms and say nothing about any condition."),
    "exploratory": ("Exploratory measures describe this recording only. They have not been validated for any "
                    "clinical use and do not change your questionnaire results."),
}


def _q_entry(t: AssessmentRunTask, r: AssessmentResult | None, previous: AssessmentResult | None) -> dict:
    ins = registry.get(t.instrument_id)
    e = {"task": t.task_key, "instrument_id": t.instrument_id, "code": ins.code if ins else t.instrument_id,
         "title": ins.title if ins else t.instrument_id, "status": t.status, "reason": REASONS.get(t.reason),
         "note": NOT_DIAGNOSIS}
    if r is None:
        return e
    out = service.result_out(r)
    e.update({"result_id": str(r.id), "reported": out.get("reported"), "band": r.band,
              "band_label": out.get("band_label"), "outcome": r.outcome, "domains": out.get("domains"),
              "review_recommended": r.review_recommended, "safety": r.safety_flag,
              "versions": {"instrument": r.instrument_version, "scoring": r.scoring_version,
                           "interpretation": r.interpretation_version}})
    if previous is not None:
        ch = guidance.compare(previous, r)
        e["change"] = ch.out() if ch else None
    return e


async def _previous_task(db: AsyncSession, run: AssessmentRun, t: AssessmentRunTask) -> AssessmentRunTask | None:
    """The person's last completed task of the same kind, scoring version and
    device class, from an earlier run."""
    q = (select(AssessmentRunTask).join(AssessmentRun, AssessmentRun.id == AssessmentRunTask.run_id)
         .where(AssessmentRun.user_id == run.user_id, AssessmentRun.id != run.id,
                AssessmentRunTask.kind == t.kind, AssessmentRunTask.status == "completed",
                AssessmentRunTask.scoring_version == t.scoring_version,
                AssessmentRun.created_at < run.created_at)
         .order_by(AssessmentRunTask.completed_at.desc()).limit(10))
    for p in (await db.execute(q)).scalars().all():
        if (p.metrics or {}).get("device_class") == (t.metrics or {}).get("device_class") and (p.quality or {}).get("ok"):
            return p
    return None


def _task_entry(t: AssessmentRunTask, bp: pathways.Blueprint, prev: AssessmentRunTask | None) -> dict:
    spec = bp.task(t.task_key)
    e = {"task": t.task_key, "kind": t.kind, "title": spec.title if spec else t.task_key, "status": t.status,
         "reason": REASONS.get(t.reason), "layer": t.layer}
    if t.status != "completed":
        return e
    e["metrics"] = {k: v for k, v in (t.metrics or {}).items() if k not in ("transcript",)}
    e["headline"] = task_scoring.headline(t.kind, t.metrics)
    e["quality"] = {k: v for k, v in (t.quality or {}).items() if k in ("ok", "issues")}
    e["scoring_version"] = t.scoring_version
    if prev is not None:
        h_now, h_prev = task_scoring.headline(t.kind, t.metrics), task_scoring.headline(prev.kind, prev.metrics)
        if h_now and h_prev and task_scoring.finite(h_now.get("value")) and task_scoring.finite(h_prev.get("value")):
            e["previous"] = {"on": prev.completed_at.date().isoformat(), "value": h_prev["value"],
                             "note": "Same task, same kind of device. Small changes are normal from day to day."}
    return e


GAME_KINDS = ("visual_attention", "visual_memory", "pattern_recognition", "task_switching",
              "auditory_attention", "emotion_recognition")


def _suggestions(screening: list[dict], tasks: list[AssessmentRunTask], safety: bool) -> list[dict]:
    """Deterministic suggestions, each with its reason. Approved content
    only: these point at existing app areas, never at new advice."""
    out: list[dict] = []
    if safety:
        out.append({"kind": "crisis", "route": "/help-now", "title": "Talk to someone now",
                    "because": "You told us you have had thoughts of hurting yourself or that you would be better off dead."})
    review = [s for s in screening if s.get("review_recommended") or s.get("outcome") == "review"]
    elevated = [s for s in screening if s.get("band") == "elevated"]
    if review:
        out.append({"kind": "psychiatrist_or_psychologist", "route": "/care",
                    "title": "Speak with a psychologist or psychiatrist",
                    "because": f"Your {review[0]['title'].lower()} result is in the range where a professional review is suggested."})
    elif elevated:
        out.append({"kind": "psychologist", "route": "/care", "title": "Consider talking with a psychologist",
                    "because": f"Your {elevated[0]['title'].lower()} result was elevated."})
    sr = next((t for t in tasks if t.kind == "self_report" and t.status == "completed"), None)
    vals = ((sr.metrics or {}).get("values") or {}) if sr else {}
    if isinstance(vals.get("sleep"), int) and vals["sleep"] <= 3:
        out.append({"kind": "sleep", "route": "/explore/sleep", "title": "A wind-down for better sleep",
                    "because": "You said you slept badly last night."})
    if isinstance(vals.get("stress"), int) and vals["stress"] >= 7 or any(
            s.get("instrument_id") in ("gad7", "pss10", "k10") and s.get("band") in ("mild", "elevated")
            for s in screening):
        out.append({"kind": "stress", "route": "/explore/breathing", "title": "A short breathing practice",
                    "because": "Stress or worry came up in your answers."})
    if any(s.get("instrument_id") in ("phq9", "who5") and s.get("band") in ("mild", "elevated") for s in screening):
        out.append({"kind": "meditation", "route": "/explore/library?cat=meditation", "title": "A gentle guided meditation",
                    "because": "Your mood or wellbeing answers suggest a lift could help."})
        out.append({"kind": "yoga", "route": "/explore/library?cat=yoga", "title": "Gentle movement",
                    "because": "Light movement is one of the simplest ways to support mood."})
    scored = any(s.get("band") for s in screening)
    games = any(t.status == "completed" and t.kind in GAME_KINDS for t in tasks)
    if not out and not scored and games:
        out.append({"kind": "recheck", "route": "/assess", "title": "Repeat this in a few weeks",
                    "because": "These games compare you with your own earlier results, so repeating them is "
                               "what shows change."})
    elif not out and not scored:
        out.append({"kind": "recheck", "route": "/assess", "title": "Take a check when you're ready",
                    "because": "Most steps were left out this time, so this report can't say much yet."})
    elif not out:
        out.append({"kind": "recheck", "route": "/assess", "title": "Check in again in a few weeks",
                    "because": "Your answers did not raise any concerns. Repeating the check shows change over time."})
    return out


async def build(db: AsyncSession, run: AssessmentRun, tasks: list[AssessmentRunTask] | None = None) -> AssessmentReport:
    row = await db.get(AssessmentPathway, run.pathway_row_id)
    bp = pathways.parse(row.blueprint)
    tasks = tasks if tasks is not None else list((await db.execute(
        select(AssessmentRunTask).where(AssessmentRunTask.run_id == run.id)
        .order_by(AssessmentRunTask.position))).scalars().all())
    ids = [t.result_id for t in tasks if t.result_id]
    results = {}
    if ids:
        results = {r.id: r for r in (await db.execute(select(AssessmentResult)
                                                       .where(AssessmentResult.id.in_(ids)))).scalars().all()}
    screening = []
    for t in tasks:
        if t.kind != "questionnaire":
            continue
        r = results.get(t.result_id) if t.result_id else None
        prev = await service.previous_result(db, r) if r else None
        screening.append(_q_entry(t, r, prev))
    cognitive, speech_, av, self_rep = [], [], [], None
    for t in tasks:
        if t.kind == "questionnaire":
            continue
        if t.kind == "self_report":
            self_rep = {"status": t.status, "values": (t.metrics or {}).get("values") if t.status == "completed" else None}
            continue
        prev = await _previous_task(db, run, t) if t.status == "completed" else None
        e = _task_entry(t, bp, prev)
        if t.kind in ("speech_fluency", "speech_semantic"):
            speech_.append(e)
        elif t.kind == "video_interview":
            av.append(e)
        else:
            cognitive.append(e)
    missing = [{"task": t.task_key, "title": (bp.task(t.task_key).title if bp.task(t.task_key) else t.task_key),
                "modality": t.modality, "status": t.status, "reason": REASONS.get(t.reason, t.reason)}
               for t in tasks if t.status in ("skipped", "unavailable", "failed") and t.reason != "not_triggered"]
    low_quality = [{"task": t.task_key, "issues": (t.quality or {}).get("issues", [])}
                   for t in tasks if t.status == "completed" and (t.quality or {}).get("ok") is False]
    safety = run.safety_flag or any(s.get("safety") for s in screening)
    body = {
        "version": REPORT_VERSION,
        "pathway": {"id": bp.id, "version": bp.version, "name": bp.name, "mode": run.mode},
        "generated_at": utcnow().isoformat(),
        "safety": {"flag": safety, "resources": crisis_resources(run.language) if safety else []},
        "self_report": self_rep,
        "sections": {
            "screening": {"items": screening, "note": NOT_DIAGNOSIS},
            "cognitive": {"items": cognitive, "note": LAYER_NOTE["cognitive"]},
            "speech": {"items": speech_, "note": LAYER_NOTE["exploratory"]},
            "audiovisual": {"items": av, "note": LAYER_NOTE["exploratory"]},
        },
        "findings": {
            "validated": [{"title": s["title"], "band_label": s.get("band_label"), "code": s["code"]}
                          for s in screening if s.get("band")],
            "cognitive": [{"title": c["title"], "headline": c.get("headline")} for c in cognitive
                          if c["status"] == "completed"],
            "exploratory": [{"title": c["title"], "headline": c.get("headline")} for c in speech_ + av
                            if c["status"] == "completed"],
            "missing": missing,
            "data_quality": {"low_quality_tasks": low_quality,
                             "device_class": (run.device or {}).get("class")},
            "limitations": bp.limitations,
            "combined_score": None,  # deliberately none: not validated
        },
        "suggestions": _suggestions(screening, tasks, safety),
        "referral": bp.referral,
        "versions": {"pathway": bp.version, "rules": run.rules_version, "report": REPORT_VERSION,
                     "task_scoring": task_scoring.SCORING_VERSION},
    }
    rep = (await db.execute(select(AssessmentReport).where(AssessmentReport.run_id == run.id))).scalars().first()
    review = run.review_required or safety or any(s.get("review_recommended") for s in screening)
    if rep is None:
        rep = AssessmentReport(run_id=run.id, user_id=run.user_id, report_version=REPORT_VERSION, body=body,
                               requires_review=review)
        db.add(rep)
    else:
        rep.body, rep.report_version, rep.requires_review = body, REPORT_VERSION, review
    await db.flush()
    from . import processing

    await processing.enqueue(db, "narrative", rep.id)
    return rep


# ── Optional AI narrative ───────────────────────────────────────────────────
_BANNED = re.compile(r"\b(diagnos\w*|disorder|depressed|depression|anxiety disorder|bipolar|ptsd|adhd|"
                     r"schizo\w*|you have|you suffer|illness|patholog\w*|cure)\b", re.I)


def narrative_prompt(body: dict) -> list[dict]:
    f = body["findings"]
    facts = {
        "pathway": body["pathway"]["name"],
        "screening_results": [{"check": s["title"], "range": s.get("band_label")} for s in
                              body["sections"]["screening"]["items"] if s.get("band_label")],
        "steps_completed": [c["title"] for c in f["cognitive"] + f["exploratory"]],
        "steps_left_out": [m["title"] for m in f["missing"]],
        "suggestions": [s["title"] for s in body["suggestions"]],
    }
    return [
        {"role": "system", "content": (
            "You write a short, warm summary of a wellbeing assessment for the person who took it. Use only the "
            "facts given. Only describe steps listed in steps_completed and checks in screening_results; the "
            "person did NOT do anything in steps_left_out, so never say or imply they did. If little was "
            "completed, say so plainly. Never diagnose, never name a disorder, never give numbers or scores, "
            "never add advice that is not in the suggestions. Reply with JSON only: {\"summary\": string (max 60 "
            "words), \"highlights\": [up to 3 short strings], \"next_steps\": [up to 3 short strings]}.")},
        {"role": "user", "content": json.dumps(facts)},
    ]


# Words a summary may only use when that kind of step was actually completed.
_GAME_WORDS = re.compile(r"\b(cognitive|games?|puzzles?|memory|patterns?|visual|auditory|"
                         r"listening|tones?|shapes?)\b", re.I)
_RECORDING_WORDS = re.compile(r"\b(speak\w*|speech|voice|talk\w*|conversation\w*|video|camera|"
                              r"recording\w*|retell\w*)\b", re.I)
_SCREENING_DONE = re.compile(r"\b(answers?|questionnaires?|responses?)\b", re.I)


def validate_narrative(text: str, body: dict | None = None) -> dict | None:
    try:
        start, end = text.index("{"), text.rindex("}") + 1
        d = json.loads(text[start:end])
    except (ValueError, json.JSONDecodeError):
        return None
    if not isinstance(d, dict) or not isinstance(d.get("summary"), str):
        return None
    out = {"summary": d["summary"].strip()[:500],
           "highlights": [str(x)[:160] for x in d.get("highlights", []) if isinstance(x, str)][:3],
           "next_steps": [str(x)[:160] for x in d.get("next_steps", []) if isinstance(x, str)][:3]}
    blob = " ".join([out["summary"], *out["highlights"], *out["next_steps"]])
    if not out["summary"] or re.search(r"\d", blob) or _BANNED.search(blob):
        return None
    if body is not None and not _grounded(blob, body["findings"]):
        return None
    return out


def _grounded(blob: str, f: dict) -> bool:
    """Reject wording about kinds of step the person never completed (small models invent them)."""
    if _GAME_WORDS.search(blob) and not f.get("cognitive"):
        return False
    if _RECORDING_WORDS.search(blob) and not f.get("exploratory"):
        return False
    if _SCREENING_DONE.search(blob) and not f.get("validated"):
        return False
    return True


async def write_narrative(db: AsyncSession, report_id: uuid.UUID) -> str:
    from app.ai import llm
    from app.core.config import settings
    from app.modules.consent.models import Purpose
    from app.modules.consent.service import has_consent

    rep = await db.get(AssessmentReport, report_id)
    if rep is None or rep.narrative is not None:
        return "skipped"
    if not await has_consent(db, rep.user_id, Purpose.ai_processing):
        return "no_consent"
    try:
        text = await llm.chat(narrative_prompt(rep.body), temperature=0.3, max_tokens=300)
    except Exception as e:  # AiUnavailable or timeout: the report stands without it
        log.info("narrative skipped: %s", type(e).__name__)
        return "ai_unavailable"
    n = validate_narrative(text, rep.body)
    if n is None:
        return "rejected"
    rep.narrative = n | {"label": "Written by AI from your results. Not a clinician."}
    rep.narrative_model = settings.chat_model
    return "written"
