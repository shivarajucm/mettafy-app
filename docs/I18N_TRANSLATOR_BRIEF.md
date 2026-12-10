# Translator brief (used for the machine first drafts)

Mettafy is a mental-wellbeing app for adults (Indian market first).

SOURCE (read, don't edit):
- build/l10n_src/<area>.txt — one line per string: `key = "English"   # context`.
  Regenerate with `python tool/l10n.py --export`.
- backend/app/locales/en.json — server strings (companion replies, crisis names, labels).

OUTPUT:
- lib/l10n/src/<area>/<code>.arb for each of the 13 areas: JSON object
  {"key": "translation"}, UTF-8, same keys as the area's txt, no "@" metadata,
  no "@@locale". Write area by area.
- backend/app/locales/<code>.json — same keys as en.json.

STYLE
- Natural, warm, plain everyday language a native speaker would use in an
  app; not literal, not bookish. Common loanwords people really use in apps
  are fine where they read more naturally. Respectful address form.
- Keep UI labels short (buttons, tabs, chips): close to the English length.
- Mental-health app: gentle, non-judgemental; never add or remove meaning.
  Crisis / safety strings (context says so) must keep their meaning exactly.

KEEP AS IS
- Placeholders {name}, {count}… exactly the same set and spelling as English.
- "Mettafy", "Mettafy Pro", "Pro", "Tele-MANAS", numbers 112 / 14416, "AI"
  (or the language's usual abbreviation if clearly more natural), emoji, "·".
- ICU: in `{count, plural, ...}` / `{x, select, ...}` translate only branch
  text; keep variable names, keywords and select branch keys. Plural branches:
  use the language's CLDR plural categories (always include `other`).
- Keys are never translated. Every key gets a non-empty translation.

CHECK
- `python tool/l10n.py --check` — fix every problem listed for your code.
- `python tool/l10n.py` then `flutter analyze lib/l10n` — must be clean.
- Server JSON: keys ⊆ en.json keys, same {placeholders}.
Don't edit en files, Dart code, or other languages' files.
