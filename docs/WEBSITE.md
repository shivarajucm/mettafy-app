# Public website

The public site lives at `/`. The Flutter app moved to `/app/`. Every call to
action on the site opens a route in the app:

| Button | Opens |
|---|---|
| Get started / Create account | `/app/#/onboarding` |
| Sign in | `/app/#/sign-in` |
| Book a session | `/app/#/care` |
| Go Pro | `/app/#/settings/subscription` |
| Professional sign-in | `/app/#/pro/sign-in` |

A signed-out visitor who opens a protected route is sent to Welcome. After
sign-in (or onboarding) they continue to the route they asked for, not Home
(`lib/core/session/return_to.dart`, used by the router guard, sign-in,
onboarding and Welcome).

## Files

- `site/index.html`, `site/assets/site.css`, `site/assets/site.js`: the page.
  Plain HTML, CSS and JS with no framework and no build step. Fonts are
  self-hosted. There are no trackers or cookies. Every animation respects
  `prefers-reduced-motion`, and the page works without JS.
- `site/robots.txt`, `site/llms.txt`, `site/site.webmanifest`, `site/404.html`
  and `site/_headers` (security headers) are templates.
- `backend/app/modules/site/knowledge.json` is the **single source of public
  facts**. The build turns it into the FAQ section, the FAQPage structured
  data, `llms-full.txt` and the assistant's offline fallback. The API answers
  "Ask Mettafy" from the same file. Edit facts only there, and keep every
  answer true of the shipped product.
- `site/pages/<slug>.html` are text pages served at `/<slug>`: the privacy
  policy, terms of use and grievance officer. Each starts with a
  `<!--meta {...}-->` line (title, description, status, updated) and is
  wrapped in `site/_layout/page.html`. A `"draft"` page shows a draft notice,
  is noindex and stays out of the sitemap. The footer every page shares is
  `site/_partials/footer.html`.
- `tool/build_site.py` assembles `build/www`. With `--prod` it uses the
  `production` block of `site.config.json` (https://mettafy.in) and runs the
  release checks; `--prod --preview` makes a noindex review copy.
  `tool/release.ps1` builds the app and site together and can deploy to
  Cloudflare Pages: see **docs/DEPLOY.md**.
- `site/assets/img/app-home.webp` is the hero phone's screen: a capture of
  the real app's Home (phone, evening) made by `tool/app_shot/shoot_app.py`.
  The script signs in as the local demo member and drives headless Chrome at
  390×844 and 3×. It changes only the browser's copy of three API responses,
  never the database: no name (the public site shows no names), English, the
  week-summary lead card (so no professional's name appears) and today's mood
  "Good". It draws a phone status bar above the app (`statusbar.html`). To
  regenerate after a Home change, with the API on :8000 and the app on :5000:
  `python tool/app_shot/shoot_app.py shot.png`, then save it as 780×1688 WebP.
  The floating cards beside the phone repeat that screen and the demo data
  (Thursday 6:30 pm video session, mood "Good"), so update them together.
  They're anchored to the phone's edge and never cover the screen, and
  they're hidden at phone widths.

## Build and run

```powershell
flutter build web --pwa-strategy=none --base-href /app/ --dart-define=API_BASE_URL=https://api.example.org/api
$env:SITE_URL="https://example.org"; $env:API_BASE="https://api.example.org/api"; $env:CONTACT_EMAIL="hello@example.org"
python tool\build_site.py --app build\web      # -> build\www, ready to upload
python tool\serve_web.py 8765 build\www         # local check, applies _headers
```

`tool\dev.ps1` does all of this for local work (site at http://localhost:8765,
app at http://localhost:8765/app/). Defaults are in `site/site.config.json`.
When `contact_email` is empty, the contact links ("Apply to join", "Contact
us") are left out.

Debugging from VS Code: `flutter run -d chrome` serves only the app, at the
root of a random port, so it opens straight on Welcome. Use the launch config
**"Mettafy web + website"** (`.vscode/launch.json`) instead: it pins the app to
http://localhost:5000 and serves the public site at http://localhost:8765, with
the site's buttons pointing at the debug app (built into `build\www-dev`).

## Hosting checklist

- Upload `build/www` to any static host. On Netlify or Cloudflare Pages,
  `_headers` applies as is. On other hosts, copy its headers into the server
  config: the CSP on the site pages, `X-Frame-Options`, `nosniff` and HSTS.
  Do not put the site's CSP on `/app/*`, because Flutter needs its own.
- Serve `404.html` for unknown paths.
- Add the site origin to the API's `CORS_ORIGINS`.
- Behind a proxy, run uvicorn with `--proxy-headers` so the assistant's rate
  limit (8 a minute, 60 an hour per visitor, in memory) sees real client
  addresses. With several API workers, rate-limit at the proxy instead.
- After launch, submit `https://<domain>/sitemap.xml` in Google Search Console
  and Bing Webmaster Tools. Check the structured data with Google's Rich
  Results Test.

## SEO and AI discovery

- The title, description, canonical link, Open Graph and Twitter cards, and
  the 1200×630 card at `assets/og.png` are generated once; delete the file to
  redraw it.
- JSON-LD `@graph` holds Organization, WebSite, WebPage, SoftwareApplication
  (with the Free and Pro offers in INR) and FAQPage. It deliberately has no
  ratings or reviews, because the product has none yet.
- `robots.txt` allows search and AI crawlers (GPTBot, ClaudeBot,
  PerplexityBot, Google-Extended and others) on the public pages and keeps
  everyone out of `/app/`. `/llms.txt` gives a short summary and
  `/llms-full.txt` every published Q&A.
- The page uses semantic sections, one `h1`, a skip link, ARIA on the
  interactive parts and alt text. Decorative previews are `aria-hidden`.

## Ask Mettafy (`POST /api/site/ask`)

The assistant needs no sign-in and stores nothing. It handles each question
in this order:

1. The safety screen runs first. Risk language returns crisis support (112,
   Tele-MANAS 14416) and never reaches a model.
2. Hybrid retrieval scores the question by keywords and by embedding
   similarity (`nomic-embed-text`, about 1 s on CPU). Questions off the
   topic of Mettafy are declined with suggestions.
3. The reply is the published answer. With `SITE_ASK_GENERATE=true`, the
   chat model rewrites that answer from the matched facts only. A reply is
   discarded, and the published wording used instead, if it is too long,
   arrives after `SITE_ASK_TIMEOUT_SECONDS`, or contains a number the facts
   don't.

Generation is **off by default**. gemma3:4b on this CPU took about 80 s per
answer. Turn it on once the API has a GPU or a hosted model. If the API can't
be reached, the browser answers from the same facts, including the crisis
check.

Tests: `backend/tests/test_site.py`, `test/session/return_to_test.dart`.

## Open items

- The legal pages are drafts awaiting legal review and the `[[...]]`
  details (docs/DEPLOY.md, "Before launch").
- Social profile links (`sameAs` in the Organization data) can be added once
  the accounts exist.
- The page is in English only. The app has 18 languages; translated landing
  pages with `hreflang` would be the next SEO step.
