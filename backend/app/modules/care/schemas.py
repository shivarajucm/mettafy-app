from datetime import date, datetime
from typing import Literal

from pydantic import BaseModel, Field

Mode = Literal["video", "audio", "in_person", "chat"]


class BookIn(BaseModel):
    professional: str = Field(max_length=80)  # profile slug
    start: datetime
    mode: Mode = "video"
    note: str = Field(default="", max_length=1000)
    share: list[str] = []


class PaymentIn(BaseModel):
    # Placeholder for the gateway's answer (Razorpay later). No card data.
    outcome: Literal["success", "pending", "failed"] = "success"


class RescheduleIn(BaseModel):
    start: datetime
    mode: Mode | None = None


class NoteIn(BaseModel):
    text: str = Field(default="", max_length=1000)


class SharingIn(BaseModel):
    categories: list[str] = []
    status: Literal["active", "paused", "ended"] = "active"


class FeedbackIn(BaseModel):
    rating: Literal["helpful", "mixed", "not_helpful"]
    comment: str = Field(default="", max_length=2000)
    concern: bool = False


class MessageIn(BaseModel):
    text: str = Field(min_length=1, max_length=4000)


class GoalIn(BaseModel):
    title: str = Field(min_length=1, max_length=200)
    measure: str = Field(default="", max_length=200)
    progress: float = Field(default=0, ge=0, le=1)


class TaskIn(BaseModel):
    title: str = Field(min_length=1, max_length=200)
    owner: Literal["client", "clinician"] = "client"
    due: str = Field(default="", max_length=80)
    visible_to_client: bool = True
    route: str | None = Field(default=None, max_length=120)


class PlanPatch(BaseModel):
    title: str | None = Field(default=None, max_length=160)
    summary: str | None = Field(default=None, max_length=4000)
    focus: list[str] | None = None
    between_sessions: list[str] | None = None
    shared: bool | None = None
    review_on: date | None = None
    review_label: str | None = Field(default=None, max_length=160)


class TaskPatch(BaseModel):
    done: bool | None = None
    visible_to_client: bool | None = None
    title: str | None = Field(default=None, max_length=200)
    due: str | None = Field(default=None, max_length=80)
