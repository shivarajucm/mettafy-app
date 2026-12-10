# Assessments: getting each check ready to release

The scoring code follows each questionnaire's published method and is
tested (`backend/tests/test_assessment_standards.py`). Before a check can be
offered commercially, three things must also be in place. The code enforces
all three: with `ENV=production` (or `ASSESSMENT_RELEASE_GATE=true`) the API
lists and starts only the checks that have them.

```
docker compose exec api python -m app.modules.assessment.readiness           # status of every check
docker compose exec api python -m app.modules.assessment.readiness --strict  # exit 1 if any is blocked (CI / deploy)
```

Guided assessments (pathways) are released through their own gate: clinical reviewer approval, then publishing in the admin. They also offer a questionnaire step only when that check has cleared the gates below. See [ASSESSMENT_ENGINE.md](ASSESSMENT_ENGINE.md).

## 1. Licence (legal)

Every third-party questionnaire has a `Licence` record in
`backend/app/modules/assessment/registry.py`. The `terms` field records our
current understanding. **It is not legal advice and has not been checked
with the rights holders.** Legal confirms the terms for a paid app, signs
any agreement, then sets `cleared=True` and puts the agreement or
confirmation in `reference`.

| Check | Rights holder | Our understanding (to confirm) |
|---|---|---|
| PHQ-9, GAD-7 | Pfizer (PHQ Screeners) | Free to use, no permission needed. Use only the official translations. |
| WHO-5 | World Health Organization (since 2024) | CC BY-NC-SA 3.0 IGO: non-commercial only. **A paid app needs WHO permission.** |
| BRS | Bruce W. Smith | Free with citation. Confirm commercial use. |
| UCLA-3 | Hughes et al. / Russell | Free with citation. Confirm commercial use. |
| PC-PTSD-5 | U.S. VA National Center for PTSD | Public domain (U.S. government work). |
| PSS-10 | Sheldon Cohen | Free for non-profit use. **Commercial use needs permission.** |
| ISI | Charles Morin, via Mapi Research Trust | **A paid licence is needed**, and each translation is licensed separately. |
| ASRS v1.1 | WHO / Kessler | Copyrighted by WHO. **Permission needed.** |
| MDQ | Hirschfeld et al. | Copyrighted. **Confirm** whether commercial digital use needs permission. |

If a licence isn't worth its cost, drop the check from `CATALOGUE` instead of
replacing it with similar wording of our own. A reworded questionnaire is
no longer the validated questionnaire.

## 2. Approved wording and validated translations

Questionnaires are only valid with their exact wording, so the scoring code
never contains it. The approved text is kept in the database table
`assessment_wording`: one row per check, language and instrument version,
holding the stem, the items and the answer labels in registry order. Values
and scoring always come from the registry. A row that doesn't match the
registry (version, number of questions or options) is refused, and the
readiness report lists it.

What is in the database now (2026-12-10):

| Check | English wording | How it got there | Checked against |
|---|---|---|---|
| PHQ-9 | loaded | migration `0008_assessment_wording` (public domain) | official PHQ-9 form and PHQ/GAD-7 manual, phqscreeners.com |
| GAD-7 | loaded | migration 0008 (public domain) | official GAD-7 form, phqscreeners.com |
| PC-PTSD-5 | loaded | migration 0008 (public domain, U.S. VA) | official 2022 form, ptsd.va.gov |
| WHO-5 | file ready | `licensed/who5/en.json`, import below | WHO 2024 English original |
| BRS | file ready | `licensed/brs/en.json`, import below | developer's translation guide (2020) |
| UCLA-3 | file ready | `licensed/ucla3/en.json`, import below | UK ONS self-completion wording |
| PSS-10, ISI, ASRS, MDQ | **not added** | needs a licence or written permission first | — |

Only public-domain wording is written into a migration, because migrations
are in source control. The other files sit in `backend/licensed/`, which is
git-ignored, and are imported into each database:

```
docker compose exec api python -m app.modules.assessment.wording_admin import-dir /srv/licensed
docker compose exec api python -m app.modules.assessment.wording_admin list
docker compose exec api python -m app.modules.assessment.wording_admin show phq9 en
```

**Verification.** Every row starts unverified: engineering transcribed it.
Before release, a named person (clinical lead or legal) compares it line by
line with the official form named in the row's `source`, then records it:

```
docker compose exec api python -m app.modules.assessment.wording_admin verify phq9 en --by "Name, role"
```

Until then the release gate reports `wording_not_verified`. Importing
changed text clears the verification. The API picks up changes within a
minute. Files left in `/srv/licensed` that were never imported are still
read (a database row wins) and count as verified, as before.

* English must have the `attribution` credit line.
* Add a language only when the rights holder lists that translation as
  validated (for PHQ-9 and GAD-7, the official translations on
  phqscreeners.com; WHO's disclaimer goes with any WHO-5 translation not made
  by WHO). People whose language has no validated translation see the
  approved English. Never machine-translate a licensed questionnaire.
