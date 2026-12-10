"""Builds the public website (site/) into a folder ready to host, with the
Flutter web app under /app/.

    python tool/build_site.py                          # site only -> build/www
    python tool/build_site.py --app build/web          # + the app at /app/
    python tool/build_site.py --prod --app build/web   # production release
    python tool/build_site.py --prod --preview ...     # production values, noindex

The Flutter app must be built for that path first:
    flutter build web --base-href /app/ --dart-define=API_BASE_URL=...

One source of truth for public facts: backend/app/modules/site/knowledge.json.
From it this script writes the FAQ section, the FAQPage structured data, the
browser fallback for 'Ask Mettafy' and llms-full.txt. Settings come from
site/site.config.json (its "production" block with --prod), overridden by
SITE_URL, APP_URL, API_BASE and CONTACT_EMAIL environment variables.

Text pages (privacy policy, terms...) are site/pages/<slug>.html, wrapped in
site/_layout/page.html and served at /<slug>. A page whose status is "draft"
carries a draft notice and noindex, stays out of the sitemap, and blocks a
--prod build (use --preview to deploy a review copy). See docs/WEBSITE.md and
docs/DEPLOY.md."""

import argparse
import datetime as dt
import hashlib
import html
import json
import os
import re
import shutil
import sys
from pathlib import Path
from urllib.parse import urlsplit

ROOT = Path(__file__).resolve().parent.parent
SITE = ROOT / "site"
KNOWLEDGE = ROOT / "backend" / "app" / "modules" / "site" / "knowledge.json"
TEMPLATED = {".html", ".txt", ".xml", ".webmanifest", ""}  # "" = _headers
SKIP = {"site.config.json"}
SKIP_DIRS = {"_layout", "_partials", "pages"}  # sources, not served as is
META = re.compile(r"\A\s*<!--meta\s*(\{.*?\})\s*-->\s*", re.S)


def load_config(prod: bool = False) -> dict:
    raw = json.loads((SITE / "site.config.json").read_text(encoding="utf-8"))
    cfg = {k: v for k, v in raw.items() if not k.startswith("_") and k != "production"}
    if prod:
        cfg |= raw["production"]
    for key in ("site_url", "app_url", "api_base", "contact_email"):
        env = os.environ.get(key.upper())
        if env is not None:
            cfg[key] = env
    cfg["site_url"] = cfg["site_url"].rstrip("/")
    app = cfg["app_url"]
    if not app.startswith("http"):
        app = "/" + app.strip("/") + "/"
    cfg["app_url"] = app
    cfg["api_base"] = cfg["api_base"].rstrip("/")
    if not re.fullmatch(r"https?://[^/\s]+", cfg["site_url"]):
        sys.exit(f"site_url must be an origin like https://example.org, got {cfg['site_url']!r}")
    return cfg


def origin(url: str) -> str | None:
    p = urlsplit(url)
    return f"{p.scheme}://{p.netloc}" if p.scheme and p.netloc else None


def csp(cfg: dict) -> str:
    connect = ["'self'"]
    api = origin(cfg["api_base"])
    if api and api != cfg["site_url"]:
        connect.append(api)
    parts = [
        "default-src 'self'", "script-src 'self'", "style-src 'self'", "img-src 'self' data:",
        "font-src 'self'", f"connect-src {' '.join(connect)}", "manifest-src 'self'",
        "object-src 'none'", "base-uri 'self'", "form-action 'self'", "frame-ancestors 'none'",
    ]
    if cfg["site_url"].startswith("https://"):
        parts.append("upgrade-insecure-requests")
    return "; ".join(parts)


def release_problems(cfg: dict, pages: list[dict], app: Path | None, preview: bool) -> list[str]:
    """What stops a --prod build. A preview may carry draft pages."""
    p = []
    if not cfg["site_url"].startswith("https://"):
        p.append(f"site_url must be https, got {cfg['site_url']}")
    if not cfg["api_base"].startswith("https://") or re.search(r"localhost|127\.0\.0\.1", cfg["api_base"]):
        p.append(f"api_base must be a public https URL, got {cfg['api_base']}")
    if not cfg.get("contact_email"):
        p.append("contact_email is empty")
    for pg in pages:
        left = sorted(set(re.findall(r"\[\[[^\]]*\]\]", pg["body"])))
        if left and not preview:
            p.append(f"site/pages/{pg['slug']}.html still has {len(left)} placeholder(s) to fill: "
                     + "; ".join(x[2:-2] for x in left[:4]) + (" ..." if len(left) > 4 else ""))
    if not preview:
        for pg in pages:
            if pg["status"] != "approved":
                p.append(f"site/pages/{pg['slug']}.html is a {pg['status']} (set \"status\": \"approved\" "
                         "once legal review signs it off, or build with --preview)")
    if app is None:
        p.append("a production build needs the app: --app build/web")
    else:
        js = app / "main.dart.js"
        code = js.read_text(encoding="utf-8", errors="ignore") if js.exists() else ""
        if cfg["api_base"] not in code:
            p.append(f"the app in {app} was not built for {cfg['api_base']} "
                     f"(flutter build web --dart-define=API_BASE_URL={cfg['api_base']})")
    return p


