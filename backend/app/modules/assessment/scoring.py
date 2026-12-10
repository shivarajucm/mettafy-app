"""Deterministic, tested scoring (blueprint §6.3: never an LLM).

* Reverse-scored items are flipped within their own option range.
* The official total is the sum of item values. Bands are worked out on a
  difficulty-oriented score (`max − total` when higher is better), so one
  neutral range (typical, somewhat elevated, elevated) fits every check.
* `report` gives the score in the instrument's own published form: the total,
  the average of the items (BRS, 1–5) or a percentage (WHO-5, raw × 4).
  Averages are compared exactly (Fractions), never as rounded decimals.
* Rule-scored screenings (PC-PTSD-5, MDQ, ASRS Part A) apply their published
  criteria. A positive screen is "elevated" and suggests a professional
  review; a negative one is "typical".
* A result is only produced from a complete set of applicable answers. An
  entry ("gate") question answered "No" makes the questions after it not
  applicable. Multi-area checks (the wellbeing check) allow skipped items and
  need three of four answers in an area before saying anything about it.
* Any item-level safety response sets `safety_flag`, which forces the outcome
  to a professional review."""

import math
from dataclasses import asdict, dataclass, field
from fractions import Fraction

from .registry import Instrument

# Area mean thresholds for the wellbeing check (0–4 difficulty scale).
DOMAIN_TYPICAL_BELOW = 1.5
DOMAIN_MILD_BELOW = 2.5
DOMAIN_MIN_SHARE = 0.75
DOMAIN_REVIEW_COUNT = 3  # this many elevated areas → professional review

_ORDER = {"typical": 0, "mild": 1, "elevated": 2}


class ScoringError(ValueError):
    """An answer that the instrument does not allow."""


@dataclass
class DomainScore:
    name: str
    band: str | None
    answered: int
    mean: float | None = None
    # Published subscale score (DASS-21: item sum × 2) and its range.
    score: int | None = None
    max_score: int | None = None


@dataclass
class Reported:
    """The score as the instrument's scoring guide reports it."""

    value: float
    min: float
    max: float
    unit: str  # total | mean | percent | count


@dataclass
class ScoreResult:
    answered: int
    total: int  # number of questions that apply
    skipped: int
    complete: bool
    score: int | None = None
    max_score: int | None = None
    min_score: int = 0
    band: str | None = None
    review_recommended: bool = False
    safety_flag: bool = False
    domains: list[DomainScore] = field(default_factory=list)
    reported: Reported | None = None
    # Which screening criteria were met (rule-scored checks), or "gate_closed".
    criteria: list[str] = field(default_factory=list)
    # Answer to the unscored daily-life question (PHQ-9 / GAD-7), if given.
    functional: int | None = None

    @property
    def outcome(self) -> str:
        if not self.complete or self.band is None:
            return "incomplete"
        if self.review_recommended or self.safety_flag:
            return "review"
        return self.band

    def to_dict(self) -> dict:
        d = asdict(self)
        d["outcome"] = self.outcome
        return d


def _min(ins: Instrument, i: int) -> int:
    return min(o.value for o in ins.options_for(i))


def _max(ins: Instrument, i: int) -> int:
    return max(o.value for o in ins.options_for(i))


def validate_answer(ins: Instrument, index: int, value: int) -> None:
    """Locked checks are refused by the API before a session exists; scoring
    itself only needs the items."""
    if not ins.items:
        raise ScoringError("This check is not available yet")
    if not 0 <= index < len(ins.items):
        raise ScoringError("That question is not part of this check")
    if value not in {o.value for o in ins.options_for(index)}:
        raise ScoringError("That answer is not one of the options for this question")


def can_skip(ins: Instrument, index: int) -> bool:
    return 0 <= index < len(ins.items) and ins.items[index].skippable


def item_value(ins: Instrument, index: int, raw: int) -> int:
    """Item value after reverse scoring."""
    if not ins.items[index].reverse:
        return raw
    return _min(ins, index) + _max(ins, index) - raw


def is_safety_response(ins: Instrument, index: int, raw: int) -> bool:
    """True when `raw` on item `index` is a safety response (e.g. PHQ-9 item 9 > 0)."""
    return 0 <= index < len(ins.items) and ins.items[index].safety and raw > _min(ins, index)


