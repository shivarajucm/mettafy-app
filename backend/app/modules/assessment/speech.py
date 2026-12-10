"""Speech measurements from a recording (speech tasks, video interview).

Timing and voice measures are computed with NumPy from PCM WAV: speaking
time, pauses, continuity, pitch (autocorrelation) and loudness. Word-level
measures need a transcript, which is optional (TRANSCRIBE_BACKEND); without
one they are reported as unavailable, never guessed.

These are behavioural observations of one recording. They are exploratory,
not validated for any clinical use, and depend heavily on the microphone,
the room and the language. They are never used to infer mood or a
condition. Jitter and shimmer are not reported: they are not reliable from
phone and browser microphones."""

import io
import logging
import re
import wave
from functools import lru_cache

import numpy as np

from app.core.config import settings

log = logging.getLogger("mettafy.assessment.speech")

FEATURES_VERSION = "s1.0"
FRAME_S, HOP_S = 0.025, 0.010
MIN_SPEECH_S, MERGE_GAP_S = 0.10, 0.20
PAUSE_S, LONG_PAUSE_S = 0.25, 2.0
F0_MIN, F0_MAX = 75.0, 400.0


class AudioError(ValueError):
    pass


def read_wav(data: bytes) -> tuple[np.ndarray, int]:
    """Mono float32 in −1…1 and the sample rate."""
    try:
        with wave.open(io.BytesIO(data), "rb") as w:
            ch, width, rate, n = w.getnchannels(), w.getsampwidth(), w.getframerate(), w.getnframes()
            raw = w.readframes(n)
    except (wave.Error, EOFError) as e:
        raise AudioError("not a readable WAV file") from e
    if rate < 8000 or n == 0:
        raise AudioError("recording is empty or its sample rate is too low")
    if width == 2:
        x = np.frombuffer(raw[: len(raw) - len(raw) % 2], dtype="<i2").astype(np.float32) / 32768.0
    elif width == 4:
        x = np.frombuffer(raw[: len(raw) - len(raw) % 4], dtype="<i4").astype(np.float32) / 2147483648.0
    elif width == 1:
        x = (np.frombuffer(raw, dtype=np.uint8).astype(np.float32) - 128.0) / 128.0
    else:
        raise AudioError("unsupported sample width")
    if ch > 1:
        x = x[: len(x) - len(x) % ch].reshape(-1, ch).mean(axis=1)
    return x, rate


def _frames(x: np.ndarray, rate: int) -> tuple[np.ndarray, int, int]:
    flen, hop = int(FRAME_S * rate), int(HOP_S * rate)
    if len(x) < flen:
        x = np.pad(x, (0, flen - len(x)))
    n = 1 + (len(x) - flen) // hop
    idx = np.arange(flen)[None, :] + hop * np.arange(n)[:, None]
    return x[idx], flen, hop


def _segments(mask: np.ndarray) -> list[tuple[int, int]]:
    """[start, end) runs of True."""
    if not mask.any():
        return []
    d = np.diff(np.concatenate(([0], mask.astype(np.int8), [0])))
    return list(zip(np.flatnonzero(d == 1), np.flatnonzero(d == -1)))


def _f0(frame: np.ndarray, rate: int) -> float | None:
    """Fundamental frequency of one voiced frame by normalised autocorrelation."""
    f = frame - frame.mean()
    if not f.any():
        return None
    ac = np.correlate(f, f, mode="full")[len(f) - 1:]
    if ac[0] <= 0:
        return None
    ac = ac / ac[0]
    lo, hi = int(rate / F0_MAX), min(int(rate / F0_MIN), len(ac) - 1)
    if hi <= lo:
        return None
    lag = lo + int(np.argmax(ac[lo:hi]))
    if ac[lag] < 0.45:  # not clearly periodic
        return None
    return rate / lag


