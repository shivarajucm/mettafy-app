"""Serves a built web folder for local testing, telling browsers to
revalidate every file so a rebuild shows up on a normal refresh.

    python tool/serve_web.py [port] [directory]

Default directory: build/www (public site + app at /app/, see
tool/build_site.py), else build/web. When the folder has a `_headers` file
(Netlify / Cloudflare Pages format) its headers are applied, so the site's
Content-Security-Policy is tested locally too. Missing pages get 404.html."""

import functools
import http.server
import os
import sys
from pathlib import Path


def parse_headers(root: str) -> list[tuple[str, list[tuple[str, str]]]]:
    path = Path(root) / "_headers"
    if not path.exists():
        return []
    rules: list[tuple[str, list[tuple[str, str]]]] = []
    for line in path.read_text(encoding="utf-8").splitlines():
        if not line.strip() or line.lstrip().startswith("#"):
            continue
        if not line[0].isspace():
            rules.append((line.strip(), []))
        elif rules and ":" in line:
            k, v = line.strip().split(":", 1)
            rules[-1][1].append((k.strip(), v.strip()))
    return rules


def matches(pattern: str, path: str) -> bool:
    if pattern.endswith("*"):
        return path.startswith(pattern[:-1])
    return path == pattern


class Handler(http.server.SimpleHTTPRequestHandler):
    rules: list = []

    def end_headers(self):
        path = self.path.split("?", 1)[0].split("#", 1)[0]
        merged: dict[str, str] = {}
        for pattern, headers in self.rules:
            if matches(pattern, path):
                merged.update(headers)
        # Local testing: always revalidate (unchanged files are a cheap 304),
        # and HSTS on localhost would only get in the way.
        merged["Cache-Control"] = "no-cache"
        merged.pop("Strict-Transport-Security", None)
        for k, v in merged.items():
            self.send_header(k, v)
        super().end_headers()

    def send_head(self):
        # Hide the headers file itself.
        path = self.path.split("?", 1)[0]
        if path == "/_headers":
            self.send_error(404)
            return None
        # Pretty URLs like Cloudflare Pages: /privacy serves privacy.html.
        if path != "/" and "." not in path.rsplit("/", 1)[-1] and not path.endswith("/"):
            if (Path(self.directory) / (path.lstrip("/") + ".html")).is_file():
                self.path = path + ".html" + self.path[len(path):]
        return super().send_head()

    def send_error(self, code, message=None, explain=None):
        page = Path(self.directory) / "404.html"
        if code == 404 and page.exists():
            body = page.read_bytes()
            self.send_response(404)
            self.send_header("Content-Type", "text/html; charset=utf-8")
            self.send_header("Content-Length", str(len(body)))
            self.end_headers()
            if self.command != "HEAD":
                self.wfile.write(body)
            return
        super().send_error(code, message, explain)

    def log_message(self, *args):  # quiet console
        pass


Handler.extensions_map = {**http.server.SimpleHTTPRequestHandler.extensions_map,
                          ".webmanifest": "application/manifest+json", ".wasm": "application/wasm",
                          ".mjs": "text/javascript", ".js": "text/javascript", ".txt": "text/plain; charset=utf-8",
                          ".woff2": "font/woff2", ".webp": "image/webp", ".svg": "image/svg+xml"}


def main() -> None:
    port = int(sys.argv[1]) if len(sys.argv) > 1 else 8765
    root = sys.argv[2] if len(sys.argv) > 2 else ("build/www" if os.path.isdir("build/www") else "build/web")
    Handler.rules = parse_headers(root)
    handler = functools.partial(Handler, directory=root)
    with http.server.ThreadingHTTPServer(("127.0.0.1", port), handler) as httpd:
        print(f"Mettafy web: http://localhost:{port}  (serving {root})")
        if (Path(root) / "app").is_dir():
            print(f"  app:       http://localhost:{port}/app/")
        httpd.serve_forever()


if __name__ == "__main__":
    main()
