# Mettafy backend: conventions

FastAPI modular monolith in `backend/`, PostgreSQL + pgvector (local Docker
or Supabase), free local AI through Ollama. The Flutter app talks to it over
`/api`. Read this before adding a module or wiring a screen.

## Run it

```bash
cd backend
cp .env.example .env            # first time; set JWT_SECRET
docker compose --profile localdb up -d --build   # local Postgres
# or, with DATABASE_URL pointing at Supabase:  docker compose up -d --build
docker compose exec api pytest -q                # tests (own throwaway DB)
docker compose exec api python -m app.reset      # dev: rebuild tables + demo data
```

- API: http://localhost:8000/api (interactive docs at http://localhost:8000/docs)
- Health: http://localhost:8000/health (database + which AI models are ready)
- Flutter: `flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000/api`
  (web builds for testing: add `--pwa-strategy=none`, otherwise browsers keep
  serving the previous build from the offline cache)
- Demo accounts: `*@mettafy.test` (maya, new, ananya, admin), password `SEED_PASSWORD`
  from `.env`. Professional and admin need a code from an authenticator app set
  up with `SEED_TOTP_SECRET`.

## Layout

```
backend/app/
  core/       config, db (Base, IdMixin, get_db, utcnow), security, deps
              (current_user, require_role, consumer_only, professional_only,
              admin_only), audit (hash-chained audit log)
  ai/         llm.py (chat, chat_stream, embed, status), safety.py (screen,
              CRISIS_RESOURCES)
  modules/<name>/
    models.py   SQLAlchemy tables (auto-registered)
    schemas.py  Pydantic in/out
    service.py  logic other modules may call
    router.py   `router = APIRouter(prefix="/<name>")` (auto-mounted under /api)
    seed.py     `ORDER = n` + `async def seed(db, ctx)` demo data (optional)
  tests/test_<name>.py
```

Nothing is registered by hand: a module folder with `models.py` / `router.py`
/ `seed.py` is picked up automatically.

## Rules

- **Ownership.** A module creates only its own tables. Reference another
  module's rows by `users.id` (FK allowed) or by a stable string key
  (`activity_slug`, `instrument_id`). No FKs into other modules' tables.
- **Every table** uses `IdMixin` (UUID id, created_at, updated_at) and
  `ondelete="CASCADE"` on `user_id`.
- **Access.** Every route uses `current_user` or a role dependency. A person
  only reads their own rows. Professionals read a client's data only through
  an active sharing grant (care module), only the categories granted, and every
  read is audited. Admins never receive note, check-in, conversation or
  capture *bodies*.
- **Audit** sign-ins, consent changes, shares, clinical record reads/writes,
  admin actions and safety events with `app.core.audit.audit(...)` in the
  same transaction. Never put free text in `meta`.
- **Safety.** Run `app.ai.safety.screen()` on every free-text input before
  storage or AI. Tier 1 → record with
  `app.modules.safety.service.record_safety_event` and return
  `"safety": {"tier": 1, "resources": CRISIS_RESOURCES}` in the response.
  Crisis endpoints need no sign-in and are never paid.
- **Consent.** Check `app.modules.consent.service.has_consent` before AI
  processing (`ai_processing`), voice (`audio`), video (`video`), trends
  (`trends`) or sharing (`clinical_sharing`). Return 403 with a plain-language
  message when missing.
- **Clinical wording.** Scores are "a screening result, not a diagnosis". AI
  output is labelled AI and never stored as clinician-confirmed.
- **Deterministic first.** Scoring, recommendations, trends and safety rules
  are plain code with tests. The language model only writes friendly text
  around them and is optional: if Ollama is down (`AiUnavailable`), fall back
  to a fixed message. Never fail the request because the AI is slow or down.
- **AI prompts** stay short (CPU model, ~5–10 words/sec): small system prompt,
  last few turns, `max_tokens` ≤ 300.
