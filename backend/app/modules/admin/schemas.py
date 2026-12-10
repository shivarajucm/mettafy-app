"""Request bodies. Every reason is a category key, never free text."""

from datetime import date

from pydantic import BaseModel, Field


class ReasonIn(BaseModel):
    reason: str = Field(max_length=40)


class OptionalReasonIn(BaseModel):
    reason: str | None = Field(default=None, max_length=40)


class ApproveIn(BaseModel):
    verified_on: date | None = None


class SafetyReviewIn(BaseModel):
    status: str = Field(max_length=12)  # in_review | reviewed | handed_off
    outcome: str | None = Field(default=None, max_length=40)


class FlagIn(BaseModel):
    enabled: bool


class PurgeIn(BaseModel):
    dry_run: bool = False
