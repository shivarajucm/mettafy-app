"""Settings from the environment (.env). One object, imported everywhere."""

from functools import lru_cache

from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    model_config = SettingsConfigDict(env_file=".env", extra="ignore")

    env: str = "development"

    database_url: str = "postgresql+asyncpg://mettafy:mettafy-local@db:5432/mettafy"
    database_ssl: bool = False

    jwt_secret: str = "change-me"
    access_token_minutes: int = 30
    refresh_token_days: int = 30

    ollama_url: str = "http://ollama:11434"
    chat_model: str = "gemma3:4b"
    embed_model: str = "nomic-embed-text"
    embed_dim: int = 768  # nomic-embed-text

    cors_origins: str = "http://localhost:8765"

    seed_demo: bool = True
    seed_password: str = "Mettafy-demo-2026"
    seed_totp_secret: str = "METTAFYDEMOTOTPKEYABCDEFGHIJKLMN"

    # Razorpay (billing). All three empty = demo payments, no money moves.
    razorpay_key_id: str = ""
    razorpay_key_secret: str = ""
    razorpay_webhook_secret: str = ""

    # Cloudflare Realtime (video consultations). All four empty = demo calls
    # (the app simulates the call, nothing is sent). App ID and token come
    # from Realtime → SFU; the TURN key ID and token from Realtime → TURN.
    cf_realtime_app_id: str = ""
    cf_realtime_app_token: str = ""
    cf_turn_key_id: str = ""
    cf_turn_key_token: str = ""

    # Background jobs inside the API (app/jobs.py): Pro expiry and renewal
    # reminders, privacy purge. 0 or JOBS_ENABLED=false switches them off.
    jobs_interval_seconds: int = 3600

    # Deleted accounts go to cold storage when their 30-day window ends
    # (app/modules/archive) and can be restored. Bundles older than this many
    # days are erased for good; 0 keeps them until restored or erased on request.
    cold_storage_days: int = 0
    jobs_enabled: bool = True

    # Images (session covers, banners) served at /media. Files in
    # media/covers/<slug>.webp|jpg|png are picked up without a restart.
    media_dir: str = "/srv/media"

    # Assessments. Approved wording of licensed questionnaires (and their
    # validated translations) is kept out of the code, in
    # <licensed_text_dir>/<instrument_id>/<language>.json (see
    # app/modules/assessment/wording.py). The release gate hides any check
    # whose licence, wording or clinical sign-off is not in place; unset, it
    # is on when ENV=production.
    licensed_text_dir: str = "/srv/licensed"
    assessment_release_gate: bool | None = None

    # Assessment media (app/core/storage.py): people's recordings and the
    # approved stimulus library. CLOUDINARY_URL =
    # cloudinary://<api_key>:<api_secret>@<cloud_name>; empty = private files
    # under STORAGE_DIR (development). Everything on Cloudinary is uploaded as
    # "authenticated" (no public URL) under CLOUDINARY_FOLDER.
    cloudinary_url: str = ""
    cloudinary_folder: str = "mettafy"
    storage_dir: str = "/srv/storage"
    # Raw recordings are deleted once processed unless the person chose to
    # keep them; kept ones are deleted after this many days.
    recording_keep_days: int = 7
    # Media processing worker (assessment/processing.py): polls the job
    # table this often. 0 switches it off (jobs then run on the hourly loop).
    assessment_worker_seconds: int = 5
    # Speech-to-text for the speech tasks: "none" (timing and voice
    # measurements only) or "faster_whisper" (needs requirements-speech.txt).
    transcribe_backend: str = "none"
    whisper_model: str = "small"

    # 'Ask Mettafy' on the public website (app/modules/site). Questions are
    # matched to published facts by keywords plus embeddings (fast on CPU).
    # Writing the answer with the chat model is off by default: on a CPU it
    # takes over a minute. Turn it on with a GPU or a hosted model; answers
    # slower than the timeout fall back to the published wording.
    site_ask_generate: bool = False
    site_ask_timeout_seconds: int = 15

    @property
    def cors_list(self) -> list[str]:
        return [o.strip() for o in self.cors_origins.split(",") if o.strip()]

    @property
    def is_dev(self) -> bool:
        return self.env == "development"

    @property
    def is_production(self) -> bool:
        return self.env == "production"

    def production_problems(self) -> list[str]:
        """Settings that must not reach real users. The API refuses to start
        with ENV=production while any of these is true (docs/DEPLOY.md)."""
        p: list[str] = []
        weak = {"change-me", "change-me-to-a-long-random-string"}
        if self.jwt_secret in weak or len(self.jwt_secret) < 32:
            p.append("JWT_SECRET must be a random string of at least 32 characters "
                     "(python -c \"import secrets; print(secrets.token_urlsafe(48))\")")
        if self.seed_demo:
            p.append("SEED_DEMO must be false: demo accounts have published passwords")
        if "mettafy-local" in self.database_url:
            p.append("DATABASE_URL still uses the local development database password")
        origins = self.cors_list
        if not origins:
            p.append("CORS_ORIGINS must list the website origin, e.g. https://mettafy.in")
        for o in origins:
            if o == "*" or not o.startswith("https://") or "localhost" in o or "127.0.0.1" in o:
                p.append(f"CORS_ORIGINS may only contain public https origins, not {o!r}")
        kid, secret = self.razorpay_key_id.strip(), self.razorpay_key_secret.strip()
        if not kid.startswith("rzp_live_") or not secret or not self.razorpay_webhook_secret.strip():
            p.append("Razorpay needs live keys (RAZORPAY_KEY_ID rzp_live_…, RAZORPAY_KEY_SECRET) and "
                     "RAZORPAY_WEBHOOK_SECRET: without them Pro would be granted by demo payments")
        if not self.cf_realtime_app_id.strip() or not self.cf_realtime_app_token.strip():
            p.append("CF_REALTIME_APP_ID and CF_REALTIME_APP_TOKEN are required: without them "
                     "video sessions with professionals are only simulated")
        if not self.cloudinary_url.strip().startswith("cloudinary://"):
            p.append("CLOUDINARY_URL is required: without it assessment recordings and stimuli are "
                     "kept on the server's own disk")
        return p


@lru_cache
def get_settings() -> Settings:
    return Settings()


settings = get_settings()
