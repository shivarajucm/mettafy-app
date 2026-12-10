"""Tests run inside the api container against a separate database
(`mettafy_test` on the same server), rebuilt at the start of each run.

    docker compose exec api pytest -q

Helpers:
    client               httpx.AsyncClient bound to the app (no network)
    make_user(role=...)  creates a user and returns (user_id, auth headers)
The AI is never called for real in tests: patch app.ai.llm.chat / chat_stream
/ embed (see the `fake_ai` fixture)."""

import os
import uuid
from urllib.parse import urlsplit, urlunsplit

import pytest

# ── point the app at the test database before it is imported ────────────────
_url = os.environ.get("DATABASE_URL", "postgresql+asyncpg://mettafy:mettafy-local@db:5432/mettafy")
_parts = urlsplit(_url)
TEST_DB = f"mettafy_test_{uuid.uuid4().hex[:8]}"  # one per run, so runs never collide
os.environ["DATABASE_URL"] = urlunsplit(_parts._replace(path=f"/{TEST_DB}"))
os.environ["SEED_DEMO"] = "false"
os.environ["DB_NULLPOOL"] = "1"

import asyncpg  # noqa: E402
import httpx  # noqa: E402
import pyotp  # noqa: E402


def pytest_collection_modifyitems(items):
    # One event loop for the whole run: fixtures, app and tests share it.
    for item in items:
        if pytest.mark.asyncio.name in [m.name for m in item.iter_markers()] or getattr(
            item, "obj", None
        ) is not None and __import__("inspect").iscoroutinefunction(item.obj):
            item.add_marker(pytest.mark.asyncio(loop_scope="session"), append=False)


async def _recreate_database() -> None:
    admin_dsn = urlunsplit(_parts._replace(scheme="postgresql", path="/postgres"))
    conn = await asyncpg.connect(admin_dsn)
    try:
        await conn.execute(
            f"SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE datname = '{TEST_DB}'"
        )
        await conn.execute(f'DROP DATABASE IF EXISTS "{TEST_DB}"')
        await conn.execute(f'CREATE DATABASE "{TEST_DB}"')
    finally:
        await conn.close()


@pytest.fixture(scope="session")
async def app():
    await _recreate_database()
    from app.core.db import engine, init_db
    from app.main import app as fastapi_app

    await init_db()
    yield fastapi_app
    await engine.dispose()
    admin_dsn = urlunsplit(_parts._replace(scheme="postgresql", path="/postgres"))
    conn = await asyncpg.connect(admin_dsn)
    try:
        await conn.execute(f'DROP DATABASE IF EXISTS "{TEST_DB}" WITH (FORCE)')
    finally:
        await conn.close()


@pytest.fixture(scope="session")
async def client(app):
    transport = httpx.ASGITransport(app=app)
    async with httpx.AsyncClient(transport=transport, base_url="http://test/api") as c:
        yield c


@pytest.fixture
async def db(app):
    from app.core.db import SessionLocal

    async with SessionLocal() as s:
        yield s


@pytest.fixture(scope="session")
def make_user(client):
    """async make_user(role="consumer", first_name="Test") -> (uuid, headers)"""
    from app.core.db import SessionLocal
    from app.core.security import access_token, hash_password
    from app.modules.identity.models import Role, User

    async def _make(role: str = "consumer", first_name: str = "Test", full_name: str | None = None):
        async with SessionLocal() as s:
            u = User(
                email=f"{uuid.uuid4().hex[:10]}@mettafy.test",
                password_hash=hash_password("test-password-123"),
                role=Role(role),
                first_name=first_name,
                full_name=full_name or first_name,
                onboarded=True,
                totp_secret=pyotp.random_base32() if role != "consumer" else None,
                mfa_enabled=role != "consumer",
            )
            s.add(u)
            await s.commit()
            return u.id, {"Authorization": f"Bearer {access_token(u.id, role)}"}

    return _make


@pytest.fixture
def fake_ai(monkeypatch):
    """Replaces the local model with canned output. Set fake_ai.reply."""
    from app.ai import llm

    class Fake:
        reply = "That sounds like a lot. Would a two-minute breathing reset help right now?"
        calls: list = []

    async def chat(messages, **kw):
        Fake.calls.append(messages)
        return Fake.reply

    async def chat_stream(messages, **kw):
        Fake.calls.append(messages)
        for w in Fake.reply.split(" "):
            yield w + " "

    async def embed(texts):
        return [[0.01 * (i % 7)] * 768 for i, _ in enumerate(texts)]

    monkeypatch.setattr(llm, "chat", chat)
    monkeypatch.setattr(llm, "chat_stream", chat_stream)
    monkeypatch.setattr(llm, "embed", embed)
    return Fake