- **Errors** are `HTTPException(status, "Plain sentence the person can read")`.
- **Tests** never call the real model: use the `fake_ai` fixture. Use
  `make_user(role=...)` for signed-in headers. Run only your module's tests
  while building: `pytest -q tests/test_<name>.py`.
- **Migrations.** Tables are created with `create_all` at startup during the
  prototype; Alembic comes in before the first cloud deployment.

## Database migrations (Alembic)

The schema lives in `backend/app/migrations/versions/` (baseline
`0001_baseline` = all 47 tables). The API applies pending migrations at
start-up; a database made before migrations existed is compared with the
models and adopted if they match (refused, with a message, if not).

To change a table: edit the model, then from `backend/`

```
docker compose exec api python -m app.migrate revision "add x to y"
```

Review the generated file (rename columns by hand: autogenerate sees a drop
plus an add), then restart the API or run `python -m app.migrate upgrade`.
Other commands: `check` (models vs database), `current`, `history`.
`tests/test_migrations.py` fails if a model changed without a migration.
Generate migrations against a scratch database
(`-e DATABASE_URL=.../mettafy_scratch`): the dev API reloads on file changes
and applies any new migration to the live database immediately.
`python -m app.reset` drops everything including the migration history.

## Billing (Mettafy Pro) and background jobs

- **Module `billing`.** Prepaid Pro periods (monthly / yearly, no auto-renew),
  orders for Pro and consultations, admin-editable prices and rates
  (`billing_settings`: platform fee and Pro discount, discount ≤ fee).
  Other modules call `billing.service`: `is_pro`, `entitlements`,
  `price_consultation(db, user_id, list_fee_inr, start=None)`,
  `refund_reference(db, purpose, reference, actor)`. Import it optionally:
  care and insights must keep working without it.
- **What Pro adds** (the list the plan page shows is `billing.PERKS`):
  - 15% off consultations, paid from the platform fee.
  - The 3-month insights view and quarterly report.
  - In-depth assessments: the Focus and memory and Full picture pathways,
    and the `comprehensive` ("In depth") mode of every pathway
    (`engine_router.PRO_MODES`). Standard modes and the questionnaires
    stay free.
  - Guided programmes past day 1 (`engage.service.FREE_DAYS`). Locked
    days keep their titles, but their content is withheld, and Home and
    reminders never show a day the member can't open.
  - Premium practice sessions (`wellness.catalog.PREMIUM`): the longer
    yoga, meditation and sleep sessions. Breathing, grounding, short
    sessions and the sessions the free wind-down uses stay free. Free
    routines never pick a premium session.
- **Never gated:** crisis and safety resources, check-ins, existing
  appointments, `/privacy/*`. A gated feature returns 402. The app
  explains it with `showProSheet` (`billing/presentation/pro_benefits.dart`),
  which says what Pro adds, what stays free and the price, and always
  offers "Not now". There are no countdowns, no scarcity and no guilt.
- **Payments.** Razorpay test mode when `RAZORPAY_KEY_ID/SECRET` are set
  (`rzp_live_` keys are refused outside production), otherwise demo orders
  labelled "Demo payment — no money moves". Signatures and webhooks are
  verified with `hmac.compare_digest`. No card data is ever stored. Tests
  mock Razorpay; never call it.
- **Consultation pricing** is stored on the appointment (`pricing` JSONB:
  list fee, discount, member pays, platform fee, professional payout) and
  re-priced at payment if the member's plan changed since booking. The
  professional sees only their payout.
- **Consultations are prepaid, before the start time.** Only a successful
  payment makes a booking `upcoming` (joinable). Paying once the start time
  has passed is refused and the booking cancelled. A payment that clears
  late (e.g. a pending UPI payment) cancels the booking, is refunded in full,
  and the member gets a notification (`care.service.cancel_unpaid_late`).
  Money arriving for any cancelled booking is refunded.
