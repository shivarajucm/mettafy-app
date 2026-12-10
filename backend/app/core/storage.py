"""Private object storage for assessment media: people's recordings (audio,
video) and the approved stimulus library (images, sounds).

Two providers behind one small interface:

* **Cloudinary** when CLOUDINARY_URL is set (``cloudinary://<key>:<secret>@<cloud>``).
  Everything is uploaded with ``type=authenticated``: nothing has a public
  URL. Reading goes through the API's signed, expiring download URL
  (``private_download_url``). Uses Cloudinary's REST API over httpx, so no
  SDK is needed.
* **Local** otherwise: files under STORAGE_DIR (not served by /media). Used
  in development and tests.

Objects are addressed by a key we choose (``recordings/<user>/<id>``,
``stimuli/<asset>/<version>``); the provider and key are stored with the row
so a later provider change leaves old rows readable. Nothing here logs
content or URLs."""

import hashlib
import hmac
import mimetypes
import re
import time
from dataclasses import dataclass
from pathlib import Path
from urllib.parse import unquote, urlencode, urlsplit

import httpx

from app.core.config import settings

_SAFE_KEY = re.compile(r"^[a-z0-9][a-z0-9/_.-]{0,250}$")


class StorageError(RuntimeError):
    """The store refused or could not be reached. The message is for logs,
    never shown to a person as is."""


@dataclass(frozen=True)
class Stored:
    provider: str  # local | cloudinary
    key: str
    size: int
    sha256: str
    # Cloudinary: resource_type (image | video | raw) and the delivered format.
    resource_type: str = "raw"
    fmt: str = ""


def check_key(key: str) -> str:
    if not _SAFE_KEY.match(key) or ".." in key:
        raise StorageError("unsafe storage key")
    return key


