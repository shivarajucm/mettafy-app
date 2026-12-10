# Going to production

Production layout (decided 2026-12-10, domain can change later):

| Part | Where | Address |
|---|---|---|
| Public website | Cloudflare Pages | https://mettafy.in |
| Web app | Cloudflare Pages (same project) | https://mettafy.in/app/ |
| API + AI | Docker on a VPS, behind Caddy | https://api.mettafy.in |
| Database | Supabase | (private) |

To change the domain, edit the `production` block of `site/site.config.json`
and `API_DOMAIN` / `CORS_ORIGINS` in `backend/.env.production`, then rebuild.

## Release gates

Neither side ships something unsafe by accident:

- **API:** with `ENV=production` it refuses to start, and lists the fixes,
  while any of these hold (`Settings.production_problems`, tested in
  `backend/tests/test_production.py`): a weak `JWT_SECRET`, `SEED_DEMO=true`,
  the local database password, a non-https or localhost CORS origin, Razorpay
  test or missing keys (demo payments would grant Pro for free), or missing
  Cloudflare Realtime keys (calls would only be simulated). It also hides
  `/docs`. The assessment release gate and unapproved engagement programmes
  are already switched by `ENV=production`.
- **Website:** `tool/build_site.py --prod` stops on: a non-https site or API,
  no contact email, any `[[placeholder]]` or `"status": "draft"` in
  `site/pages/*.html`, or an app build that wasn't made for the production
  API.
- **App:** release builds leave out the design-review shortcuts (assessment
  preview picker, `?demo=` states); `--dart-define=MF_DESIGN_PREVIEWS=true`
  brings them back for a review build.

## 1. API server (once)

1. A VPS with 4+ GB RAM (8 GB if the chat model should stay loaded), Docker
   and the compose plugin. Open only ports 22, 80 and 443.
2. DNS: an `A` record `api.mettafy.in` → the VPS address. Keep it **DNS only**
   (grey cloud) so Caddy can get the certificate and sees real client
   addresses. (If you proxy it through Cloudflare later, change
   `trusted_proxies` in `backend/deploy/Caddyfile`.)
3. Copy the `backend/` folder to the server, then:

   ```sh
   cp .env.production.example .env.production   # fill in every value
   docker compose -f docker-compose.prod.yml up -d --build
   docker compose -f docker-compose.prod.yml logs -f api   # lists anything still unsafe
   curl https://api.mettafy.in/health
   ```

   The first start downloads the AI models (~2.2 GB).
4. Razorpay (live mode): add the webhook
   `https://api.mettafy.in/api/billing/webhook` (events `payment.captured`,
   `payment.failed`, `refund.processed`).
5. Supabase: use the Session pooler URI, `DATABASE_SSL=true`, and choose the
   Mumbai (ap-south-1) region for a project made for India. Turn on daily
   backups (Pro plan) or point-in-time recovery.

6. Cloudinary: set `CLOUDINARY_URL=cloudinary://<key>:<secret>@<cloud>` in
   `.env.production`. The API refuses to start in production without it.
   Assessment recordings and media are stored as `authenticated` (private)
   assets. See `docs/ASSESSMENT_ENGINE.md` §9.

Updating: `git pull` (or copy the files), then
`docker compose -f docker-compose.prod.yml up -d --build api`.

## 2. Website and app (each release)

```powershell
powershell -ExecutionPolicy Bypass -File tool\release.ps1            # build + checks -> build\www
powershell -ExecutionPolicy Bypass -File tool\release.ps1 -Deploy    # and upload to Cloudflare Pages
powershell -ExecutionPolicy Bypass -File tool\release.ps1 -Preview -Deploy   # review copy, noindex
```

One-time Cloudflare setup:

1. `npx wrangler login`, then
   `npx wrangler pages project create mettafy --production-branch main`.
2. Pages project → Custom domains: add `mettafy.in` and `www.mettafy.in`.
3. Rules → Redirect Rules: `www.mettafy.in/*` → `https://mettafy.in/${1}`
   (301), so search engines see one address.
4. SSL/TLS: Full (strict); Always Use HTTPS on.
5. A preview deploy lives at `https://preview.mettafy.pages.dev`. To use the
   app there, add that origin to `CORS_ORIGINS` temporarily.

`_headers` (security headers, CSP, caching) and `404.html` are applied by
Pages as is. `/privacy` serves `privacy.html` (Pages "pretty URLs";
`tool/serve_web.py` does the same locally).

## Deleted accounts (cold storage)

When a member's 30-day deletion window ends, the hourly job moves every row
that belongs to the account into one compressed bundle in `cold_archives`
and deletes the live rows (`backend/app/modules/archive`). Signing in again
with the same email and password offers to restore it, exactly as it was.
Staff can find, restore or permanently erase bundles under admin → Deleted
accounts (`/api/admin/archives`). Every step is written to the audit log.
Sign-ups never finished (no data) and accounts closed for being under 18
are still erased outright.

## 3. After the first launch

- Google Search Console and Bing Webmaster Tools: verify `mettafy.in` with
  a DNS TXT record (Cloudflare DNS), submit `https://mettafy.in/sitemap.xml`.
- Check the home page in Google's Rich Results Test (FAQ, SoftwareApplication)
  and PageSpeed Insights.
- An uptime monitor on `https://api.mettafy.in/health` and `https://mettafy.in/`.
- `/.well-known/security.txt` expires a year after each build; rebuild at
  least yearly.

## Before launch: open items

These need a decision or text from you or your lawyer; the build blocks
until the website ones are done.

- **Legal pages** (`site/pages/`): drafts written from what the code does,
  for Kanqor Technologies (Bengaluru). Still to fill: the grievance
  officer's name, designation, email and hours; the server host and region
  and the Supabase region; GST treatment of Pro prices; the Pro refund
  policy (the app has no Pro refund today). Then legal review, then
  `"status": "approved"`.
- **Cold storage and the DPDP Act**: deleted accounts are kept in cold
  storage until restored or erased on request (`COLD_STORAGE_DAYS=0`). The
  DPDP Act expects personal data to be erased once its purpose ends unless
  a law requires keeping it, so ask the lawyer to confirm a retention period
  (set `COLD_STORAGE_DAYS`) and update the privacy policy to match.
- **Guided assessments**: each pathway needs clinical approval and
  publishing in the admin before members see it. Confirm the DASS-21 and
  K10 licences. Add what recordings measure, how long they are kept, and
  Cloudinary as a processor to the privacy policy. See
  `docs/ASSESSMENT_ENGINE.md` §10.
- **App fonts** are fetched from Google Fonts at runtime
  (`GoogleFonts.config.allowRuntimeFetching` in `lib/main.dart`). Bundle them
  before launch so members' devices don't contact Google.
- **Wellbeing check wording**: licensed questionnaires stay hidden in
  production until their licence and approved wording are in
  `backend/licensed/` (docs/ASSESSMENT_RELEASE.md).
- **Push notifications** need Firebase (docs/ENGAGEMENT.md); reminders are
  in-app only until then.
