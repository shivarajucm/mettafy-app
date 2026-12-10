"""Migrations: the test database is built by them (conftest → init_db), so
these check that they produce exactly what the models describe."""

from sqlalchemy import inspect

from app.core.db import engine
from app.migrate import _diff


async def test_models_match_migrations():
    """Fails when a model changed without a migration. Fix:
    python -m app.migrate revision "what changed" (then review the file)."""
    async with engine.connect() as conn:
        drift = await conn.run_sync(_diff)
    assert drift == [], f"models and migrations differ: {drift}"


async def test_database_is_at_head():
    from alembic.script import ScriptDirectory

    from app.migrate import config

    head = ScriptDirectory.from_config(config()).get_current_head()
    async with engine.connect() as conn:
        names = await conn.run_sync(lambda c: inspect(c).get_table_names())
        assert "alembic_version" in names
        from sqlalchemy import text
        current = (await conn.execute(text("select version_num from alembic_version"))).scalar()
    assert current == head