def applicable(ins: Instrument, answers: dict[int, int]) -> list[int]:
    """Indexes of the questions that apply to these answers: nothing after an
    entry question answered with its lowest option, and an `ask_if_any`
    question only once an earlier scored answer is above its lowest option."""
    out = []
    for i, q in enumerate(ins.items):
        if q.ask_if_any and not any(
                j < i and ins.items[j].scored and v > _min(ins, j) for j, v in answers.items()):
            continue
        out.append(i)
        if q.gate and i in answers and answers[i] == _min(ins, i):
            break
    return out


def applicable_count(ins: Instrument, answers: dict[int, int]) -> int:
    return len(applicable(ins, answers))


def band_for(ins: Instrument, severity: int | Fraction) -> str:
    if severity <= ins.cuts[0]:
        return "typical"
    if severity <= ins.cuts[1]:
        return "mild"
    return "elevated"


def _reported(ins: Instrument, total: int, min_total: int, max_total: int) -> Reported:
    n = len(ins.scored_items)
    if ins.report == "mean":
        return Reported(round(total / n, 2), round(min_total / n, 2), round(max_total / n, 2), "mean")
    if ins.report == "percent":
        # WHO-5: raw 0–25 × 4. Generalised to any range as a share of it.
        span = max_total - min_total
        return Reported(round(100 * (total - min_total) / span, 2), 0, 100, "percent")
    return Reported(total, min_total, max_total, "total")


def score(ins: Instrument, answers: dict[int, int], skipped: set[int] | frozenset[int] = frozenset(),
          *, safety_flag: bool = False) -> ScoreResult:
    """Scores answers keyed by item index. `safety_flag` carries a safety
    response given earlier in the session (it is never cleared by changing
    the answer)."""
    for i, v in answers.items():
        validate_answer(ins, i, v)
    skipped = {i for i in skipped if i not in answers}
    for i in skipped:
        if not can_skip(ins, i):
            raise ScoringError("That question cannot be skipped")
    safety = safety_flag or any(is_safety_response(ins, i, v) for i, v in answers.items())
    if ins.domains:
        return _score_domains(ins, answers, skipped, safety)
    if ins.method == "subscales":
        return _score_subscales(ins, answers, safety)
    if ins.method != "bands":
        return _score_rule(ins, answers, safety)

    scored = ins.scored_items
    apply = set(applicable(ins, answers))
    used = {i: v for i, v in answers.items() if i in apply}
    n = len(scored)
    complete = n > 0 and all(i in used for i in scored)
    functional = next((v for i, v in used.items() if not ins.items[i].scored), None)
    if not complete:
        return ScoreResult(answered=len(used), total=len(apply), skipped=len(skipped & apply), complete=False,
                           safety_flag=safety)
    max_total = sum(_max(ins, i) for i in scored)
    min_total = sum(_min(ins, i) for i in scored)
    total = sum(item_value(ins, i, used[i]) for i in scored)
    if ins.report == "mean":
        mean = Fraction(total, n)
        hi = Fraction(max_total, n)
        lo = Fraction(min_total, n)
        severity: int | Fraction = (hi + lo - mean) if ins.higher_is_better else mean
    else:
        severity = max_total - total if ins.higher_is_better else total
    review = ins.review_at is not None and severity >= ins.review_at
    return ScoreResult(
        answered=len(used), total=len(apply), skipped=len(skipped & apply), complete=True, score=total,
        max_score=max_total, min_score=min_total, band=band_for(ins, severity),
        review_recommended=review, safety_flag=safety, reported=_reported(ins, total, min_total, max_total),
        functional=functional,
    )


# ── Rule-scored screenings ──────────────────────────────────────────────────
def _score_rule(ins: Instrument, answers: dict[int, int], safety: bool) -> ScoreResult:
    apply = set(applicable(ins, answers))
    n = len(apply)
    used = {i: v for i, v in answers.items() if i in apply}
    if n == 0 or len(used) < n:
        return ScoreResult(answered=len(used), total=n, skipped=0, complete=False, safety_flag=safety)
    rule = {"pcptsd5": _pcptsd5, "mdq": _mdq, "asrs": _asrs}.get(ins.method)
    if rule is None:
        raise ScoringError(f"Unknown scoring method {ins.method!r}")
    count, top, positive, criteria = rule(ins, used)
    return ScoreResult(
        answered=len(used), total=n, skipped=0, complete=True, score=count, min_score=0, max_score=top,
        band="elevated" if positive else "typical", review_recommended=positive, safety_flag=safety,
        reported=Reported(count, 0, top, "count"), criteria=criteria,
    )


