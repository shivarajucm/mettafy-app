# Trying the Mettafy working version

Start everything with one command from the project folder:

```powershell
powershell -ExecutionPolicy Bypass -File tool\dev.ps1 -Reset
```

Then open http://localhost:8765. Leave out `-Reset` next time to keep your data.

## Demo accounts

All passwords are the `SEED_PASSWORD` value in `backend\.env`.

| Who | Email | Sign-in door | What you'll see |
|---|---|---|---|
| Maya (member) | `maya@mettafy.test` | Sign in | Weeks of check-ins, practice and sleep; a wellbeing check half done; a consultation with Dr. Ananya on Thursday |
| New member | `new@mettafy.test` | Sign in | A fresh account that has not finished onboarding yet: signing in opens onboarding |
| Dr. Ananya Rao (psychiatrist) | `ananya@mettafy.test` | For professionals | Nine clients with different sharing states, notes, care plans, messages |
| Other professionals | `rahul@`, `sara@`, `vikram@`, `meera@mettafy.test` | For professionals | Smaller caseloads |
| Administrator | `admin@mettafy.test` | For administrators | Operations workspace |

Professionals and the administrator also need a six-digit code. Add an account
to any authenticator app (Google Authenticator, Microsoft Authenticator, 1Password…)
using the key `SEED_TOTP_SECRET` from `backend\.env`, then type the code it shows.

You can also create your own member account from the Welcome screen. Under-18
answers delete the account straight away, as the product requires.

## What's real and what isn't yet

- **Real:** accounts, two-step codes, consent, check-ins, the daily plan,
  practice sessions, screenings and their scoring, the AI companion (local
  model, slower on first use), booking and the professional workspace,
  insights, privacy controls, admin workspace, the audit log.
- **Video calls:** real when the four `CF_REALTIME_*` / `CF_TURN_*` keys are in
  `backend/.env` (Cloudflare Realtime; see docs/BACKEND.md). Without them the
  call is simulated: the join button opens at the right time, the device
  check uses your real camera, and nothing is sent.
- **Placeholders:** payment (you choose success / pending / failed; no card is
  taken), screen sharing, push notifications and e-mail.
- **Crisis help** works without signing in and without the server.

The AI runs on this computer's processor: the first reply after a pause can
take up to a minute while the model loads; after that a few seconds.

## Using Supabase instead of the local database

Put your Supabase session-pooler address into `DATABASE_URL` in
`backend\.env` (use `postgresql+asyncpg://`), set `DATABASE_SSL=true`, then:

```powershell
powershell -ExecutionPolicy Bypass -File tool\dev.ps1 -Supabase -Reset
```
