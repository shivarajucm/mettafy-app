"""Assessment pathways: versioned blueprints (docs/ASSESSMENT_ENGINE.md).

A blueprint is data, not screens: stages of tasks, which modes include each
task, the media it needs and the adaptive rules. The app renders any
blueprint; the server decides the order, applies the rules and scores.

The built-in blueprints below are version 1 drafts. They are seeded into
`assessment_pathways` (status "draft") and, like the instruments, need a
named clinical reviewer's approval before they can be published; in
production only published pathways are offered. Admins can add new versions
(JSON validated by `Blueprint`).

Names are neutral on purpose: a pathway describes what it looks at, never a
disorder. Durations are product targets to be checked in pilot testing."""

import hashlib
import json
from typing import Literal

from pydantic import BaseModel, Field, field_validator, model_validator

from . import registry
from .rules import Rule

MODES = ("quick", "standard", "comprehensive")
MODALITIES = ("questionnaire", "self_report", "visual", "audio", "audiovisual")
# What a task result is, which decides where it may appear in the report.
LAYERS = ("screening", "self_report", "cognitive", "exploratory")
KINDS: dict[str, tuple[str, str]] = {  # kind → (modality, layer)
    "questionnaire": ("questionnaire", "screening"),
    "self_report": ("self_report", "self_report"),
    "visual_attention": ("visual", "cognitive"),
    "visual_memory": ("visual", "cognitive"),
    "pattern_recognition": ("visual", "cognitive"),
    "task_switching": ("visual", "cognitive"),
    "emotion_recognition": ("visual", "exploratory"),
    "auditory_attention": ("audio", "cognitive"),
    "speech_fluency": ("audio", "exploratory"),
    "speech_semantic": ("audio", "exploratory"),
    "video_interview": ("audiovisual", "exploratory"),
}
# Device capability each modality needs (orchestrator checks it).
NEEDS = {"audio_record": "microphone", "speaker": "speaker", "camera": "camera"}
KIND_NEEDS: dict[str, tuple[str, ...]] = {
    "auditory_attention": ("speaker",),
    "speech_fluency": ("microphone",),
    "speech_semantic": ("microphone",),
    "video_interview": ("camera", "microphone"),
}
# Consent purpose each kind needs (consent module), on top of the run consent.
KIND_CONSENT: dict[str, str] = {"speech_fluency": "audio", "speech_semantic": "audio", "video_interview": "video"}


class MediaRef(BaseModel):
    collection: str
    version: int | None = None  # None = the published version when the run starts (then pinned)


class Task(BaseModel):
    key: str = Field(pattern=r"^[a-z][a-z0-9_]{1,59}$")
    kind: str
    title: str
    why: str  # shown before the task: why it is asked
    minutes: float = Field(gt=0, le=30)
    modes: list[Literal["quick", "standard", "comprehensive"]] = Field(default_factory=lambda: list(MODES))
    required: bool = True  # the pathway's result needs it (unless its modality is unavailable)
    declinable: bool = False  # the person may choose to leave it out
    conditional: bool = False  # only runs when a rule includes it
    instrument_id: str | None = None
    media: MediaRef | None = None
    params: dict = Field(default_factory=dict)

    @field_validator("kind")
    @classmethod
    def _kind(cls, v: str) -> str:
        if v not in KINDS:
            raise ValueError(f"unknown task kind {v!r}")
        return v

    @model_validator(mode="after")
    def _instrument(self):
        if self.kind == "questionnaire":
            if not self.instrument_id or registry.get(self.instrument_id) is None:
                raise ValueError(f"task {self.key}: questionnaire needs a known instrument_id")
        elif self.instrument_id:
            raise ValueError(f"task {self.key}: only questionnaires have an instrument_id")
        if self.kind in ("emotion_recognition", "auditory_attention") and self.media is None:
            raise ValueError(f"task {self.key}: {self.kind} needs a media collection")
        return self

    @property
    def modality(self) -> str:
        return KINDS[self.kind][0]

    @property
    def layer(self) -> str:
        return KINDS[self.kind][1]


