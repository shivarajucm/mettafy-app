import uuid
from datetime import date, datetime

from pydantic import BaseModel, Field

from .models import CheckIn


class CheckInIn(BaseModel):
    mood: int = Field(ge=1, le=5)
    energy: int | None = Field(default=None, ge=0, le=2)
    sleep: int | None = Field(default=None, ge=0, le=3)
    stress: int | None = Field(default=None, ge=0, le=2)
    note: str = Field(default="", max_length=2000)
    # The person's local date. The app sends it; without it the server's
    # UTC date is used.
    day: date | None = None


class CheckInOut(BaseModel):
    id: uuid.UUID
    day: date
    mood: int
    energy: int | None
    sleep: int | None
    stress: int | None
    note: str
    saved_at: datetime
    sleep_hours: float | None = None
    # Present when the note tripped the safety screen.
    safety: dict | None = None

    @classmethod
    def of(cls, c: CheckIn, safety: dict | None = None) -> "CheckInOut":
        from .service import sleep_hours

        return cls(
            id=c.id, day=c.day, mood=c.mood, energy=c.energy, sleep=c.sleep, stress=c.stress,
            note=c.note or "", saved_at=c.updated_at, sleep_hours=sleep_hours(c.sleep), safety=safety,
        )


class CheckInRange(BaseModel):
    start: date
    end: date
    days: int
    items: list[CheckInOut]
