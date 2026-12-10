"""Adaptive rules: a small, closed condition language evaluated by plain code.
No expressions are executed, so a blueprint can never run code.

Conditions (a dict with exactly one of these forms):

    {"safety": true}                                   a safety response anywhere in the run
    {"mode_in": ["quick", ...]}
    {"modality": "microphone", "in": ["denied", ...]}  device / permission state
    {"consent": "video", "is": false}                  run-level consent choice
    {"task": "<key>", "status_in": ["failed", ...]}
    {"task": "<key>", "quality": "low"}               the task's quality check failed
    {"result": "<task key>", "band_in": ["elevated"]}  a questionnaire task's band
    {"result": "<task key>", "domain": "mood", "band_in": [...]}
    {"all": [cond, ...]}, {"any": [cond, ...]}, {"not": cond}

Actions:

    {"action": "include", "task": "<key>"}   run a conditional task
    {"action": "skip", "task": "<key>", "reason": "..."}
    {"action": "offer_retry", "task": "<key>"}
    {"action": "require_review"}              the run ends in REQUIRES_CLINICAL_REVIEW

Rules change which tasks run; they never change how anything is scored,
and they cannot switch the safety response off (that is not a rule)."""

from dataclasses import dataclass, field
from typing import Any, Literal

from pydantic import BaseModel, Field, field_validator

ACTIONS = ("include", "skip", "offer_retry", "require_review")
MODALITY_STATES = ("available", "denied", "unsupported", "declined", "unknown")
TASK_STATES = ("pending", "active", "completed", "skipped", "unavailable", "failed", "processing")
BANDS = ("typical", "mild", "elevated")
_LEAVES = ("safety", "mode_in", "modality", "consent", "task", "result")


def validate_condition(c: Any, depth: int = 0) -> None:
    if depth > 6:
        raise ValueError("condition nested too deeply")
    if not isinstance(c, dict) or not c:
        raise ValueError("a condition must be an object")
    if "all" in c or "any" in c:
        (k,) = [k for k in ("all", "any") if k in c]
        if len(c) != 1 or not isinstance(c[k], list) or not c[k]:
            raise ValueError(f"'{k}' takes a non-empty list")
        for x in c[k]:
            validate_condition(x, depth + 1)
        return
    if "not" in c:
        if len(c) != 1:
            raise ValueError("'not' stands alone")
        validate_condition(c["not"], depth + 1)
        return
    lead = [k for k in _LEAVES if k in c]
    if len(lead) != 1:
        raise ValueError(f"unknown condition {sorted(c)}")
    k = lead[0]
    allowed = {"safety": {"safety"}, "mode_in": {"mode_in"}, "modality": {"modality", "in"},
               "consent": {"consent", "is"}, "task": {"task", "status_in", "quality"},
               "result": {"result", "band_in", "domain"}}[k]
    if set(c) - allowed:
        raise ValueError(f"unexpected keys {sorted(set(c) - allowed)} in {k} condition")
    if k == "safety" and c["safety"] is not True:
        raise ValueError("safety condition is {'safety': true}")
    if k == "modality":
        if c["modality"] not in ("microphone", "camera", "speaker") or not set(c.get("in", [])) <= set(MODALITY_STATES):
            raise ValueError("modality condition: microphone|camera|speaker with states in " + str(MODALITY_STATES))
    if k == "consent" and (c["consent"] not in ("audio", "video", "keep_recordings") or not isinstance(c.get("is"), bool)):
        raise ValueError("consent condition: audio|video|keep_recordings with is: true|false")
    if k == "task":
        if "status_in" in c and not set(c["status_in"]) <= set(TASK_STATES):
            raise ValueError("unknown task status")
        if "quality" in c and c["quality"] != "low":
            raise ValueError("task quality condition is 'low'")
        if "status_in" not in c and "quality" not in c:
            raise ValueError("task condition needs status_in or quality")
    if k == "result" and (not c.get("band_in") or not set(c["band_in"]) <= set(BANDS)):
        raise ValueError("result condition needs band_in from " + str(BANDS))
    if k == "mode_in" and not set(c["mode_in"]) <= {"quick", "standard", "comprehensive"}:
        raise ValueError("unknown mode")


def condition_tasks(c: dict) -> set[str]:
    if "all" in c or "any" in c:
        return set().union(*(condition_tasks(x) for x in c.get("all", c.get("any"))))
    if "not" in c:
        return condition_tasks(c["not"])
    if "task" in c:
        return {c["task"]}
    if "result" in c:
        return {c["result"]}
    return set()


class Then(BaseModel):
    action: Literal["include", "skip", "offer_retry", "require_review"]
    task: str | None = None
    reason: str | None = Field(default=None, max_length=60)

    @field_validator("task")
    @classmethod
    def _t(cls, v):
        return v


class Rule(BaseModel):
    id: str = Field(pattern=r"^[a-z][a-z0-9_]{1,59}$")
    when: dict
    then: Then
    note: str = ""  # clinical rationale, shown in the admin review

    @field_validator("when")
    @classmethod
    def _when(cls, v):
        validate_condition(v)
        return v

    def task_keys(self) -> set[str]:
        keys = condition_tasks(self.when)
        if self.then.task:
            keys.add(self.then.task)
        if self.then.action in ("include", "skip", "offer_retry") and not self.then.task:
            raise ValueError(f"rule {self.id}: {self.then.action} needs a task")
        return keys


@dataclass
class Facts:
    """What rules may look at. Built by the orchestrator from stored rows."""

    mode: str
    safety: bool = False
    modalities: dict[str, str] = field(default_factory=dict)
    consents: dict[str, bool] = field(default_factory=dict)
    task_status: dict[str, str] = field(default_factory=dict)
    task_quality_low: set[str] = field(default_factory=set)
    results: dict[str, dict] = field(default_factory=dict)  # task key → {"band": .., "domains": {name: band}}


def holds(c: dict, f: Facts) -> bool:
    if "all" in c:
        return all(holds(x, f) for x in c["all"])
    if "any" in c:
        return any(holds(x, f) for x in c["any"])
    if "not" in c:
        return not holds(c["not"], f)
    if "safety" in c:
        return f.safety
    if "mode_in" in c:
        return f.mode in c["mode_in"]
    if "modality" in c:
        return f.modalities.get(c["modality"], "unknown") in c["in"]
    if "consent" in c:
        return bool(f.consents.get(c["consent"], False)) == c["is"]
    if "task" in c:
        if "quality" in c:
            return c["task"] in f.task_quality_low
        return f.task_status.get(c["task"], "pending") in c["status_in"]
    if "result" in c:
        r = f.results.get(c["result"])
        if r is None:  # no result yet (or none possible): the rule does not fire
            return False
        band = r.get("domains", {}).get(c["domain"]) if "domain" in c else r.get("band")
        return band in c["band_in"]
    return False


def evaluate(rules: list[Rule], f: Facts) -> list[Rule]:
    """Rules whose condition holds, in blueprint order."""
    return [r for r in rules if holds(r.when, f)]
