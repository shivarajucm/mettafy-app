"""/site: the public website's 'Ask Mettafy' assistant. No sign-in, no
cookies, nothing stored. Rate-limited per visitor (see service.RateLimiter)."""

from fastapi import APIRouter, HTTPException, Request, Response
from pydantic import BaseModel, Field

from . import service as svc

router = APIRouter(prefix="/site", tags=["site"])


class AskIn(BaseModel):
    question: str = Field(min_length=2, max_length=500)


def _visitor(request: Request) -> str:
    # The direct peer. Behind a reverse proxy, have the proxy rate-limit or
    # run uvicorn with --proxy-headers so this is the real client address.
    return request.client.host if request.client else "unknown"


@router.post("/ask")
async def ask(body: AskIn, request: Request, response: Response):
    if not svc.limiter.allow(_visitor(request)):
        raise HTTPException(429, "Too many questions in a short time. Please wait a minute.",
                            headers={"Retry-After": "60"})
    response.headers["Cache-Control"] = "no-store"
    return await svc.answer(body.question.strip())


@router.get("/suggestions")
async def suggestions(response: Response):
    response.headers["Cache-Control"] = "public, max-age=3600"
    return {"suggestions": svc.suggestions(6)}