def sha256(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


# ── Local ───────────────────────────────────────────────────────────────────
class LocalStore:
    name = "local"

    def __init__(self, root: str | Path):
        self.root = Path(root)

    def _path(self, key: str) -> Path:
        return self.root / check_key(key)

    async def put(self, key: str, data: bytes, content_type: str) -> Stored:
        p = self._path(key)
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_bytes(data)
        return Stored("local", key, len(data), sha256(data), _resource_type(content_type), _ext(content_type))

    async def get(self, key: str, *, resource_type: str = "raw", fmt: str = "") -> bytes:
        try:
            return self._path(key).read_bytes()
        except FileNotFoundError as e:
            raise StorageError("object not found") from e

    async def delete(self, key: str, *, resource_type: str = "raw") -> None:
        try:
            self._path(key).unlink()
        except FileNotFoundError:
            pass

    def download_url(self, key: str, *, resource_type: str = "raw", fmt: str = "", ttl: int = 300) -> str | None:
        return None  # served through the API (see assessment media routes)


# ── Cloudinary ──────────────────────────────────────────────────────────────
def parse_cloudinary_url(url: str) -> tuple[str, str, str]:
    """cloudinary://<api_key>:<api_secret>@<cloud_name> → (cloud, key, secret)."""
    u = urlsplit(url.strip())
    if u.scheme != "cloudinary" or not u.hostname or not u.username or not u.password:
        raise StorageError("CLOUDINARY_URL must look like cloudinary://<api_key>:<api_secret>@<cloud_name>")
    return u.hostname, unquote(u.username), unquote(u.password)


def cloudinary_signature(params: dict, secret: str) -> str:
    """Cloudinary's request signature: SHA-1 of the sorted ``k=v`` pairs
    joined with ``&``, followed by the API secret. ``file``, ``api_key``,
    ``resource_type`` and ``cloud_name`` are never signed."""
    skip = {"file", "api_key", "resource_type", "cloud_name", "signature"}
    pairs = "&".join(f"{k}={params[k]}" for k in sorted(params) if k not in skip and params[k] not in (None, ""))
    return hashlib.sha1((pairs + secret).encode()).hexdigest()


class CloudinaryStore:
    name = "cloudinary"
    API = "https://api.cloudinary.com/v1_1"

    def __init__(self, url: str, folder: str = "mettafy", timeout: float = 120.0):
        self.cloud, self.key, self.secret = parse_cloudinary_url(url)
        self.folder = folder.strip("/")
        self.timeout = timeout

    def _public_id(self, key: str) -> str:
        # Cloudinary keeps the extension out of the public id for image/video.
        return f"{self.folder}/{check_key(key)}"

    def _signed(self, params: dict) -> dict:
        p = {k: v for k, v in params.items() if v not in (None, "")}
        p["timestamp"] = int(time.time())
        p["signature"] = cloudinary_signature(p, self.secret)
        p["api_key"] = self.key
        return p

    async def put(self, key: str, data: bytes, content_type: str) -> Stored:
        rtype = _resource_type(content_type)
        params = self._signed({"public_id": self._public_id(key), "type": "authenticated", "overwrite": "true",
                               "invalidate": "true"})
        async with httpx.AsyncClient(timeout=self.timeout) as c:
            r = await c.post(f"{self.API}/{self.cloud}/{rtype}/upload", data=params,
                             files={"file": (key.rsplit("/", 1)[-1], data, content_type)})
        if r.status_code >= 300:
            raise StorageError(f"cloudinary upload failed: HTTP {r.status_code}")
        j = r.json()
        return Stored("cloudinary", key, len(data), sha256(data), rtype, j.get("format") or _ext(content_type))

    def download_url(self, key: str, *, resource_type: str = "raw", fmt: str = "", ttl: int = 300) -> str:
        """Signed URL that stops working after `ttl` seconds."""
        p = self._signed({"public_id": self._public_id(key), "type": "authenticated", "format": fmt or None,
                          "expires_at": int(time.time()) + ttl, "attachment": "false"})
        return f"{self.API}/{self.cloud}/{resource_type}/download?{urlencode(p)}"

    async def get(self, key: str, *, resource_type: str = "raw", fmt: str = "") -> bytes:
        async with httpx.AsyncClient(timeout=self.timeout, follow_redirects=True) as c:
            r = await c.get(self.download_url(key, resource_type=resource_type, fmt=fmt, ttl=120))
        if r.status_code >= 300:
            raise StorageError(f"cloudinary download failed: HTTP {r.status_code}")
        return r.content

    async def delete(self, key: str, *, resource_type: str = "raw") -> None:
        params = self._signed({"public_id": self._public_id(key), "type": "authenticated", "invalidate": "true"})
        async with httpx.AsyncClient(timeout=self.timeout) as c:
            r = await c.post(f"{self.API}/{self.cloud}/{resource_type}/destroy", data=params)
        if r.status_code >= 300:
            raise StorageError(f"cloudinary delete failed: HTTP {r.status_code}")
        result = (r.json() or {}).get("result")
        if result not in ("ok", "not found"):
            raise StorageError(f"cloudinary delete refused: {result}")


def _resource_type(content_type: str) -> str:
    # Cloudinary files audio under "video".
    if content_type.startswith("image/"):
        return "image"
    if content_type.startswith(("audio/", "video/")):
        return "video"
    return "raw"


def _ext(content_type: str) -> str:
    special = {"audio/wav": "wav", "audio/x-wav": "wav", "audio/wave": "wav", "video/webm": "webm",
               "audio/webm": "webm", "video/mp4": "mp4", "image/webp": "webp", "image/png": "png",
               "image/jpeg": "jpg", "audio/ogg": "ogg", "video/quicktime": "mov", "audio/mpeg": "mp3"}
    if content_type in special:
        return special[content_type]
    guess = mimetypes.guess_extension(content_type) or ""
    return guess.lstrip(".")


_store: LocalStore | CloudinaryStore | None = None


def store() -> LocalStore | CloudinaryStore:
    global _store
    if _store is None:
        url = settings.cloudinary_url.strip()
        _store = CloudinaryStore(url, settings.cloudinary_folder) if url else LocalStore(settings.storage_dir)
    return _store


def set_store(s: LocalStore | CloudinaryStore | None) -> None:
    """Tests swap the provider."""
    global _store
    _store = s


def store_for(provider: str) -> LocalStore | CloudinaryStore:
    """The store an existing object lives in (a row keeps its provider)."""
    s = store()
    if s.name == provider:
        return s
    if provider == "local":
        return LocalStore(settings.storage_dir)
    raise StorageError(f"object is in {provider}, which is not configured")


# ── Signed links served by the API (local objects, stimuli) ────────────────
def link_signature(ref: str, expires: int) -> str:
    msg = f"{ref}:{expires}".encode()
    return hmac.new(settings.jwt_secret.encode(), msg, hashlib.sha256).hexdigest()[:32]


def signed_query(ref: str, ttl: int = 600) -> dict:
    exp = int(time.time()) + ttl
    return {"exp": exp, "sig": link_signature(ref, exp)}


def check_link(ref: str, exp: int, sig: str) -> bool:
    return exp >= time.time() and hmac.compare_digest(link_signature(ref, exp), sig)