def _pcptsd5(ins: Instrument, a: dict[int, int]) -> tuple[int, int, bool, list[str]]:
    """PC-PTSD-5: entry question, then 5 yes/no questions. Positive at
    `positive_at` (3) or more "Yes". "No" to the entry question: negative."""
    symptoms = [i for i, q in enumerate(ins.items) if not q.gate]
    gate = next(i for i, q in enumerate(ins.items) if q.gate)
    if a[gate] == _min(ins, gate):
        return 0, len(symptoms), False, ["gate_closed"]
    count = sum(1 for i in symptoms if a[i] == 1)
    positive = count >= ins.positive_at
    return count, len(symptoms), positive, ["symptom_count_met"] if positive else []


def _mdq(ins: Instrument, a: dict[int, int]) -> tuple[int, int, bool, list[str]]:
    """MDQ: positive only when all three parts are met — `positive_at` (7) or
    more of the 13 "Yes", "Yes" to several in the same period, and a
    moderate or serious problem."""
    part1 = range(13)
    same_period, problem = 13, 14
    count = sum(1 for i in part1 if a[i] == 1)
    criteria = []
    if count >= ins.positive_at:
        criteria.append("symptom_count_met")
    if a[same_period] == 1:
        criteria.append("same_period")
    if a[problem] >= 2:
        criteria.append("moderate_or_serious_problem")
    return count, len(part1), len(criteria) == 3, criteria


def _asrs(ins: Instrument, a: dict[int, int]) -> tuple[int, int, bool, list[str]]:
    """ASRS v1.1 Part A: count items at or above their own threshold;
    `positive_at` (4) or more is a positive screen."""
    count = sum(1 for i, q in enumerate(ins.items) if a[i] >= q.threshold)
    positive = count >= ins.positive_at
    return count, len(ins.items), positive, ["symptom_count_met"] if positive else []


# ── Subscale instruments (DASS-21) ──────────────────────────────────────────
def _score_subscales(ins: Instrument, answers: dict[int, int], safety: bool) -> ScoreResult:
    """Each subscale is scored on its own (item sum × multiplier) and banded
    with its own published ranges. Every item is needed: the scoring guide
    does not cover missing answers here, so no subscale is shown from a
    partial set. The overall band is the highest subscale band; there is no
    combined score."""
    n = len(ins.items)
    if n == 0 or any(i not in answers for i in range(n)):
        return ScoreResult(answered=len(answers), total=n, skipped=0, complete=False, safety_flag=safety)
    domains: list[DomainScore] = []
    review = False
    for area, typical_to, mild_to, review_at in ins.subscales:
        idx = [i for i, q in enumerate(ins.items) if q.domain == area]
        value = sum(item_value(ins, i, answers[i]) for i in idx) * ins.multiplier
        top = sum(_max(ins, i) for i in idx) * ins.multiplier
        band = "typical" if value <= typical_to else "mild" if value <= mild_to else "elevated"
        review = review or value >= review_at
        domains.append(DomainScore(area, band, len(idx), score=value, max_score=top))
    overall = max((d.band for d in domains), key=lambda b: _ORDER[b])
    return ScoreResult(answered=n, total=n, skipped=0, complete=True, band=overall, review_recommended=review,
                       safety_flag=safety, domains=domains)


# ── Multi-area checks ───────────────────────────────────────────────────────
def _score_domains(ins: Instrument, answers: dict[int, int], skipped: set[int], safety: bool) -> ScoreResult:
    n = len(ins.items)
    visited = set(answers) | skipped
    complete = n > 0 and len(visited) >= n
    domains: list[DomainScore] = []
    for d in ins.domains:
        idx = [i for i in range(n) if ins.items[i].domain == d]
        got = [item_value(ins, i, answers[i]) for i in idx if i in answers]
        enough = len(got) >= math.ceil(len(idx) * DOMAIN_MIN_SHARE)
        band = mean = None
        if enough and got:
            mean = sum(got) / len(got)
            band = ("typical" if mean < DOMAIN_TYPICAL_BELOW
                    else "mild" if mean < DOMAIN_MILD_BELOW else "elevated")
        domains.append(DomainScore(d, band, len(got), round(mean, 2) if mean is not None else None))
    banded = [d for d in domains if d.band is not None]
    overall = None
    if complete and banded:
        overall = max((d.band for d in banded), key=lambda b: _ORDER[b])
    elevated = sum(1 for d in banded if d.band == "elevated")
    return ScoreResult(
        answered=len(answers), total=n, skipped=len(skipped), complete=complete and overall is not None,
        band=overall, review_recommended=elevated >= DOMAIN_REVIEW_COUNT, safety_flag=safety, domains=domains,
    )