def load_pages() -> list[dict]:
    pages = []
    for src in sorted((SITE / "pages").glob("*.html")):
        text = src.read_text(encoding="utf-8")
        m = META.match(text)
        if not m:
            sys.exit(f"{src} must start with <!--meta {{...}}-->")
        meta = json.loads(m.group(1))
        for k in ("title", "description", "status", "updated"):
            if k not in meta:
                sys.exit(f"{src}: meta needs {k!r}")
        if meta["status"] not in ("draft", "approved"):
            sys.exit(f"{src}: status must be draft or approved")
        dt.date.fromisoformat(meta["updated"])
        pages.append(meta | {"slug": src.stem, "body": text[m.end():]})
    return pages


def page_html(layout: str, pg: dict, cfg: dict, preview: bool) -> str:
    url = f"{cfg['site_url']}/{pg['slug']}"
    draft = pg["status"] != "approved"
    updated = dt.date.fromisoformat(pg["updated"])
    label = f"{'Draft of' if draft else 'Last updated'} {updated.day} {updated:%B %Y}"
    ld = {"@context": "https://schema.org", "@graph": [
        {"@type": "WebPage", "@id": f"{url}#webpage", "url": url, "name": pg["title"],
         "description": pg["description"], "inLanguage": "en-IN", "dateModified": pg["updated"],
         "isPartOf": {"@id": f"{cfg['site_url']}/#website"}, "publisher": {"@id": f"{cfg['site_url']}/#org"}},
        {"@type": "BreadcrumbList", "itemListElement": [
            {"@type": "ListItem", "position": 1, "name": "Home", "item": f"{cfg['site_url']}/"},
            {"@type": "ListItem", "position": 2, "name": pg["title"], "item": url}]},
    ]}
    note = ('<p class="draft-note" role="note"><strong>Draft, pending legal review.</strong> '
            "This text is not yet in force and may change before Mettafy launches.</p>") if draft else ""
    return (layout
            .replace("<!--@PAGEBODY-->", pg["body"].strip())
            .replace("<!--@DRAFTNOTE-->", note)
            .replace("<!--@PAGEJSONLD-->", script_json(ld, kind="application/ld+json"))
            .replace("{{PAGE_TITLE}}", html.escape(pg["title"]))
            .replace("{{PAGE_DESCRIPTION}}", html.escape(pg["description"]))
            .replace("{{PAGE_SLUG}}", pg["slug"])
            .replace("{{PAGE_UPDATED_LABEL}}", label)
            .replace("{{PAGE_ROBOTS}}", "noindex, follow" if draft or preview else "index, follow"))


def security_txt(cfg: dict) -> str:
    expires = (dt.datetime.now(dt.timezone.utc) + dt.timedelta(days=365)).replace(microsecond=0)
    return (f"Contact: mailto:{cfg['contact_email']}\n"
            f"Expires: {expires.isoformat().replace('+00:00', 'Z')}\n"
            "Preferred-Languages: en, hi\n"
            f"Canonical: {cfg['site_url']}/.well-known/security.txt\n"
            f"Policy: {cfg['site_url']}/terms\n")


def page_headers(cfg: dict, pages: list[dict], preview: bool) -> str:
    """_headers rules for the generated pages (same CSP as the home page)."""
    out = []
    for pg in pages:
        for path in (f"/{pg['slug']}", f"/{pg['slug']}.html"):
            out += [path, f"  Content-Security-Policy: {csp(cfg)}", "  X-Frame-Options: DENY",
                    "  Cache-Control: public, max-age=0, must-revalidate", ""]
    if preview:
        out += ["/*", "  X-Robots-Tag: noindex, nofollow", ""]
    return "\n" + "\n".join(out)