class Stage(BaseModel):
    key: str = Field(pattern=r"^[a-z][a-z0-9_]{1,59}$")
    title: str
    intro: str
    tasks: list[Task]


class Blueprint(BaseModel):
    id: str = Field(pattern=r"^[a-z][a-z0-9_]{1,59}$")
    version: str = Field(pattern=r"^\d+(\.\d+)*$")
    name: str
    objective: str
    measures: list[str]
    intended_use: str
    population: str = "Adults aged 18 and over"
    min_age: int = 18
    modes: list[Literal["quick", "standard", "comprehensive"]]
    default_mode: Literal["quick", "standard", "comprehensive"] = "standard"
    preparation: list[str]
    limitations: list[str]
    referral: str
    languages: list[str] = Field(default_factory=lambda: ["en"])
    access: Literal["free", "pro"] = "free"  # entitlement only; never changes scoring
    clinician_assisted: bool = False
    stages: list[Stage]
    rules: list[Rule] = Field(default_factory=list)
    rules_version: str = "1"
    report: dict = Field(default_factory=dict)  # {"sections": [...]} optional overrides

    @model_validator(mode="after")
    def _consistent(self):
        keys = [t.key for s in self.stages for t in s.tasks]
        if len(keys) != len(set(keys)):
            raise ValueError("task keys must be unique within a pathway")
        if len({s.key for s in self.stages}) != len(self.stages):
            raise ValueError("stage keys must be unique")
        known = set(keys)
        for r in self.rules:
            for k in r.task_keys():
                if k not in known:
                    raise ValueError(f"rule {r.id} refers to unknown task {k!r}")
        if self.default_mode not in self.modes:
            raise ValueError("default_mode must be one of modes")
        for t in self.tasks():
            if not set(t.modes) & set(self.modes):
                raise ValueError(f"task {t.key} is in none of the pathway's modes")
        return self

    def tasks(self) -> list[Task]:
        return [t for s in self.stages for t in s.tasks]

    def task(self, key: str) -> Task | None:
        return next((t for t in self.tasks() if t.key == key), None)

    def stage_of(self, key: str) -> Stage | None:
        return next((s for s in self.stages if any(t.key == key for t in s.tasks)), None)

    def minutes(self, mode: str) -> float:
        return round(sum(t.minutes for t in self.tasks() if mode in t.modes and not t.conditional), 1)

    def modalities(self, mode: str | None = None) -> dict[str, list[str]]:
        """{"required": [...], "optional": [...]} modalities for a mode."""
        req, opt = set(), set()
        for t in self.tasks():
            if mode and mode not in t.modes:
                continue
            (req if t.required and not t.declinable and not t.conditional else opt).add(t.modality)
        return {"required": sorted(req), "optional": sorted(opt - req)}


def checksum(bp: dict) -> str:
    return hashlib.sha256(json.dumps(bp, sort_keys=True, separators=(",", ":")).encode()).hexdigest()


def parse(data: dict) -> Blueprint:
    return Blueprint.model_validate(data)


# ── Built-in task templates ─────────────────────────────────────────────────
def _q(key: str, instrument_id: str, *, modes=MODES, required=True, conditional=False) -> dict:
    ins = registry.get(instrument_id)
    return {"key": key, "kind": "questionnaire", "instrument_id": instrument_id, "title": ins.title,
            "why": ins.why, "minutes": ins.minutes, "modes": list(modes), "required": required,
            "conditional": conditional}


SELF_REPORT = {
    "key": "right_now", "kind": "self_report", "title": "How you are right now", "minutes": 0.5,
    "why": "A quick note on today, so the rest of your results are read in context.",
    "params": {"version": "1", "items": [
        {"key": "mood", "label": "How is your mood right now?", "min": 0, "max": 10,
         "low": "Very low", "high": "Very good"},
        {"key": "energy", "label": "How is your energy?", "min": 0, "max": 10, "low": "Exhausted",
         "high": "Full of energy"},
        {"key": "sleep", "label": "How well did you sleep last night?", "min": 0, "max": 10, "low": "Very badly",
         "high": "Very well"},
        {"key": "stress", "label": "How stressed do you feel today?", "min": 0, "max": 10, "low": "Not at all",
         "high": "Extremely"},
    ]},
}


