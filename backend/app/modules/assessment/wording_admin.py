"""Manage the approved questionnaire wording in the database.

    docker compose exec api python -m app.modules.assessment.wording_admin list
    docker compose exec api python -m app.modules.assessment.wording_admin show phq9 en
    docker compose exec api python -m app.modules.assessment.wording_admin import /srv/licensed/isi/en.json isi en
    docker compose exec api python -m app.modules.assessment.wording_admin import-dir /srv/licensed
    docker compose exec api python -m app.modules.assessment.wording_admin verify phq9 en --by "Dr A. Rao, clinical lead"
    docker compose exec api python -m app.modules.assessment.wording_admin unverify phq9 en
    docker compose exec api python -m app.modules.assessment.wording_admin export phq9 en > phq9-en.json

`import` takes the file format described in wording.py and checks it against
the registry before saving. Importing changed text clears the verification,
so somebody has to compare it with the official form again. `verify` records
who did that comparison and when; until then the release gate keeps the
check out of production ("wording_not_verified").

The API picks up changes within a minute."""

import argparse
import asyncio
import json
import sys

from sqlalchemy import select

from app.core.db import SessionLocal, engine, utcnow

from . import registry
from .models import AssessmentWording
from .wording import WordingError, parse, row_data

TEXT_FIELDS = ("source", "attribution", "stem", "items", "scale", "item_options")


async def _row(db, instrument_id: str, language: str) -> AssessmentWording | None:
    ins = registry.get(instrument_id)
    if ins is None:
        raise SystemExit(f"unknown check '{instrument_id}'")
    return (await db.execute(select(AssessmentWording).where(
        AssessmentWording.instrument_id == ins.id, AssessmentWording.language == language,
        AssessmentWording.instrument_version == ins.version))).scalar_one_or_none()


async def save(db, instrument_id: str, language: str, data: dict, notes: str = "") -> tuple[AssessmentWording, bool]:
    """Checks `data` against the registry and saves it for the current
    instrument version. Returns (row, text_changed)."""
    ins = registry.get(instrument_id)
    if ins is None:
        raise WordingError(f"unknown check '{instrument_id}'")
    data = {**data, "instrument_version": data.get("instrument_version", ins.version)}
    w = parse(ins, language, data)
    values = {"source": w.source, "attribution": w.attribution, "stem": w.stem, "items": list(w.items),
              "scale": list(w.scale) if w.scale else None,
              "item_options": {str(k): list(v) for k, v in w.item_options.items()}}
    row = await _row(db, ins.id, language)
    if row is None:
        row = AssessmentWording(instrument_id=ins.id, language=language, instrument_version=ins.version,
                                notes=notes, **values)
        db.add(row)
        return row, True
    changed = any(getattr(row, k) != v for k, v in values.items())
    for k, v in values.items():
        setattr(row, k, v)
    if notes:
        row.notes = notes
    if changed:
        row.verified_by, row.verified_at = None, None
    return row, changed


async def _run(a) -> int:
    async with SessionLocal() as db:
        if a.cmd == "list":
            rows = (await db.execute(select(AssessmentWording).order_by(
                AssessmentWording.instrument_id, AssessmentWording.language,
                AssessmentWording.instrument_version))).scalars().all()
            for r in rows:
                ins = registry.get(r.instrument_id)
                current = ins is not None and ins.version == r.instrument_version
                state = f"verified by {r.verified_by} on {r.verified_at:%Y-%m-%d}" if r.verified_by else "NOT VERIFIED"
                print(f"{r.instrument_id:<9} {r.language:<4} v{r.instrument_version:<8} "
                      f"{'current' if current else 'old    '} {len(r.items):>2} items  {state}")
            if not rows:
                print("no wording in the database")
            return 0
        if a.cmd == "import-dir":
            from pathlib import Path

            failed = 0
            for path in sorted(Path(a.dir).glob("*/*.json")):
                try:
                    data = json.loads(path.read_text(encoding="utf-8"))
                    row, changed = await save(db, path.parent.name, path.stem, data)
                except (WordingError, json.JSONDecodeError, UnicodeDecodeError) as e:
                    print(f"refused {path}: {e}", file=sys.stderr)
                    failed += 1
                    continue
                print(f"{'saved ' if changed else 'same  '} {row.instrument_id}/{row.language}"
                      + (" (needs verifying)" if changed else ""))
            await db.commit()
            return 1 if failed else 0
        row = await _row(db, a.instrument, a.language) if a.cmd != "import" else None
        if a.cmd == "import":
            try:
                with open(a.file, encoding="utf-8") as f:
                    data = json.load(f)
                row, changed = await save(db, a.instrument, a.language, data, a.notes or "")
            except (WordingError, json.JSONDecodeError, OSError) as e:
                print(f"refused: {e}", file=sys.stderr)
                return 1
            await db.commit()
            print(f"saved {row.instrument_id}/{row.language} v{row.instrument_version}"
                  + (" (text changed: needs verifying)" if changed else " (no change)"))
            return 0
        if row is None:
            print(f"no wording for {a.instrument}/{a.language} at the current version", file=sys.stderr)
            return 1
        if a.cmd in ("show", "export"):
            data = row_data(row)
            if a.cmd == "show":
                data = {**data, "notes": row.notes, "verified_by": row.verified_by,
                        "verified_at": row.verified_at.isoformat() if row.verified_at else None}
            print(json.dumps(data, ensure_ascii=False, indent=2))
            return 0
        if a.cmd == "verify":
            if not a.by.strip():
                print("--by needs the name and role of the person who checked it", file=sys.stderr)
                return 1
            row.verified_by, row.verified_at = a.by.strip(), utcnow()
        elif a.cmd == "unverify":
            row.verified_by, row.verified_at = None, None
        await db.commit()
        print(f"{row.instrument_id}/{row.language}: "
              + (f"verified by {row.verified_by}" if row.verified_by else "verification cleared"))
        return 0


def main(argv: list[str]) -> int:
    p = argparse.ArgumentParser(prog="wording_admin", description=__doc__.split("\n\n")[0])
    sub = p.add_subparsers(dest="cmd", required=True)
    sub.add_parser("list")
    for name in ("show", "export", "unverify"):
        s = sub.add_parser(name)
        s.add_argument("instrument")
        s.add_argument("language")
    v = sub.add_parser("verify")
    v.add_argument("instrument")
    v.add_argument("language")
    v.add_argument("--by", required=True, help="name and role of the person who compared it with the official form")
    i = sub.add_parser("import")
    i.add_argument("file")
    i.add_argument("instrument")
    i.add_argument("language")
    i.add_argument("--notes", default="")
    d = sub.add_parser("import-dir", help="import every <check>/<language>.json in a folder")
    d.add_argument("dir")
    a = p.parse_args(argv)

    async def go() -> int:
        try:
            return await _run(a)
        finally:
            await engine.dispose()

    return asyncio.run(go())


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
