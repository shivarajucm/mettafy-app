"""Merges the per-area string fragments into the files Flutter reads, then
generates the Dart accessors.

    python tool/l10n.py            merge + flutter gen-l10n
    python tool/l10n.py --check    report missing / extra / broken keys only
    python tool/l10n.py --export   write build/l10n_src/<area>.txt: compact
                                   source for translators (key, English,
                                   context), without VALIDATED-ONLY keys

Source of truth: lib/l10n/src/<area>/<locale>.arb (one area per feature, so
features can be worked on independently). Output: lib/l10n/app_<locale>.arb
(generated, do not edit). English (en) is the template: every key and its
@metadata live there; other locales hold translations only. A key missing in
a locale falls back to English at runtime and is listed by --check.
"""

import json
import os
import re
import subprocess
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "lib" / "l10n" / "src"
OUT = ROOT / "lib" / "l10n"
LOCALES = ["en", "hi", "bn", "mr", "te", "ta", "gu", "ur", "kn", "or", "ml",
           "zh", "es", "ar", "fr", "pt", "ru", "sw"]
PLACEHOLDER = re.compile(r"\{(\w+)[,}]")


def load(path: Path) -> dict:
    try:
        return json.loads(path.read_text(encoding="utf-8"))
    except json.JSONDecodeError as e:
        sys.exit(f"{path.relative_to(ROOT)}: invalid JSON ({e})")


def placeholders(text: str) -> set[str]:
    """ICU argument names in a message: `{name}`, and the variable of
    `{n, plural|select, key{branch} ...}` plus arguments inside branches.
    Branch text itself (`0{none}`) is translatable, not a placeholder."""
    names: set[str] = set()

    def message(i: int) -> int:
        # Plain text until an unmatched '}' (end of a branch) or the end.
        while i < len(text):
            ch = text[i]
            # No ICU apostrophe quoting: gen-l10n runs without use-escaping,
            # so "It's" is plain text.
            if ch == "{":
                i = argument(i + 1)
            elif ch == "}":
                return i
            else:
                i += 1
        return i

    def argument(i: int) -> int:
        m = re.compile(r"\s*(\w+)\s*([,}])").match(text, i)
        if not m:
            return i
        names.add(m.group(1))
        i = m.end()
        if m.group(2) == "}":
            return i
        t = re.compile(r"\s*(\w+)\s*([,}])").match(text, i)
        if not t:
            return i
        i = t.end()
        if t.group(2) == "}":
            return i
        if t.group(1) not in ("plural", "select", "selectordinal"):
            # e.g. {d, date, ...}: skip to the closing brace
            j = text.find("}", i)
            return len(text) if j < 0 else j + 1
        branch = re.compile(r"\s*(?:offset:\d+\s*)?(=?[\w-]+)\s*\{")
        while i < len(text):
            k = re.compile(r"\s*\}").match(text, i)
            if k:
                return k.end()
            b = branch.match(text, i)
            if not b:
                return len(text)
            i = message(b.end()) + 1
        return i

    message(0)
    return names


_EXACT = {"=0": "zero", "=1": "one", "=2": "two"}


def dedupe_plurals(text: str) -> str:
    """gen-l10n maps =0/=1/=2 onto the zero/one/two categories, so a message
    with both `=1{…}` and `one{…}` has one branch silently overriding the
    other (and a warning). Keep the CLDR category branch, drop the exact one."""
    if "plural" not in text:
        return text
    out, i = [], 0
    rx = re.compile(r"(\s*)(=[012])\s*\{")
    while i < len(text):
        m = rx.match(text, i)
        if m and re.search(r"(?:^|[\s}])" + _EXACT[m.group(2)] + r"\s*\{", text):
            depth, j = 1, m.end()
            while j < len(text) and depth:
                depth += {"{": 1, "}": -1}.get(text[j], 0)
                j += 1
            i = j  # skip the whole =N{...} branch
            continue
        out.append(text[i])
        i += 1
    return "".join(out)