def faq_html(entries: list[dict]) -> str:
    out = []
    for e in entries:
        if not e.get("faq"):
            continue
        out.append(
            f'<details class="qa reveal" id="faq-{e["id"]}">'
            f"<summary>{html.escape(e['q'])}</summary>"
            f'<div class="qa__a"><p>{html.escape(e["a"])}</p></div></details>'
        )
    return "\n          ".join(out)


def script_json(data, element_id: str | None = None, kind: str = "application/json") -> str:
    text = json.dumps(data, ensure_ascii=False, separators=(",", ":")).replace("</", "<\\/")
    ident = f' id="{element_id}"' if element_id else ""
    return f'<script type="{kind}"{ident}>{text}</script>'


def json_ld(cfg: dict, entries: list[dict]) -> str:
    url = cfg["site_url"]
    org = {
        "@type": "Organization", "@id": f"{url}/#org", "name": "Mettafy", "url": f"{url}/",
        "logo": {"@type": "ImageObject", "url": f"{url}/assets/icon-512.png", "width": 512, "height": 512},
        "description": "Mettafy is a companion for everyday mental wellbeing.",
        "legalName": "Kanqor Technologies",
        "address": {"@type": "PostalAddress", "streetAddress": "No. 157, Mysore Lamps Layout, Doddabidarakallu",
                    "addressLocality": "Bengaluru", "addressRegion": "Karnataka", "postalCode": "560073",
                    "addressCountry": "IN"},
    }
    if cfg.get("contact_email"):
        org["contactPoint"] = {"@type": "ContactPoint", "contactType": "customer support",
                               "email": cfg["contact_email"], "availableLanguage": ["en", "hi"]}
    langs = ["en", "hi", "bn", "mr", "te", "ta", "gu", "ur", "kn", "or", "ml", "zh", "es", "ar", "fr", "pt", "ru", "sw"]
    graph = [
        org,
        {"@type": "WebSite", "@id": f"{url}/#website", "url": f"{url}/", "name": "Mettafy",
         "publisher": {"@id": f"{url}/#org"}, "copyrightHolder": {"@id": f"{url}/#org"},
         "inLanguage": "en-IN"},
        {"@type": "WebPage", "@id": f"{url}/#webpage", "url": f"{url}/",
         "name": "Mettafy — Your companion for everyday mental wellbeing",
         "isPartOf": {"@id": f"{url}/#website"}, "about": {"@id": f"{url}/#app"},
         "primaryImageOfPage": f"{url}/assets/og.png", "inLanguage": "en-IN",
         "dateModified": dt.date.today().isoformat()},
        {"@type": "SoftwareApplication", "@id": f"{url}/#app", "name": "Mettafy",
         "applicationCategory": "HealthApplication", "applicationSubCategory": "Mental wellbeing",
         "operatingSystem": "Web browser", "url": f"{url}/", "image": f"{url}/assets/og.png",
         "description": ("Daily check-ins, guided breathing, meditation and sleep practice, standard wellbeing "
                         "checks, personal insights, an AI companion and video sessions with verified "
                         "mental-health professionals. Supports wellbeing; never diagnoses."),
         "inLanguage": langs, "publisher": {"@id": f"{url}/#org"},
         "audience": {"@type": "PeopleAudience", "suggestedMinAge": 18},
         "offers": [
             {"@type": "Offer", "name": "Free", "price": "0", "priceCurrency": "INR"},
             {"@type": "Offer", "name": "Mettafy Pro (monthly)", "price": "299", "priceCurrency": "INR",
              "priceSpecification": {"@type": "UnitPriceSpecification", "price": "299", "priceCurrency": "INR",
                                     "billingDuration": "P1M", "unitCode": "MON"}},
             {"@type": "Offer", "name": "Mettafy Pro (yearly)", "price": "2499", "priceCurrency": "INR",
              "priceSpecification": {"@type": "UnitPriceSpecification", "price": "2499", "priceCurrency": "INR",
                                     "billingDuration": "P1Y", "unitCode": "ANN"}},
         ]},
        {"@type": "FAQPage", "@id": f"{url}/#faq", "isPartOf": {"@id": f"{url}/#webpage"},
         "mainEntity": [
             {"@type": "Question", "name": e["q"], "acceptedAnswer": {"@type": "Answer", "text": e["a"]}}
             for e in entries if e.get("faq")
         ]},
    ]
    return script_json({"@context": "https://schema.org", "@graph": graph}, kind="application/ld+json")