def _visual(kind: str, key: str, title: str, why: str, minutes: float, modes=MODES, **params) -> dict:
    return {"key": key, "kind": kind, "title": title, "why": why, "minutes": minutes, "modes": list(modes),
            "params": params}


VISUAL_ATTENTION = _visual(
    "visual_attention", "focus_taps", "Spot the target",
    "Tap when the target shape appears and hold back for the others. It looks at attention and response speed.",
    2, trials=40, target_share=0.3, stimulus_ms=700, gap_ms=(700, 1300))
VISUAL_MEMORY = _visual(
    "visual_memory", "shape_memory", "Remember the shapes",
    "Look at a few shapes, then pick them out again, now and a little later. It looks at short-term visual memory.",
    2.5, set_size=6, show_ms=1200, choices=12, delay_s=60)
PATTERNS = _visual(
    "pattern_recognition", "patterns", "Complete the pattern",
    "Find the piece that completes each pattern. It looks at visual reasoning.", 3, items=8, time_limit_s=45)
SWITCHING = _visual(
    "task_switching", "switching", "Switch the rule",
    "Sort shapes by colour or by shape, as the cue says. It looks at how easily attention shifts between rules.",
    3, trials=48, switch_share=0.4)
EMOTIONS = {
    "key": "faces", "kind": "emotion_recognition", "title": "Read the expression", "minutes": 2.5,
    "why": "Pick the word that fits each face. It looks at recognising expressions, not at how you feel.",
    "declinable": True, "media": {"collection": "faces-core"}, "params": {"trials": 24, "show_ms": 2500},
}
TONES = {
    "key": "tone_taps", "kind": "auditory_attention", "title": "Listen for the high tone", "minutes": 2.5,
    "why": "Tap when you hear the high tone and let the low tones pass. It looks at listening attention.",
    "media": {"collection": "auditory-tones"}, "params": {"trials": 40, "target_share": 0.3, "gap_ms": [900, 1500]},
}
SPEECH_FLUENCY = {
    "key": "talk_freely", "kind": "speech_fluency", "title": "Talk about a familiar topic", "minutes": 1.5,
    "why": ("Talk for about a minute about something you know well. We measure timing, such as pauses and pace, "
            "not what you say."),
    "declinable": True,
    "params": {"seconds": 60, "min_seconds": 20, "prompts": [
        "Describe a place you know well, such as your home town or a favourite spot.",
        "Talk about how you usually spend a weekend.",
        "Describe a meal you like to cook or eat, step by step."]},
}
SPEECH_SEMANTIC = {
    "key": "retell", "kind": "speech_semantic", "title": "Retell a short story", "minutes": 2,
    "why": "Listen to or read a short story, then retell it in your own words. It looks at how speech is organised.",
    "declinable": True, "modes": ["comprehensive"],
    "params": {"seconds": 90, "min_seconds": 20, "story_id": "market-v1", "story": (
        "Asha went to the market early on Saturday to buy vegetables for her grandmother. On the way she "
        "met her friend Ravi, who had lost his bicycle key. They walked back along the road together and "
        "found the key near the bus stop. Ravi thanked her and gave her a ride to the market, where she "
        "bought tomatoes, beans and a bunch of fresh coriander.")},
}
VIDEO_INTERVIEW = {
    "key": "interview", "kind": "video_interview", "title": "A short video conversation", "minutes": 4,
    "why": ("Five gentle questions on camera. We look at recording quality and simple measures such as speaking "
            "time and how visible your face was. We never read emotions from your face."),
    "declinable": True, "modes": ["comprehensive"],
    "params": {"seconds_per_prompt": 45, "prompts": [
        "How have you been feeling recently?",
        "What activities have you enjoyed recently?",
        "What has been particularly stressful lately?",
        "How would you describe your sleep?",
        "Have you noticed any changes in your daily routine?"]},
}

_PREP_QUIET = "Find a quiet place where you can focus for a few minutes."
_PREP_SOUND = "Turn your sound on, or use headphones."
_LIMITS_SCREEN = "Screening questionnaires show a range, not a diagnosis. Only a professional can diagnose."
_LIMITS_TASKS = ("Task results compare you with your own earlier results on the same kind of device. They are not "
                 "compared with population norms and say nothing about any condition.")