def export() -> int:
    out = ROOT / "build" / "l10n_src"
    out.mkdir(parents=True, exist_ok=True)
    n = 0
    for area in sorted(p for p in SRC.iterdir() if p.is_dir()):
        en = load(area / "en.arb")
        lines = []
        for k, v in en.items():
            if k.startswith("@"):
                continue
            desc = (en.get("@" + k) or {}).get("description", "")
            if "VALIDATED TRANSLATION ONLY" in desc:
                continue
            ctx = f"   # {desc}" if desc else ""
            lines.append(f"{k} = {json.dumps(v, ensure_ascii=False)}{ctx}")
            n += 1
        (out / f"{area.name}.txt").write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"{n} strings exported to {out.relative_to(ROOT)}")
    return 0


def main() -> int:
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    if "--export" in sys.argv:
        return export()
    check_only = "--check" in sys.argv
    areas = sorted(p for p in SRC.iterdir() if p.is_dir())
    merged: dict[str, dict] = {loc: {"@@locale": loc} for loc in LOCALES}
    owner: dict[str, str] = {}
    problems: list[str] = []
    missing: dict[str, int] = {loc: 0 for loc in LOCALES}

    for area in areas:
        en_path = area / "en.arb"
        if not en_path.exists():
            problems.append(f"{area.name}: no en.arb")
            continue
        en = load(en_path)
        for k, v in en.items():
            if k.startswith("@@"):
                continue
            if not k.startswith("@") and k in owner:
                problems.append(f"{area.name}: key '{k}' already defined in {owner[k]}")
            if not k.startswith("@"):
                owner[k] = area.name
            merged["en"][k] = v
        for loc in LOCALES[1:]:
            path = area / f"{loc}.arb"
            tr = load(path) if path.exists() else {}
            for k, v in tr.items():
                if k.startswith("@"):
                    continue
                if k not in en:
                    problems.append(f"{area.name}/{loc}: extra key '{k}'")
                    continue
                if not isinstance(v, str) or not v.strip():
                    problems.append(f"{area.name}/{loc}: empty '{k}'")
                    continue
                if placeholders(v) != placeholders(en[k]):
                    problems.append(f"{area.name}/{loc}: placeholders differ in '{k}'")
                    continue
                merged[loc][k] = dedupe_plurals(v)
            missing[loc] += sum(1 for k in en if not k.startswith("@") and k not in tr)

    total = sum(1 for k in merged["en"] if not k.startswith("@"))
    print(f"{total} strings in {len(areas)} areas")
    for loc in LOCALES[1:]:
        if missing[loc]:
            print(f"  {loc}: {missing[loc]} untranslated (English shown)")
    for p in problems:
        print("  !", p)
    if check_only:
        return 1 if problems else 0
    if any("already defined" in p or "no en.arb" in p for p in problems):
        return 1

    for loc, data in merged.items():
        (OUT / f"app_{loc}.arb").write_text(
            json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    flutter = "flutter.bat" if sys.platform == "win32" else "flutter"
    return subprocess.call([flutter, "gen-l10n"], cwd=ROOT)


def locked(fn):
    """Several people (or agents) may run this at once: one at a time."""
    lock = ROOT / "build" / "l10n.lock"
    lock.parent.mkdir(exist_ok=True)
    for _ in range(600):
        try:
            fd = os.open(lock, os.O_CREAT | os.O_EXCL | os.O_WRONLY)
            break
        except FileExistsError:
            if time.time() - lock.stat().st_mtime > 300:  # stale
                lock.unlink(missing_ok=True)
            time.sleep(0.5)
    else:
        sys.exit("tool/l10n.py: timed out waiting for build/l10n.lock")
    try:
        return fn()
    finally:
        os.close(fd)
        lock.unlink(missing_ok=True)


if __name__ == "__main__":
    sys.exit(locked(main))