def llms_full(cfg: dict, data: dict) -> str:
    lines = [
        "# Mettafy: published facts",
        "",
        f"> Source of every answer on {cfg['site_url']}/ and of the 'Ask Mettafy' assistant. "
        f"Version {data['version']}. Mettafy supports wellbeing and never diagnoses. "
        "It is not an emergency service: in India call 112, or Tele-MANAS on 14416.",
        "",
    ]
    for e in data["entries"]:
        lines += [f"## {e['q']}", "", e["a"], ""]
    return "\n".join(lines)


def sitemap(cfg: dict, pages: list[dict]) -> str:
    today = dt.date.today().isoformat()
    rows = [f"  <url><loc>{cfg['site_url']}/</loc><lastmod>{today}</lastmod></url>"]
    rows += [f"  <url><loc>{cfg['site_url']}/{pg['slug']}</loc><lastmod>{pg['updated']}</lastmod></url>"
             for pg in pages if pg["status"] == "approved"]
    return ('<?xml version="1.0" encoding="UTF-8"?>\n'
            '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n' + "\n".join(rows) + "\n</urlset>\n")


def conditionals(text: str, cfg: dict) -> str:
    def keep(m):
        return m.group(2) if cfg.get(m.group(1)) else ""
    return re.sub(r"<!--if:(\w+)-->(.*?)<!--endif-->", keep, text, flags=re.S)


def render(text: str, values: dict, cfg: dict) -> str:
    text = conditionals(text, cfg)
    for k, v in values.items():
        text = text.replace(k, v)
    left = re.findall(r"\{\{[A-Z_]+\}\}|<!--@[A-Z]+-->", text)
    if left:
        sys.exit(f"Unfilled placeholders: {sorted(set(left))}")
    return text


