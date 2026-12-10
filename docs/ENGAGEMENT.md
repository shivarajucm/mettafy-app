# Engagement: keeping people aware and engaged, ethically

Mettafy is a mental-wellness app. Engagement here means people come back
because it helps, not because they feel pressured. These rules are part of
the design and are tested (`backend/tests/test_engage.py`):

* **No streaks, and nothing that can be lost.** Milestones count total effort
  (practices, check-ins, minutes, variety, programmes finished). Recaps say
  "a look back, not a score".
* **No guilt.** No text mentions missing, losing or "don't forget"; a test
  scans every `engage.*` string.
* **People choose when they hear from us.** Reminders follow the times,
  quiet hours, pause switch and topics in Settings → Notifications, and the
  `reminders` consent.
* **Strict limits.** At most 2 reminders a day, one of each kind; a reminder
  only when it still helps (none once the day's plan is done or the person
  has checked in).
* **Quiet after a crisis.** No reminders for 48 hours after any safety
  event.
* **Comparisons need consent.** Comparisons with the person's usual (in the
  check-in reflection and recap) need the `trends` consent.

## What is built

| Feature | Where | Notes |
|---|---|---|
| First-week path | Home (lead card for new accounts, then a card) | 6 steps, any order, for 7 days |
| Check-in reflection | Sheet after saving a check-in | Today against the 28-day usual range, plus one practice |
| Milestones | Home card, shown once | `practices` 1/5/10/25/50/100/250, `checkins` 1/7/30/100/365, `minutes` 60/300/1000/3000, `variety` 5/10/20, programme finished. An account's earlier history is recorded quietly on its first visit, so only new effort is celebrated. |
| Weekly recap | Home card from Sunday to Tuesday; Sunday evening reminder | Activity counts; mood and sleep compared with the week before (with consent) |
| Companion follow-up | Home companion card | Last non-private conversation of the past 10 days, by its title |
| Programmes | My Wellness → Programmes; Home card for today's day | 7-day sleep, 10-day calm, 5-day stress. Days open one after another at the person's pace; one programme at a time. |
| Your sky | Home (`sky` in `GET /engage/home`) | `moments` = counted practices + check-ins, `next` = the next constellation (10, 25, 50, 100, 150, 200, 300, 400, 500, then every 250). Total effort only; it never goes down. |
| Pattern taking shape | Home (`pattern`), needs the `trends` consent | Days with a check-in towards the usual range (`needed` = 14, `BASELINE_MIN_DAYS`); `days` stops at `needed`, then `ready`. Null without consent. |
| Note to tomorrow-you | Home (`note`); `POST`/`DELETE /engage/note` | Up to 280 characters, kept in `profile.note_to_tomorrow` and shown on the next local day. Screened for safety like check-in notes (tier 1 records a `note` safety event and returns crisis resources; the note is still saved). Part of the data export; deleted with the account. |
| Company | Home (`company`) | Distinct people who started a practice in the last 60 minutes. Only real counts, and hidden (null) under 20 (`COMPANY_MIN`). Never invented. |
| Mood before/after practice | `PUT /wellness/sessions/{id}/mood` | Optional 1–5 before and/or after; a null field is left as it is. Columns `mood_before`, `mood_after` on `wellness_sessions` (migration `0009_session_mood`). |
| Reminders | `engage/nudges.py`, background jobs | Morning plan or programme day, midday pause, evening check-in or Sunday recap, wind-down, and a "welcome back" after 7 quiet days (at most monthly) |

The server writes every text, in the person's language (`app/locales`,
`engage.*`). The app sends its UTC offset with the Home call, so reminder
times follow local time.

## Before release

1. **Clinical review of programme content.** Content is in
   `backend/app/modules/engage/programmes.py`, with status
   `draft_pending_clinical_review`. In production a programme is offered only
   once its `review_status` is `approved`. Translation of the programme
   content follows approval; until then it is English.
2. **Push delivery.** Reminders are in-app notifications today. Phone push
   needs Firebase Cloud Messaging (a Firebase project, the `firebase_messaging`
   package, and device-token storage). The scheduler and its rules stay the
   same; only delivery changes.
3. **Measuring success.** Measure success by wellbeing (check results over
   time, people's own ratings of practices) and by reminder opt-out rates,
   not by time in the app. A rising opt-out rate means reminders are too
   frequent.
