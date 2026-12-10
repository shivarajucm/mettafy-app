"""Live video consultations over the Cloudflare Realtime SFU.

The app holds one WebRTC connection per person; this module proxies every
SFU request so the Cloudflare tokens and session IDs never reach the app.
Each participant publishes `audio`, `video` and a `chat` data channel, then
subscribes to the other participant's. Nothing is recorded, and no SDP or
chat text is stored or audited."""
