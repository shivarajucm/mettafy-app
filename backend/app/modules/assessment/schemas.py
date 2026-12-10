import uuid
from fractions import Fraction

from pydantic import BaseModel, Field

from .registry import BAND_LABELS, Instrument
from .wording import Wording


class StartConsents(BaseModel):
    """Ticks from the details screen. The first two are required."""

    screening_ack: bool = False  # "I understand this is a screening, not a diagnosis"
    processing: bool = False  # "Process my answers to show my result"
    share: bool = False  # optional: share the result with my professional


class StartIn(BaseModel):
    instrument_id: str = Field(max_length=40)
    consents: StartConsents = StartConsents()
    share_with: uuid.UUID | None = None  # professional user id when `share` is ticked


class AnswerIn(BaseModel):
    value: int
    position: int | None = Field(default=None, ge=0)  # where the person is now


class PositionIn(BaseModel):
    position: int = Field(ge=0)


class ShareIn(BaseModel):
    professional_id: uuid.UUID | None = None
    confirm: bool = False  # the explicit "I agree to share" tick


def _opts(opts, labels: tuple[str, ...] | None = None) -> list[dict] | None:
    if opts is None:
        return None
    return [{"label": labels[n] if labels else o.label, "value": o.value} for n, o in enumerate(opts)]


def _num(v: int | Fraction) -> int | float:
    return v if isinstance(v, int) else float(v)


def instrument_out(i: Instrument, *, items: bool = True, wording: Wording | None = None) -> dict:
    """`wording`: the approved text (and its language) to show, when loaded.
    Without it, licensed items read `[LICENSED ITEM TEXT]`."""
    w = wording
    out = {
        "id": i.id,
        "title": i.title,
        "short_title": i.short_title,
        "area": i.area,
        "code": i.code,
        "minutes": i.minutes,
        "timeframe": i.timeframe,
        "stem": (w.stem if w and w.stem else i.stem),
        "summary": i.summary,
        "concern": i.concern,
        "why": i.why,
        "version": i.version,
        "scoring_version": i.scoring_version,
        "interpretation_version": i.interpretation_version,
        "language": w.language if w else i.language,
        "licensed": i.licensed,
        "wording_loaded": w is not None,
        "attribution": w.attribution if w else "",
        "locked": i.locked,
        "question_count": i.count,
        "allows_skip": i.allows_skip,
        "domains": list(i.domains),
        "higher_is_better": i.higher_is_better,
        "cuts": [_num(c) for c in i.cuts],
        "review_at": i.review_at,
        "report": i.report,
        "method": i.method,
        "positive_at": i.positive_at,
        "review_status": i.review_status,
        "bands": [{"key": k, "label": v} for k, v in BAND_LABELS.items()],
    }
    if items and not i.locked:
        out["scale"] = _opts(i.scale, w.scale if w else None)
        out["items"] = [
            {"index": n, "text": w.items[n] if w else q.text, "topic": q.topic, "why": q.why,
             "skippable": q.skippable, "safety": q.safety, "reverse": q.reverse, "domain": q.domain,
             "gate": q.gate, "threshold": q.threshold, "scored": q.scored, "ask_if_any": q.ask_if_any,
             "options": _opts(q.options, w.item_options.get(n) if w else None)}
            for n, q in enumerate(i.items)
        ]
    return out
