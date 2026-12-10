"""Screenshot the real app's Home screen for the website hero.

Signs in as the local demo member, then drives headless Chrome over the
DevTools protocol: a 390 x 844 phone viewport at 3x, an evening clock, and the
member's name blanked and the week-summary lead chosen in the browser's copy
of the API responses (see EDITS), so no name appears on the public site. Nothing in the database changes.

Needs the API on :8000 (local demo data, SEED_DEMO) and the app served on
:5000 (flutter build web, then tool/serve_web.py 5000 build/web-dev).

    python tool/app_shot/shoot_app.py OUT.png [--desktop]
"""

import base64
import io
import json
import os
import subprocess
import sys
import tempfile
import time
import urllib.request
from datetime import datetime, timedelta, timezone
from pathlib import Path

import websocket  # websocket-client
from PIL import Image

ROOT = Path(__file__).resolve().parents[2]
API = "http://localhost:8000/api"
APP = "http://localhost:5000/"
CHROME = r"C:\Program Files\Google\Chrome\Application\chrome.exe"
PORT = 9333
EVENING_HOUR = 19  # the hero's floating cards assume an evening screen
STATUS = 47  # phone status bar height (pt), drawn by statusbar.html


def env(key: str) -> str:
    for line in (ROOT / "backend" / ".env").read_text(encoding="utf-8").splitlines():
        if line.startswith(key + "="):
            return line.split("=", 1)[1].strip()
    sys.exit(f"{key} missing from backend/.env")


def login() -> dict:
    body = json.dumps({"email": "maya@mettafy.test", "password": env("SEED_PASSWORD"),
                       "role": "consumer"}).encode()
    req = urllib.request.Request(f"{API}/auth/login", body, {"Content-Type": "application/json"})
    with urllib.request.urlopen(req, timeout=20) as r:
        return json.load(r)


def _offset_hours() -> int:
    utc = datetime.now(timezone.utc).hour
    return (EVENING_HOUR - utc + 12) % 24 - 12  # -12..11


def evening_zone() -> str:
    """An Etc/GMT zone where the local hour is now EVENING_HOUR."""
    off = _offset_hours()
    return "UTC" if off == 0 else f"Etc/GMT{'-' if off > 0 else '+'}{abs(off)}"  # POSIX sign


def _png(b64: str) -> "Image.Image":
    return Image.open(io.BytesIO(base64.b64decode(b64)))


def _me(j: dict) -> None:
    # No name anywhere on the public site; English whatever the demo was left on.
    j["first_name"] = ""
    j["full_name"] = ""
    if isinstance(j.get("profile"), dict):
        j["profile"]["language"] = "en"
    return j


def _summary(j: dict) -> None:
    # The "returning member" lead (the week summary): no appointment card,
    # so no professional's name. Today's mood shows as "Good".
    j["lead"] = "returning"
    j["today_mood"] = 4
    return j


def _today(j):
    # Today's check-in: mood "Good" (4 of 5), matching the hero's
    # "Check-in saved" card.
    j = j if isinstance(j, dict) else {}
    j.setdefault("saved_at", datetime.now(timezone.utc).isoformat())
    j["mood"] = 4
    return j


# Changes made to the browser's copy of these responses only.
EDITS = {"/api/me": _me, "/api/home/summary": _summary, "/api/checkins/today": _today}


class Tab:
    def __init__(self, ws_url: str):
        self.ws = websocket.create_connection(ws_url, timeout=60)
        self.n = 0

    def call(self, method: str, **params):
        self.n += 1
        my = self.n
        self.ws.send(json.dumps({"id": my, "method": method, "params": params}))
        while True:
            m = json.loads(self.ws.recv())
            if m.get("method") == "Fetch.requestPaused":
                self.on_paused(m["params"])
            elif m.get("id") == my:
                if "error" in m:
                    raise RuntimeError(f"{method}: {m['error']}")
                return m.get("result", {})

    def pump(self, seconds: float):
        end = time.time() + seconds
        self.ws.settimeout(0.25)
        while time.time() < end:
            try:
                m = json.loads(self.ws.recv())
            except websocket.WebSocketTimeoutException:
                continue
            if m.get("method") == "Fetch.requestPaused":
                self.on_paused(m["params"])
        self.ws.settimeout(60)

    def on_paused(self, p):
        rid = p["requestId"]
        path = p["request"]["url"].split("?")[0]
        edit = next((f for suffix, f in EDITS.items() if path.endswith(suffix)), None)
        if p["request"]["method"] == "GET" and edit and "responseStatusCode" in p \
                and p["responseStatusCode"] == 200:
            body = self.call_raw("Fetch.getResponseBody", requestId=rid)
            raw = base64.b64decode(body["body"]) if body.get("base64Encoded") else body["body"].encode()
            j = json.loads(raw)
            j = edit(j)
            self.call_raw("Fetch.fulfillRequest", requestId=rid, responseCode=200,
                          responseHeaders=p.get("responseHeaders", []),
                          body=base64.b64encode(json.dumps(j).encode()).decode())
        else:
            self.call_raw("Fetch.continueRequest", requestId=rid)

    def call_raw(self, method, **params):
        # Nested call while handling an event: same socket, wait for this id
        # (with a full timeout, not pump()'s short polling one).
        self.n += 1
        my = self.n
        before = self.ws.gettimeout()
        self.ws.settimeout(60)
        try:
            self.ws.send(json.dumps({"id": my, "method": method, "params": params}))
            while True:
                m = json.loads(self.ws.recv())
                if m.get("id") == my:
                    return m.get("result", {})
                if m.get("method") == "Fetch.requestPaused":
                    self.on_paused(m["params"])
        finally:
            self.ws.settimeout(before)


