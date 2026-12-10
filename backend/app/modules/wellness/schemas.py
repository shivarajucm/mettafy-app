import re
import uuid
from datetime import date
from typing import Literal

from pydantic import BaseModel, Field, field_validator

from .models import Rating, SleepRating

_HHMM = re.compile(r"^([01]\d|2[0-3]):[0-5]\d$")


class ItemAction(BaseModel):
    action: Literal["done", "undone", "skip", "unskip"]


class SwapIn(BaseModel):
    # None → the planner picks the best reviewed alternative.
    activity_slug: str | None = Field(default=None, max_length=80)


class SlotIn(BaseModel):
    # None clears the slot (edit mode).
    activity_slug: str | None = Field(default=None, max_length=80)
    day: date | None = None


class MinimumIn(BaseModel):
    on: bool
    day: date | None = None


class SessionStart(BaseModel):
    activity_slug: str = Field(max_length=80)
    day: date | None = None


class SessionComplete(BaseModel):
    seconds: int = Field(ge=0, le=4 * 3600)
    completed: bool = True  # False = stopped early (never a failure)
    count_it: bool | None = None  # default: counts when completed


class SessionMood(BaseModel):
    """Mood before / after a practice (1 rough … 5 great). Null leaves it as it is."""

    before: int | None = Field(default=None, ge=1, le=5)
    after: int | None = Field(default=None, ge=1, le=5)


class FeedbackIn(BaseModel):
    rating: Rating
    session_id: uuid.UUID | None = None


class WindDownIn(BaseModel):
    start: str | None = None
    lights_out: str | None = None
    minutes: int | None = Field(default=None, ge=5, le=90)
    steps: list[str] | None = Field(default=None, max_length=8)
    enabled: bool | None = None

    @field_validator("start", "lights_out")
    @classmethod
    def _time(cls, v: str | None) -> str | None:
        if v is not None and not _HHMM.match(v):
            raise ValueError("Use a 24-hour time like 22:15")
        return v

    @field_validator("steps")
    @classmethod
    def _steps(cls, v: list[str] | None) -> list[str] | None:
        if v is None:
            return v
        out = [s.strip()[:80] for s in v if s.strip()]
        if not out:
            raise ValueError("Keep at least one step")
        return out


class ChecksIn(BaseModel):
    checks: list[bool] = Field(max_length=8)
    day: date | None = None


class SleepIn(BaseModel):
    rating: SleepRating
    hours: float | None = Field(default=None, ge=0, le=16)
