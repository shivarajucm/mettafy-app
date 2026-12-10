"""Release readiness of every check: licence, approved wording (and which
languages), attribution and clinical sign-off.

    docker compose exec api python -m app.modules.assessment.readiness
    docker compose exec api python -m app.modules.assessment.readiness --strict   # exit 1 if any blocker

With ENV=production (or ASSESSMENT_RELEASE_GATE=true) the API offers only
the checks this report lists as ready."""

import asyncio
import sys

from . import registry, wording


def report() -> tuple[list[str], bool]:
    store = wording.store()
    lines, ready_all = [], True
    for ins in registry.ALL:
        blockers = wording.release_blockers(ins)
        ready_all &= not blockers
        langs = [lang + ("" if store.verified(ins.id, lang) else "*")
                 for lang in sorted(store.languages(ins.id))] or ["-"]
        lic = ins.licence
        lines.append(f"{ins.id:<10} {ins.code:<18} licence={lic.commercial:<10} "
                     f"cleared={'yes' if lic.cleared else 'no':<3} wording={','.join(langs):<12} "
                     f"{'READY' if not blockers else 'BLOCKED: ' + ', '.join(blockers)}")
    for e in store.errors:
        lines.append(f"REFUSED WORDING  {e}")
    lines.append("* wording loaded but not yet checked against the official form (wording_admin verify)")
    lines.append(f"release gate: {'ON' if wording.gate_enabled() else 'off'} "
                 f"(wording: database, plus files in {store.root})")
    return lines, ready_all


async def _load() -> None:
    from app.core.db import SessionLocal, engine

    async with SessionLocal() as db:
        await wording.load(db)
    await engine.dispose()


def main(argv: list[str], *, load: bool = True) -> int:
    if load:  # the command line reads the database; tests pass a store
        asyncio.run(_load())
    lines, ok = report()
    print("\n".join(lines))
    return 1 if "--strict" in argv and not ok else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
