from typing import Literal

from pydantic import BaseModel, Field

# An SDP for two media sections is a few KB; this leaves room for many
# candidates while refusing anything absurd.
Sdp = Field(min_length=10, max_length=60_000)


class TrackIn(BaseModel):
    mid: str = Field(min_length=1, max_length=8)
    kind: Literal["audio", "video"]


class PublishIn(BaseModel):
    sdp: str = Sdp
    tracks: list[TrackIn] = Field(min_length=1, max_length=2)


class AnswerIn(BaseModel):
    sdp: str = Sdp