* Each result records the language its wording was shown in.

Decisions for clinical sign-off that came out of checking the sources:

* **PC-PTSD-5 cut-point.** The VA now notes that 4 "Yes" answers balanced
  false positives and negatives in VA primary care (a lower cut-point may suit
  women). The registry uses 3. The VA also says the screen is intended for
  qualified health professionals and researchers; in Mettafy it stays locked
  until a professional opens it.
* **GAD-7 daily-life question.** Pfizer's GAD-7 form doesn't print it; we ask
  the PHQ's question after the GAD-7, unscored and skippable. Keep or drop.
* **Adapted instructions.** WHO-5 and BRS instructions refer to numbered
  boxes and circling numbers; the stored stems use the on-screen part only
  (recorded in each row's `source`).

## 3. Clinical sign-off

A clinician reviews each check's ranges (`cuts`), review point (`review_at`),
positive-screen rule (`positive_at`) and result wording, then sets
`review_status = APPROVED` in the registry. Any change to scoring needs a new
`scoring_version`, so older results remain explainable.

Ranges currently used, by published source:

| Check | Typical | Somewhat elevated | Elevated | Professional review |
|---|---|---|---|---|
| PHQ-9 | 0–4 | 5–9 | 10+ | 15+, or any answer above "Not at all" on item 9 |
| GAD-7 | 0–4 | 5–9 | 10+ | 15+ |
| PSS-10 | 0–13 | 14–26 | 27–40 | — |
| ISI | 0–7 | 8–14 | 15+ | 22+ |
| UCLA-3 | 3–5 | 6 | 7–9 | — |
| WHO-5 | over 50% | 32–48% | 28% or less | — |
| BRS (average) | 3.00 and above | below 3.00 | not used | — |
| PC-PTSD-5 | 0–2 "Yes", or "No" to the entry question | — | 3+ "Yes" | when positive |
| MDQ | otherwise | — | 7+ "Yes", same period, and a moderate or serious problem | when positive |
| ASRS Part A | 0–3 items in range | — | 4+ (items 1–3 from "Sometimes", 4–6 from "Often") | when positive |

The focused checks (ASRS, PC-PTSD-5, MDQ) also stay locked until a
professional opens them.

## 4. How results help over time (guidance g1.0)

These rules are in `backend/app/modules/assessment/guidance.py`. Like the
ranges, they are placeholders until clinical sign-off (`GUIDANCE_STATUS`).

* **Change since the last check.** Each result is compared with the person's
  previous result of the same check. A change counts as meaningful only when it
  reaches the published minimal important difference: PHQ-9 5 points, GAD-7 4,
  ISI 6, WHO-5 10 percentage points. Checks without a published value count a
  move to a different range. Results scored under different rules are not
  compared. A professional only sees change between results shared with them.
* **Level of support (stepped care).** Every result gets one level: self-care
  (typical), guided self-help (somewhat elevated), talk to a professional
  (elevated), professional review (review threshold or positive screen), or
  urgent support (safety answer). `/assessment/overview` lists the level for
  each check and the highest level overall.
* **When to check again.** The interval follows the check's timeframe. For
  two-week checks it's 14 days if something stood out and 28 if typical. It's
  30/60 days for PSS-10, 60/90 for BRS and UCLA-3, and 14/30 for the wellbeing
  check. The focused checks are rechecked when the professional decides. A
  check that's due is suggested in the app once nothing else is in progress.
* **Reminders** (background jobs, with the `reminders` consent): one recheck
  reminder per result. The day after a safety answer, one discreet follow-up
  pointing to Help now. Messages are in the person's language.
* **Daily plan** (with the `trends` consent): areas that stood out in the last
  45 days add a goal to the planner. The reason the person reads names the
  check (for example, "Suggested because sleep stood out in your recent check.").

## 5. Daily-life question, trends and the professional view

* **PHQ-9 and GAD-7 daily-life question** (instrument version 2026.2). It asks
  how difficult the problems have made work, home life or getting along with
  others. It isn't part of the score, is asked only after at least one problem
  is reported, and can be skipped. The answer is returned as
  `functional_difficulty` and shown to the person ("Effect on daily life") and
  to the professional. The approved wording file for these checks needs 10 and
  8 items.
* **Trend chart.** From the second result of a check on, the result screen
  shows the score over time, using the same kind of score as the latest result
  (for example, BRS averages are never plotted together with old BRS totals).
  It shows up to 8 points, with a note saying whether higher is better or
  harder. The history list is the table view.
* **Professional view.** The result panel shows the score in its published
  form, the effect on daily life, the support level and the suggested recheck.
  Change uses the server's minimal-important-difference judgement, for example
  "Meaningfully better than 8 Nov (5 points, threshold 5)", so a meaningful
  drop within the same range is no longer reported as "Same range".
