"""Client for the local Ollama server (free, open models, no data leaves
the machine). Provider-independent on purpose: swap the base URL/model to
move to a hosted model later (blueprint §12.2 "AI gateway")."""

import json
from collections.abc import AsyncIterator

import httpx

from app.core.config import settings

_TIMEOUT = httpx.Timeout(connect=5, read=180, write=30, pool=5)


class AiUnavailable(RuntimeError):
    """Ollama isn't reachable or the model isn't pulled yet."""


async def chat(messages: list[dict], *, temperature: float = 0.4, max_tokens: int = 400) -> str:
    """One full reply."""
    try:
        async with httpx.AsyncClient(timeout=_TIMEOUT) as c:
            r = await c.post(
                f"{settings.ollama_url}/api/chat",
                json={
                    "model": settings.chat_model,
                    "messages": messages,
                    "stream": False,
                    "options": {"temperature": temperature, "num_predict": max_tokens},
                },
            )
            r.raise_for_status()
            return r.json()["message"]["content"].strip()
    except (httpx.HTTPError, KeyError) as e:
        raise AiUnavailable(str(e)) from e


async def chat_stream(
    messages: list[dict], *, temperature: float = 0.4, max_tokens: int = 400
) -> AsyncIterator[str]:
    """Yields text pieces as the model writes them."""
    try:
        async with httpx.AsyncClient(timeout=_TIMEOUT) as c:
            async with c.stream(
                "POST",
                f"{settings.ollama_url}/api/chat",
                json={
                    "model": settings.chat_model,
                    "messages": messages,
                    "stream": True,
                    "options": {"temperature": temperature, "num_predict": max_tokens},
                },
            ) as r:
                r.raise_for_status()
                async for line in r.aiter_lines():
                    if not line:
                        continue
                    data = json.loads(line)
                    piece = data.get("message", {}).get("content", "")
                    if piece:
                        yield piece
                    if data.get("done"):
                        break
    except httpx.HTTPError as e:
        raise AiUnavailable(str(e)) from e


async def embed(texts: list[str]) -> list[list[float]]:
    """Vectors for semantic search (pgvector)."""
    try:
        async with httpx.AsyncClient(timeout=_TIMEOUT) as c:
            r = await c.post(
                f"{settings.ollama_url}/api/embed",
                json={"model": settings.embed_model, "input": texts},
            )
            r.raise_for_status()
            return r.json()["embeddings"]
    except (httpx.HTTPError, KeyError) as e:
        raise AiUnavailable(str(e)) from e


async def status() -> dict:
    """Which models are pulled — for /health."""
    try:
        async with httpx.AsyncClient(timeout=httpx.Timeout(3)) as c:
            r = await c.get(f"{settings.ollama_url}/api/tags")
            r.raise_for_status()
            names = {m["name"] for m in r.json().get("models", [])}
    except httpx.HTTPError:
        return {"reachable": False, "chat_model": False, "embed_model": False}

    def has(model: str) -> bool:
        return model in names or f"{model}:latest" in names

    return {"reachable": True, "chat_model": has(settings.chat_model), "embed_model": has(settings.embed_model)}
