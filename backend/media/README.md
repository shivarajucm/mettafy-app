# Images

Served by the API at `/media`. Prompts for every image: `docs/IMAGE_PROMPTS.md`.

- `covers/<session-slug>.webp` (or `.jpg`, `.png`): the session's cover, 4:3,
  at least 1600 × 1200. Example: `covers/morning-stretch.webp`.
- `banners/hero-explore.webp`, `hero-breathing.webp`, `hero-sleep.webp`:
  wide (16:9) images for the practice screens.

Drop a file in and refresh the app: no restart. Replacing a file updates it
too. A session without an image keeps its gradient. Keep files under ~300 KB
(WebP, quality 80) so lists stay quick on phones.