- **Background jobs** (`app/jobs.py`) run hourly from the API's lifespan
  (`JOBS_INTERVAL_SECONDS`, `JOBS_ENABLED`; off under tests). Each run takes
  a Postgres advisory lock, then: expires lapsed Pro periods, sends renewal
  reminders (7 days, 1 day, ended — once per period via
  `billing_reminders`), and runs `privacy.purge_due`. A failing task never
  stops the others. Run once by hand: `python -m app.jobs [--dry-run]`, or
  `POST /api/billing/admin/jobs/run`. New periodic work goes here, and must be
  idempotent (the API reloads in development, which triggers extra runs).

## Guided assessments (assessment engine)

Guided assessments are multi-step runs that combine questionnaires, games, a listening task and, if the person opts in, voice and video. They are built from versioned blueprints with a rules DSL. Recordings are stored privately in Cloudinary (`CLOUDINARY_URL`, required in production) or in `backend/storage/` in development. A worker in the API process, using a Postgres job queue, measures each recording and then deletes it. See [ASSESSMENT_ENGINE.md](ASSESSMENT_ENGINE.md).

## Video consultations (Cloudflare Realtime)

`app/modules/calls` signals 1:1 consultations over the Cloudflare Realtime
SFU; the app uses `flutter_webrtc` (`lib/core/call/call_session.dart`) on web,
Android and iOS. Every SFU request goes through our API, so the Cloudflare
tokens and the other person's session ID never reach the app.

- **Keys:** `CF_REALTIME_APP_ID`, `CF_REALTIME_APP_TOKEN` (Realtime → SFU app),
  `CF_TURN_KEY_ID`, `CF_TURN_KEY_TOKEN` (Realtime → TURN key). All empty =
  demo calls (simulated in the app). The TURN pair is optional (public STUN
  is used without it, which fails behind strict firewalls); a half-filled
  pair = join answers 503.
- **Flow, per person** (`/care/appointments/{code}/call/…`): `join` (new SFU
  session + short-lived TURN servers; inside the join window only) →
  `publish` (offer for audio + video → answer) → `channel/establish` +
  `renegotiate` → `channel/publish` (outgoing `chat` channel) → poll `peer`
  → `subscribe` + `renegotiate` → `channel/subscribe` → `leave`. The
  professional's `end` closes the call for both. A dropped connection rejoins
  with a new session; `peer.version` tells the other side to subscribe again.
- **Never recorded.** No SDP, media or chat text is stored, logged or
  audited; audit has `care.consultation.joined|left|ended` only. Chat goes
  over SFU data channels (one-way each, so each side publishes its own).
- **Encryption:** media is encrypted in transit (DTLS-SRTP), but the SFU
  terminates it, so it is not end-to-end; the privacy notice must say so.
- **Pause:** admin flag `video_calls` stops new joins with a plain message.
- **Tests** (`tests/test_calls.py`) mock Cloudflare with an
  `httpx.MockTransport`; they never call it.

## Public website assistant

`app/modules/site`: `POST /api/site/ask` and `GET /api/site/suggestions`.
No sign-in, nothing stored, rate-limited. Facts come from
`app/modules/site/knowledge.json`, which also feeds the public site's FAQ.
Settings: `SITE_ASK_GENERATE` (off by default; CPU is too slow) and
`SITE_ASK_TIMEOUT_SECONDS`. See docs/WEBSITE.md.

## Flutter side

- `lib/core/api/api_client.dart`: `ApiClient` (`get/post/put/patch/delete`,
  JSON in/out, bearer token, silent refresh, `ApiException(status, message)`
  where `message` is safe to show). `apiClientProvider` gives the instance.
- `lib/core/session/app_session.dart`: `sessionProvider` (real sign-in,
  two-step code, register, `completeOnboarding`, `updateProfile`, `signOut`).
- Per feature, `data/<feature>_api.dart` holds a small repository that maps
  JSON to the feature's models; screens read providers only, never the client.
- Loading → the screen's skeleton state. Error → `MfErrorBanner` with retry
  (offline wording when `e.offline`). Empty → the designed empty state.
- Writes are optimistic where the design shows instant feedback, rolled back
  with a toast on failure.
- Demo fixtures move to the backend's `seed.py`; the app no longer reads
  `Demo.*` for anything that has an endpoint.
