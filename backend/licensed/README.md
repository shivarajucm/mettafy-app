# Approved instrument wording (not in source control)

Put the approved, licensed wording of each questionnaire here, one file per
instrument and language: `<instrument_id>/<language>.json`, e.g.
`phq9/en.json`, `phq9/hi.json`. The format and the checks applied are in
`app/modules/assessment/wording.py`; the release steps are in
`docs/ASSESSMENT_RELEASE.md`.

Only text the rights holder has approved belongs here: the original wording
and translations the rights holder lists as validated. Never a machine or
in-house translation. The files are mounted read-only at `/srv/licensed` and
are git-ignored.
