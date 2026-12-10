"""Preference shapes stored in `users.profile` (no tables of their own), and
the static wording the privacy screens show."""

from typing import Literal

from pydantic import BaseModel, ConfigDict, Field

HHMM = r"^([01]\d|2[0-3]):[0-5]\d$"
SlotKey = Literal["morning", "midday", "evening", "wind_down"]
TopicKey = Literal["appointments", "results", "insights", "companion"]


class SlotPref(BaseModel):
    model_config = ConfigDict(extra="forbid")
    on: bool
    time: str = Field(pattern=HHMM)


class QuietHours(BaseModel):
    model_config = ConfigDict(extra="forbid")
    on: bool = True
    start: str = Field(default="22:30", pattern=HHMM)
    end: str = Field(default="07:00", pattern=HHMM)


def _default_slots() -> dict:
    return {
        "morning": SlotPref(on=True, time="08:00"),
        "midday": SlotPref(on=False, time="13:00"),
        "evening": SlotPref(on=True, time="18:30"),
        "wind_down": SlotPref(on=True, time="22:15"),
    }


def _default_topics() -> dict:
    return {"appointments": True, "results": True, "insights": True, "companion": False}


class NotificationPrefs(BaseModel):
    """Stored as `profile["notifications"]`."""

    model_config = ConfigDict(extra="forbid")
    pause_all: bool = False
    slots: dict[SlotKey, SlotPref] = Field(default_factory=_default_slots)
    quiet_hours: QuietHours = Field(default_factory=QuietHours)
    topics: dict[TopicKey, bool] = Field(default_factory=_default_topics)


class AccessibilityPrefs(BaseModel):
    """Stored as `profile["accessibility"]`. Applied on every device the
    person signs in on."""

    model_config = ConfigDict(extra="forbid")
    text_scale: float = Field(default=1.0, ge=0.8, le=2.4)
    reduce_motion: bool = False
    captions: bool = True
    transcripts: bool = True
    high_contrast: bool = False
    haptics: bool = True
    breath_count: bool = True


PREFERENCE_KINDS: dict[str, type[BaseModel]] = {
    "notifications": NotificationPrefs,
    "accessibility": AccessibilityPrefs,
}


# ── Retention (blueprint §14.1). Plain wording; matches what the code does. ──
RETENTION = [
    {"key": "recordings", "data_type": "Voice and video recordings", "kept_for": "Not kept unless you choose",
     "detail": "Only simple measurements are saved. If you keep a recording, it is deleted after 7 days."},
    {"key": "conversations", "data_type": "Companion conversations", "kept_for": "Until you delete them",
     "detail": "Private conversations are removed as soon as they end. Delete one or all at any time."},
    {"key": "check_ins", "data_type": "Check-ins and mood", "kept_for": "While your account is open",
     "detail": "Moved to secure storage with your account if you delete it."},
    {"key": "screening_results", "data_type": "Screening results", "kept_for": "While your account is open",
     "detail": "Delete any result at any time. Shared copies are withdrawn with it."},
    {"key": "unfinished_checks", "data_type": "Unfinished checks", "kept_for": "7 days",
     "detail": "Answers to a check you did not finish are removed after 7 days."},
    {"key": "exports", "data_type": "Your data exports", "kept_for": "7 days",
     "detail": "The file is removed 7 days after it is ready."},
    {"key": "account", "data_type": "Your account after you ask to delete it",
     "kept_for": "30 days, then secure storage",
     "detail": "You can cancel during the 30 days. After that your data leaves Mettafy for secure storage; "
               "sign in with the same email and password to restore it, or ask us to erase it for good."},
    {"key": "unfinished_signup", "data_type": "Sign-ups never finished", "kept_for": "24 hours",
     "detail": "If setup is not finished and nothing was saved, the account is removed after a day."},
    {"key": "clinical_notes", "data_type": "Clinical notes", "kept_for": "While your account exists",
     "detail": "Written by your professional under medical record rules. Kept in secure storage if you "
               "delete your account."},
    {"key": "payments", "data_type": "Payment records", "kept_for": "While your account exists",
     "detail": "Amounts and dates only, never session content. Kept in secure storage if you delete "
               "your account."},
    {"key": "audit", "data_type": "Security log", "kept_for": "Kept",
     "detail": "Who did what and when, never what you wrote."},
]

FREE_FEATURES = [
    "Daily check-ins and mood tracking",
    "Introductory wellbeing check",
    "Starter wellness library",
    "Breathing and grounding exercises",
    "AI companion, everyday use",
    "Help now and crisis lines",
]

PREMIUM_FEATURES = [
    "Everything in Free",
    "Personalised routines that adapt each week",
    "Sleep, stress and resilience programmes",
    "Longitudinal insights and shareable reports",
    "The full meditation, yoga and sleep library",
]
