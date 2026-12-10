"""Mettafy API — a modular monolith (blueprint §12). Every package in
app/modules with a `router.py` is mounted automatically under /api."""

import importlib
import logging
import pkgutil
from contextlib import asynccontextmanager

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from fastapi.staticfiles import StaticFiles
from sqlalchemy import text

from app import jobs, modules
from app.ai import llm
from app.core import media
from app.core.config import settings
from app.core.i18n import LanguageMiddleware
from app.core.db import SessionLocal, engine, init_db
from app.modules.assessment import engine as assessment_engine
from app.modules.assessment import processing as assessment_processing
from app.modules.assessment import wording as assessment_wording
from app.seed import run_seed

logging.basicConfig(level=logging.INFO, format="%(levelname)s %(name)s: %(message)s")


@asynccontextmanager
async def lifespan(_: FastAPI):
    if settings.is_production and (problems := settings.production_problems()):
        raise RuntimeError("Refusing to start with ENV=production:\n  - " + "\n  - ".join(problems))
    await init_db()
    await run_seed()
    async with SessionLocal() as db:  # approved questionnaire wording
        await assessment_wording.load(db)
    async with SessionLocal() as db:  # built-in pathways (drafts) and original stimuli
        await assessment_engine.ensure_builtin(db)
    job = jobs.start()
    worker = assessment_processing.start()
    yield
    await assessment_processing.stop(worker)
    await jobs.stop(job)
    await engine.dispose()


# The interactive API docs are for development; production doesn't publish them.
_docs = {} if not settings.is_production else {"docs_url": None, "redoc_url": None, "openapi_url": None}
app = FastAPI(title="Mettafy API", version="0.1.0", lifespan=lifespan, **_docs)
app.add_middleware(LanguageMiddleware)
app.add_middleware(
    CORSMiddleware,
    allow_origins=settings.cors_list,
    # While developing, any page served from this computer (flutter run picks
    # a random port). Deployments rely on CORS_ORIGINS only.
    allow_origin_regex=r"https?://(localhost|127\.0\.0\.1)(:\d+)?" if settings.is_dev else None,
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

for _m in sorted(pkgutil.iter_modules(modules.__path__), key=lambda m: m.name):
    try:
        mod = importlib.import_module(f"app.modules.{_m.name}.router")
    except ModuleNotFoundError as e:
        if e.name != f"app.modules.{_m.name}.router":
            raise
        continue
    app.include_router(mod.router, prefix="/api")


# Images (covers, banners). Created if missing so a fresh checkout starts.
for _sub in ("covers", "banners"):
    (media.root() / _sub).mkdir(parents=True, exist_ok=True)
app.mount("/media", StaticFiles(directory=media.root()), name="media")


@app.get("/health", tags=["system"])
async def health():
    db_ok = True
    try:
        async with engine.connect() as c:
            await c.execute(text("select 1"))
    except Exception:
        db_ok = False
    return {"status": "ok" if db_ok else "degraded", "database": db_ok, "ai": await llm.status()}
