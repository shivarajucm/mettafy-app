FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

WORKDIR /srv
# ffmpeg: audio track of assessment video interviews (run as a separate program).
RUN apt-get update && apt-get install -y --no-install-recommends ffmpeg && rm -rf /var/lib/apt/lists/*
COPY requirements.txt .
RUN pip install -r requirements.txt

COPY app ./app
COPY tests ./tests
COPY pytest.ini .

# Not root inside the container.
RUN useradd --create-home mettafy && mkdir -p /srv/media/covers /srv/media/banners /srv/storage \
    && chown -R mettafy /srv/media /srv/storage
USER mettafy

EXPOSE 8000
# --proxy-headers: behind Caddy (docker-compose.prod.yml) the client address
# comes from X-Forwarded-For, which the website assistant's rate limit uses.
# One worker: that rate limit and the background jobs live in this process.
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000", "--proxy-headers", "--forwarded-allow-ips", "*"]