def make_og(path: Path) -> None:
    """1200x630 social card, drawn once (delete the file to redraw)."""
    from PIL import Image, ImageDraw, ImageFilter, ImageFont

    w, h = 1200, 630
    img = Image.new("RGB", (w, h), (13, 18, 36))
    glow = Image.new("RGB", (w, h), (0, 0, 0))
    d = ImageDraw.Draw(glow)
    d.ellipse((-160, -220, 620, 520), fill=(81, 70, 229))
    d.ellipse((700, -120, 1340, 460), fill=(128, 101, 239))
    d.ellipse((520, 380, 1000, 820), fill=(40, 140, 175))
    glow = glow.filter(ImageFilter.GaussianBlur(140))
    img = Image.blend(img, glow, 0.55)
    mark = Image.open(SITE / "assets" / "icon-512.png").convert("RGBA").resize((96, 96), Image.LANCZOS)
    img.paste(mark, (80, 80), mark)

    def font(names, size, weight):
        for n in names:
            for base in (SITE / "assets" / "fonts", Path("C:/Windows/Fonts"), Path("/usr/share/fonts/truetype/dejavu")):
                p = base / n
                if not p.exists():
                    continue
                try:
                    f = ImageFont.truetype(str(p), size)
                except OSError:
                    continue
                try:
                    f.set_variation_by_axes([weight])  # variable fonts only
                except Exception:
                    pass
                return f
        return ImageFont.load_default(size)

    head = ["jakarta-latin.woff2", "segoeuib.ttf", "DejaVuSans-Bold.ttf"]
    body = ["inter-latin.woff2", "segoeui.ttf", "DejaVuSans.ttf"]
    d = ImageDraw.Draw(img)
    d.text((196, 98), "mettafy", font=font(head, 54, 700), fill="white")
    d.text((80, 250), "Feel steadier,", font=font(head, 82, 800), fill="white")
    d.text((80, 345), "one day at a time.", font=font(head, 82, 800), fill=(201, 191, 255))
    d.text((80, 470), "Check-ins · guided practice · AI companion · verified professionals",
           font=font(body, 30, 450), fill=(184, 194, 228))
    d.text((80, 520), "Free to start · 18 languages", font=font(body, 30, 600), fill=(138, 227, 247))
    img.save(path, optimize=True)


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--out", default=str(ROOT / "build" / "www"))
    ap.add_argument("--app", help="Flutter web build to place at /app/ (built with --base-href /app/)")
    ap.add_argument("--prod", action="store_true", help="production values and release checks")
    ap.add_argument("--preview", action="store_true",
                    help="with --prod: allow draft pages and keep every page out of search (noindex)")
    args = ap.parse_args()
    if args.preview and not args.prod:
        ap.error("--preview goes with --prod")

    cfg = load_config(args.prod)
    pages = load_pages()
    if args.prod:
        problems = release_problems(cfg, pages, Path(args.app).resolve() if args.app else None, args.preview)
        if problems:
            sys.exit("Not ready for a production build:\n  - " + "\n  - ".join(problems))
    data = json.loads(KNOWLEDGE.read_text(encoding="utf-8"))
    entries = data["entries"]
    og = SITE / "assets" / "og.png"
    if not og.exists():
        make_og(og)

    digest = hashlib.sha1()
    for p in sorted((SITE / "assets").glob("site.*")):
        digest.update(p.read_bytes())
    kb = [{k: e[k] for k in ("id", "q", "a", "keywords")} | {"faq": bool(e.get("faq"))} for e in entries]
    values = {
        "{{SITE_URL}}": cfg["site_url"],
        "{{APP_URL}}": cfg["app_url"],
        "{{API_BASE}}": cfg["api_base"],
        "{{CONTACT_EMAIL}}": html.escape(cfg.get("contact_email", "")),
        "{{VERSION}}": digest.hexdigest()[:10],
        "{{CSP}}": csp(cfg),
        "{{YEAR}}": str(dt.date.today().year),
        "<!--@FAQ-->": faq_html(entries),
        "<!--@JSONLD-->": json_ld(cfg, entries),
        "<!--@KB-->": script_json({"entries": kb}, "kb"),
    }

    footer = (SITE / "_partials" / "footer.html").read_text(encoding="utf-8")
    layout = (SITE / "_layout" / "page.html").read_text(encoding="utf-8")

    def build(text: str) -> str:
        text = render(text.replace("<!--@FOOTER-->", footer), values, cfg)
        if args.preview:
            text = re.sub(r'<meta name="robots" content="[^"]*">', '<meta name="robots" content="noindex, nofollow">', text)
        return text

    out = Path(args.out).resolve()
    if out.exists():
        shutil.rmtree(out)
    out.mkdir(parents=True)
    for src in SITE.rglob("*"):
        rel = src.relative_to(SITE)
        if src.is_dir() or rel.name in SKIP or rel.parts[0] in SKIP_DIRS:
            continue
        dst = out / rel
        dst.parent.mkdir(parents=True, exist_ok=True)
        if src.suffix in TEMPLATED and src.parent == SITE:
            text = build(src.read_text(encoding="utf-8"))
            if rel.name == "_headers":
                text += page_headers(cfg, pages, args.preview)
            if rel.name == "robots.txt" and args.preview:
                text = "# Preview build: not for search engines.\nUser-agent: *\nDisallow: /\n"
            dst.write_text(text, encoding="utf-8", newline="\n")
        else:
            shutil.copy2(src, dst)
    for pg in pages:
        (out / f"{pg['slug']}.html").write_text(build(page_html(layout, pg, cfg, args.preview)),
                                                encoding="utf-8", newline="\n")
    (out / "sitemap.xml").write_text(sitemap(cfg, pages), encoding="utf-8", newline="\n")
    if cfg.get("contact_email"):
        (out / ".well-known").mkdir(exist_ok=True)
        (out / ".well-known" / "security.txt").write_text(security_txt(cfg), encoding="utf-8", newline="\n")
    (out / "llms-full.txt").write_text(llms_full(cfg, data), encoding="utf-8", newline="\n")

    if args.app:
        app = Path(args.app).resolve()
        if not (app / "index.html").exists():
            sys.exit(f"No Flutter web build at {app}")
        if '<base href="/app/">' not in (app / "index.html").read_text(encoding="utf-8"):
            sys.exit("The Flutter build was not made with --base-href /app/")
        shutil.copytree(app, out / "app")

    mode = "production preview (noindex)" if args.preview else "production" if args.prod else "development"
    print(f"Website built in {out}  [{mode}]")
    drafts = [pg["slug"] for pg in pages if pg["status"] != "approved"]
    if drafts:
        print(f"  note: draft pages (noindex, not in sitemap): {', '.join(drafts)}")
    print(f"  site {cfg['site_url']}/   app {cfg['app_url']}   api {cfg['api_base']}")
    if not cfg.get("contact_email"):
        print("  note: contact_email is empty, so contact links are left out")


if __name__ == "__main__":
    main()
