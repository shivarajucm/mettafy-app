"""Screenshots of app routes at phone and desktop size, signed out, in a
fresh headless Chrome. For design review of public screens (Welcome,
sign-in, onboarding).

    python tool/app_shot/screens.py OUT_DIR [route ...] [--wait 4] [--steps N]

Routes are hash paths such as /welcome or /sign-in (default: welcome,
sign-in, onboarding). The app must be served on :5000 (tool/serve_web.py).
With --steps N the onboarding route is also captured after pressing the
primary button N times (each step saved as onboarding-<n>)."""

import argparse
import re
import base64
import json
import shutil
import subprocess
import tempfile
import time
import urllib.request
from pathlib import Path

import websocket

CHROME = r"C:\Program Files\Google\Chrome\Application\chrome.exe"
APP = "http://localhost:5000/"
PORT = 9334
SIZES = {"phone": (390, 844, 2, True), "desktop": (1440, 900, 1, False)}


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
            if m.get("id") == my:
                if "error" in m:
                    raise RuntimeError(f"{method}: {m['error']}")
                return m.get("result", {})


def shoot(tab: Tab, path: Path) -> None:
    shot = tab.call("Page.captureScreenshot", format="png")
    path.write_bytes(base64.b64decode(shot["data"]))
    print("  ", path.name)


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("out")
    ap.add_argument("routes", nargs="*", default=["/welcome", "/sign-in", "/onboarding"])
    ap.add_argument("--wait", type=float, default=4)
    ap.add_argument("--only", choices=list(SIZES))
    ap.add_argument("--app", default=APP, help="app URL (default %(default)s)")
    args = ap.parse_args()
    out = Path(args.out)
    out.mkdir(parents=True, exist_ok=True)

    profile = tempfile.mkdtemp(prefix="mf-shots-")
    chrome = subprocess.Popen([CHROME, "--headless=new", f"--remote-debugging-port={PORT}",
                               f"--user-data-dir={profile}", "--no-first-run", "--hide-scrollbars",
                               "--force-color-profile=srgb", "about:blank"],
                              stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    try:
        for _ in range(50):
            try:
                pages = json.load(urllib.request.urlopen(f"http://127.0.0.1:{PORT}/json"))
                ws = next(p["webSocketDebuggerUrl"] for p in pages if p["type"] == "page")
                break
            except Exception:
                time.sleep(0.2)
        tab = Tab(ws)
        tab.call("Page.enable")
        tab.call("Emulation.setLocaleOverride", locale="en-IN")
        for name, (w, h, dpr, mobile) in SIZES.items():
            if args.only and name != args.only:
                continue
            tab.call("Emulation.setDeviceMetricsOverride", width=w, height=h,
                     deviceScaleFactor=dpr, mobile=mobile)
            for route in args.routes:
                tab.call("Page.navigate", url=f"{args.app}#{route}")
                time.sleep(1)
                tab.call("Page.reload", ignoreCache=True)  # a hash change alone doesn't reload
                time.sleep(args.wait)
                slug = re.sub(r"[^A-Za-z0-9]+", "-", route).strip("-") or "root"
                shoot(tab, out / f"{name}-{slug}.png")
    finally:
        chrome.terminate()
        time.sleep(0.5)
        shutil.rmtree(profile, ignore_errors=True)


if __name__ == "__main__":
    main()