def main() -> None:
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    desktop = "--desktop" in sys.argv  # 1440 x 900 check of the web layout
    out = Path(args[0] if args else "app-home.png").resolve()
    auth = login()
    profile = tempfile.mkdtemp(prefix="mf-shot-")
    chrome = subprocess.Popen([CHROME, "--headless=new", f"--remote-debugging-port={PORT}",
                               f"--user-data-dir={profile}", "--hide-scrollbars",
                               "--no-first-run", "about:blank"],
                              stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    try:
        for _ in range(50):
            try:
                tabs = json.load(urllib.request.urlopen(f"http://127.0.0.1:{PORT}/json", timeout=2))
                page = next(t for t in tabs if t["type"] == "page")
                break
            except Exception:
                time.sleep(0.2)
        else:
            sys.exit("Chrome did not start")
        t = Tab(page["webSocketDebuggerUrl"])
        if desktop:
            t.call("Emulation.setDeviceMetricsOverride", width=1440, height=900,
                   deviceScaleFactor=1, mobile=False)
        else:
            t.call("Emulation.setDeviceMetricsOverride", width=390, height=844 - STATUS,
                   deviceScaleFactor=3, mobile=True)
        t.call("Emulation.setTimezoneOverride", timezoneId=evening_zone())
        t.call("Emulation.setLocaleOverride", locale="en-IN")
        t.call("Page.enable")
        t.call("Page.navigate", url=APP + "#/welcome")
        t.pump(4)
        store = {"flutter.mf.access": json.dumps(auth["access_token"]),
                 "flutter.mf.refresh": json.dumps(auth["refresh_token"])}
        t.call("Runtime.evaluate", expression="".join(
            f"localStorage.setItem({json.dumps(k)}, {json.dumps(v)});" for k, v in store.items()))
        t.call("Fetch.enable", patterns=[{"urlPattern": f"*{k}*", "requestStage": "Response"} for k in EDITS])
        t.call("Page.navigate", url=APP + "#/home")
        t.call("Page.reload", ignoreCache=True)  # a hash change alone keeps the old app
        t.pump(12)  # app start, data, entrance animations
        app = _png(t.call("Page.captureScreenshot", format="png")["data"])
        if desktop:
            app.save(out)
            print(f"saved {out}")
            return
        t.call("Fetch.disable")
        bg = "%02X%02X%02X" % app.getpixel((4, 4))[:3]
        local = datetime.now(timezone.utc).astimezone(
            timezone(timedelta(hours=_offset_hours())))
        clock = f"{local.hour % 12 or 12}:{local.minute:02d}"
        t.call("Emulation.setDeviceMetricsOverride", width=390, height=STATUS,
               deviceScaleFactor=3, mobile=True)
        bar_url = (Path(__file__).with_name("statusbar.html").as_uri()
                   + f"?t={clock}&bg={bg}")
        t.call("Page.navigate", url=bar_url)
        t.pump(3)
        bar = _png(t.call("Page.captureScreenshot", format="png")["data"])
        full = Image.new("RGB", (app.width, bar.height + app.height))
        full.paste(bar.convert("RGB"), (0, 0))
        full.paste(app.convert("RGB"), (0, bar.height))
        full.save(out)
        print(f"saved {out} ({full.width}x{full.height}, clock {clock})")
    finally:
        chrome.terminate()


if __name__ == "__main__":
    main()
