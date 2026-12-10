"""Simple, explainable sound measurements with the Python standard library
only: length, average loudness and how much of the recording was quiet.
No emotion, no mood and no clinical inference: these are prompts to notice,
not findings (blueprint §7)."""

import io
import math
import wave
from array import array

FRAME_S = 0.05  # 50 ms frames
QUIET_FLOOR_DBFS = -50.0


def _dbfs(rms: float, full_scale: float) -> float:
    return 20 * math.log10(rms / full_scale) if rms > 0 else -120.0


def analyse_wav(data: bytes) -> dict | None:
    """Measurements for PCM WAV bytes, or None if the file can't be read."""
    try:
        with wave.open(io.BytesIO(data), "rb") as w:
            channels, width, rate, n = w.getnchannels(), w.getsampwidth(), w.getframerate(), w.getnframes()
            raw = w.readframes(n)
    except (wave.Error, EOFError):
        return None
    if rate <= 0 or n <= 0 or width not in (1, 2, 4):
        return None
    if width == 1:
        samples = [b - 128 for b in raw]
        full = 128.0
    else:
        samples = array("h" if width == 2 else "i")
        samples.frombytes(raw[: len(raw) - len(raw) % width])
        full = 32768.0 if width == 2 else 2147483648.0
    if channels > 1:
        samples = samples[::channels]  # first channel is enough here
    if not len(samples):
        return None

    step = max(1, int(rate * FRAME_S))
    frames = []
    for i in range(0, len(samples) - step + 1, step):
        chunk = samples[i : i + step]
        frames.append(math.sqrt(sum(s * s for s in chunk) / step))
    if not frames:
        return None
    total_rms = math.sqrt(sum(f * f for f in frames) / len(frames))
    loudest = max(frames)
    # A frame is "quiet" when it is far below the loudest part, or near silence.
    threshold = max(loudest * 0.1, full * 10 ** (QUIET_FLOOR_DBFS / 20))
    quiet = [f < threshold for f in frames]
    longest = run = 0
    for q in quiet:
        run = run + 1 if q else 0
        longest = max(longest, run)
    return {
        "duration_s": round(len(samples) / rate, 1),
        "loudness_dbfs": round(_dbfs(total_rms, full), 1),
        "pause_ratio": round(sum(quiet) / len(quiet), 2),
        "longest_pause_s": round(longest * FRAME_S, 1),
    }
