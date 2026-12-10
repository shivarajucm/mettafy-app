"""The production start-up check (Settings.production_problems)."""

from app.core.config import Settings

GOOD = dict(
    env="production",
    jwt_secret="x" * 48,
    seed_demo=False,
    database_url="postgresql+asyncpg://postgres.ref:secret@pooler.supabase.com:5432/postgres",
    cors_origins="https://mettafy.in,https://www.mettafy.in",
    razorpay_key_id="rzp_live_abc",
    razorpay_key_secret="s",
    razorpay_webhook_secret="w",
    cf_realtime_app_id="a",
    cf_realtime_app_token="t",
    cloudinary_url="cloudinary://key:secret@mettafy",
)


def problems(**over) -> list[str]:
    return Settings(_env_file=None, **(GOOD | over)).production_problems()


def test_a_complete_production_config_passes():
    assert problems() == []


def test_the_development_defaults_are_all_refused(monkeypatch):
    # Only the built-in defaults: ignore whatever this machine's environment sets.
    for name in Settings.model_fields:
        monkeypatch.delenv(name.upper(), raising=False)
    p = Settings(_env_file=None, env="production").production_problems()
    text = " ".join(p)
    for key in ("JWT_SECRET", "SEED_DEMO", "DATABASE_URL", "CORS_ORIGINS", "Razorpay", "CF_REALTIME",
                "CLOUDINARY_URL"):
        assert key in text


def test_cors_must_be_public_https():
    assert problems(cors_origins="*")
    assert problems(cors_origins="http://mettafy.in")
    assert problems(cors_origins="https://mettafy.in,http://localhost:8765")
    assert problems(cors_origins="")


def test_test_mode_payment_keys_are_refused():
    assert problems(razorpay_key_id="rzp_test_abc")
    assert problems(razorpay_webhook_secret="")


def test_short_secret_is_refused():
    assert problems(jwt_secret="short-but-not-default")