_LIMITS_EXPLORE = ("Speech and video measures are exploratory: they describe the recording, have not been "
                   "validated for any clinical use and never change your questionnaire results.")
_REFERRAL = ("If any result suggests it, we will point you to a psychologist or psychiatrist. If you are in danger "
             "now, call 112 or Tele-MANAS on 14416 (free, 24/7).")

_SAFETY_RULES = [
    {"id": "safety_review", "when": {"safety": True}, "then": {"action": "require_review"}},
]


def _bp(**kw) -> dict:
    base = {"version": "1", "rules_version": "1", "referral": _REFERRAL, "languages": ["en"]}
    base.update(kw)
    base["rules"] = _SAFETY_RULES + kw.get("rules", [])
    return base


BUILTIN: list[dict] = [
    _bp(
        id="general_wellbeing", name="General wellbeing",
        objective="A rounded picture of how you have been: mood, worry and overall wellbeing.",
        measures=["Mood", "Worry", "Wellbeing", "How you are today"],
        intended_use="Self-screening for adults, to decide on next steps and to track change over time.",
        modes=["quick", "standard", "comprehensive"], default_mode="standard",
        preparation=[_PREP_QUIET],
        limitations=[_LIMITS_SCREEN, _LIMITS_TASKS],
        stages=[
            {"key": "screening", "title": "Questions", "intro": "Short questions about the last two weeks.",
             "tasks": [SELF_REPORT, _q("mood", "phq9"), _q("worry", "gad7"),
                       _q("wellbeing", "who5", modes=["standard", "comprehensive"])]},
            {"key": "focus", "title": "Focus and memory", "intro": "Two short games with shapes.",
             "tasks": [VISUAL_ATTENTION | {"modes": ["comprehensive"]}, VISUAL_MEMORY | {"modes": ["comprehensive"]}]},
        ],
    ),
    _bp(
        id="mood_wellbeing", name="Mood and emotional wellbeing",
        objective="Looks closely at mood, interest and positive wellbeing.",
        measures=["Mood", "Positive wellbeing", "Mood, worry and stress side by side"],
        intended_use="Self-screening of mood for adults; not a diagnosis of depression.",
        modes=["quick", "standard"], default_mode="standard",
        preparation=[_PREP_QUIET], limitations=[_LIMITS_SCREEN],
        stages=[{"key": "screening", "title": "Questions", "intro": "Questions about your mood lately.",
                 "tasks": [SELF_REPORT, _q("mood", "phq9"), _q("wellbeing", "who5", modes=["standard"]),
                           _q("dass", "dass21", modes=["standard"], required=False, conditional=True)]}],
        rules=[{"id": "mood_more_detail", "when": {"result": "mood", "band_in": ["mild", "elevated"]},
                "then": {"action": "include", "task": "dass"}}],
    ),
    _bp(
        id="worry_stress", name="Worry and stress",
        objective="Looks at worry, tension and how much stress you have been carrying.",
        measures=["Worry", "Stress", "Distress"],
        intended_use="Self-screening of worry and stress for adults; not a diagnosis of an anxiety disorder.",
        modes=["quick", "standard"], default_mode="standard",
        preparation=[_PREP_QUIET], limitations=[_LIMITS_SCREEN],
        stages=[{"key": "screening", "title": "Questions", "intro": "Questions about worry and stress.",
                 "tasks": [SELF_REPORT, _q("worry", "gad7"), _q("stress", "pss10", modes=["standard"]),
                           _q("distress", "k10", modes=["standard"])]}],
    ),
    _bp(
        id="focus_memory", name="Focus and memory",
        objective="Short games that measure attention, memory, reasoning and flexibility.",
        measures=["Attention", "Visual memory", "Pattern reasoning", "Switching between rules", "Listening attention"],
        intended_use="Tracking your own focus and memory over time. Not a test for any condition.",
        modes=["quick", "standard"], default_mode="standard", access="pro",
        preparation=[_PREP_QUIET, _PREP_SOUND, "Use the same device each time if you can: results depend on it."],
        limitations=[_LIMITS_TASKS],
        stages=[
            {"key": "context", "title": "Today", "intro": "A quick note on today.", "tasks": [SELF_REPORT]},
            {"key": "visual", "title": "Shapes", "intro": "Games with shapes and patterns.",
             "tasks": [VISUAL_ATTENTION, VISUAL_MEMORY, PATTERNS | {"modes": ["standard"]},
                       SWITCHING | {"modes": ["standard"]}]},
            {"key": "listening", "title": "Listening", "intro": "A listening game. Turn your sound on.",
             "tasks": [TONES | {"modes": ["standard"]}]},
        ],
    ),
    _bp(
        id="emotions_social", name="Emotions and connection",
        objective="Looks at recognising expressions and at feeling connected to others.",
        measures=["Recognising expressions", "Connection"],
        intended_use="Exploratory self-insight for adults. Not a test for any condition.",
        modes=["standard"], default_mode="standard",
        preparation=[_PREP_QUIET],
        limitations=[_LIMITS_TASKS, "Recognising expressions differs across cultures; results are exploratory."],
        stages=[{"key": "all", "title": "Questions and faces", "intro": "A few questions and a faces game.",
                 "tasks": [SELF_REPORT, _q("connection", "ucla3"), EMOTIONS]}],
    ),
    _bp(
        id="full_picture", name="The full picture",
        objective=("Questions, games, a speaking task and an optional short video, in one guided session you can "
                   "pause between chapters."),
        measures=["Mood", "Worry", "Wellbeing", "Attention and memory", "Speech timing", "Recording quality"],
        intended_use="A broad self-assessment for adults, to share with a professional if you choose.",
        modes=["standard", "comprehensive"], default_mode="standard", access="pro",
        preparation=[_PREP_QUIET, _PREP_SOUND, "For the speaking and video parts, allow the microphone and camera "
                     "when asked. You can leave them out."],
        limitations=[_LIMITS_SCREEN, _LIMITS_TASKS, _LIMITS_EXPLORE],
        stages=[
            {"key": "screening", "title": "Chapter 1 · Questions", "intro": "Short questions about the last two weeks.",
             "tasks": [SELF_REPORT, _q("mood", "phq9"), _q("worry", "gad7"), _q("wellbeing", "who5")]},
            {"key": "visual", "title": "Chapter 2 · Shapes", "intro": "Short games with shapes.",
             "tasks": [VISUAL_ATTENTION, VISUAL_MEMORY, PATTERNS | {"modes": ["comprehensive"]}]},
            {"key": "audio", "title": "Chapter 3 · Listening and speaking", "intro": "Turn your sound on.",
             "tasks": [TONES, SPEECH_FLUENCY, SPEECH_SEMANTIC]},
            {"key": "video", "title": "Chapter 4 · Short video", "intro": "An optional short conversation on camera.",
             "tasks": [VIDEO_INTERVIEW]},
        ],
    ),
    _bp(
        id="with_professional", name="With your professional",
        objective="A set of tasks your professional chooses for you, shared with them when you finish.",
        measures=["Chosen by your professional"],
        intended_use="Assessment assigned by a professional you are working with on Mettafy.",
        modes=["standard"], default_mode="standard", clinician_assisted=True,
        preparation=[_PREP_QUIET],
        limitations=[_LIMITS_SCREEN, _LIMITS_TASKS, _LIMITS_EXPLORE],
        stages=[
            {"key": "screening", "title": "Questions", "intro": "Questions your professional asked for.",
             "tasks": [SELF_REPORT, _q("mood", "phq9", required=False), _q("worry", "gad7", required=False),
                       _q("dass", "dass21", required=False), _q("distress", "k10", required=False)]},
            {"key": "tasks", "title": "Tasks", "intro": "Short games and a speaking task.",
             "tasks": [VISUAL_ATTENTION | {"required": False}, VISUAL_MEMORY | {"required": False},
                       SWITCHING | {"required": False}, SPEECH_FLUENCY | {"required": False}]},
        ],
    ),
]


def builtin() -> list[Blueprint]:
    return [parse(b) for b in BUILTIN]