def analyse(data: bytes, *, min_seconds: float = 0) -> tuple[dict, dict]:
    """(features, quality) for WAV bytes."""
    x, rate = read_wav(data)
    total_s = len(x) / rate
    frames, flen, hop = _frames(x, rate)
    rms = np.sqrt(np.mean(frames ** 2, axis=1) + 1e-12)
    db = 20 * np.log10(rms + 1e-12)
    floor = float(np.percentile(db, 10))
    peak = float(np.percentile(db, 95))
    thresh = max(floor + 10.0, -50.0)
    voiced = db > thresh

    # Clean the activity mask: drop blips, close short gaps.
    segs = [(a, b) for a, b in _segments(voiced) if (b - a) * HOP_S >= MIN_SPEECH_S]
    merged: list[list[int]] = []
    for a, b in segs:
        if merged and (a - merged[-1][1]) * HOP_S < MERGE_GAP_S:
            merged[-1][1] = b
        else:
            merged.append([a, b])
    speaking_s = sum(b - a for a, b in merged) * HOP_S
    pauses = [(merged[k + 1][0] - merged[k][1]) * HOP_S for k in range(len(merged) - 1)]
    pauses = [p for p in pauses if p >= PAUSE_S]
    longest_run = max(((b - a) * HOP_S for a, b in merged), default=0.0)

    speech_mask = np.zeros(len(db), dtype=bool)
    for a, b in merged:
        speech_mask[a:b] = True
    # Pitch on every 3rd speech frame (enough for summary statistics).
    f0s = [v for k in np.flatnonzero(speech_mask)[::3] if (v := _f0(frames[k], rate))]
    f0 = np.array(f0s) if f0s else None
    pitch = {"f0_median_hz": None, "f0_iqr_semitones": None, "voiced_share": None}
    if f0 is not None and len(f0) >= 10:
        st = 12 * np.log2(f0 / np.median(f0))
        pitch = {"f0_median_hz": round(float(np.median(f0)), 1),
                 "f0_iqr_semitones": round(float(np.percentile(st, 75) - np.percentile(st, 25)), 2),
                 "voiced_share": round(len(f0) / max(1, len(np.flatnonzero(speech_mask)[::3])), 3)}

    # Spectral centroid of speech frames (brightness of the voice / mic).
    centroid = None
    if speech_mask.any():
        spec = np.abs(np.fft.rfft(frames[speech_mask] * np.hanning(flen), axis=1))
        freqs = np.fft.rfftfreq(flen, 1 / rate)
        s = spec.sum(axis=1)
        ok = s > 0
        if ok.any():
            centroid = round(float(np.median((spec[ok] @ freqs) / s[ok])), 1)

    speech_db = db[speech_mask]
    clipped = float(np.mean(np.abs(x) > 0.99))
    minutes = speaking_s / 60
    features = {
        "version": FEATURES_VERSION,
        "duration_s": round(total_s, 2),
        "speaking_s": round(speaking_s, 2),
        "speech_share": round(speaking_s / total_s, 3) if total_s else None,
        "pause_count": len(pauses),
        "pauses_per_minute": round(len(pauses) / minutes, 2) if minutes > 0 else None,
        "mean_pause_s": round(float(np.mean(pauses)), 2) if pauses else None,
        "long_pauses": sum(1 for p in pauses if p >= LONG_PAUSE_S),
        "longest_speech_run_s": round(longest_run, 2),
        "intensity_mean_db": round(float(speech_db.mean()), 1) if speech_db.size else None,
        "intensity_sd_db": round(float(speech_db.std()), 1) if speech_db.size else None,
        "spectral_centroid_hz": centroid,
        **pitch,
    }
    snr = peak - floor
    issues = []
    if speaking_s < max(min_seconds * 0.5, 3):
        issues.append("too_little_speech")
    if peak < -45:
        issues.append("too_quiet")
    if snr < 15:
        issues.append("noisy")
    if clipped > 0.005:
        issues.append("clipping")
    quality = {"ok": not issues, "issues": issues, "snr_db": round(snr, 1), "clipped_share": round(clipped, 4),
               "sample_rate": rate}
    return features, quality


# ── Transcript measures ─────────────────────────────────────────────────────
_WORD = re.compile(r"[^\W\d_]+(?:['’][^\W\d_]+)?", re.UNICODE)
_STOP = set("a an the and or but so to of in on at for with from by is was were be been are it its this that he "
            "she they them her his their our we you i me my your as up down out over then there here very just "
            "had has have did do does not no".split())


def mattr(words: list[str], window: int = 25) -> float | None:
    """Moving-average type-token ratio: vocabulary variety that does not
    shrink just because someone spoke longer."""
    if len(words) < window:
        return round(len(set(words)) / len(words), 3) if words else None
    vals = [len(set(words[i:i + window])) / window for i in range(len(words) - window + 1)]
    return round(sum(vals) / len(vals), 3)


def text_measures(transcript: str, speaking_s: float, total_s: float, language: str,
                  story: str | None = None) -> dict:
    words = [w.lower() for w in _WORD.findall(transcript)]
    sentences = [s for s in re.split(r"[.!?।]+", transcript) if s.strip()]
    rep = sum(1 for a, b in zip(words, words[1:]) if a == b)
    out = {
        "word_count": len(words),
        "speech_rate_wpm": round(len(words) / (total_s / 60), 1) if total_s > 0 else None,
        "articulation_rate_wpm": round(len(words) / (speaking_s / 60), 1) if speaking_s > 0 else None,
        "vocabulary_variety_mattr": mattr(words),
        "immediate_repetitions": rep,
        "mean_sentence_words": round(len(words) / len(sentences), 1) if sentences else None,
        "language": language,
    }
    if story and language == "en":
        key = {w for w in (x.lower() for x in _WORD.findall(story)) if w not in _STOP and len(w) > 2}
        said = set(words)
        out["story_details_recalled"] = len(key & said)
        out["story_details_total"] = len(key)
    return out


@lru_cache(maxsize=1)
def _whisper():
    from faster_whisper import WhisperModel  # optional dependency (requirements-speech.txt)

    return WhisperModel(settings.whisper_model, device="cpu", compute_type="int8")


def transcribe(data: bytes, language: str) -> str | None:
    """Speech to text, or None when transcription is off or unavailable."""
    if settings.transcribe_backend != "faster_whisper":
        return None
    try:
        model = _whisper()
    except Exception as e:  # not installed / model missing
        log.warning("transcription unavailable: %s", type(e).__name__)
        return None
    segments, _ = model.transcribe(io.BytesIO(data), language=language or None, vad_filter=True)
    return " ".join(s.text.strip() for s in segments).strip()
