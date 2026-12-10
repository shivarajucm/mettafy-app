"""Video interview measurements with OpenCV (Apache 2.0).

What is measured: recording quality (length, resolution, lighting,
sharpness), how much of the time one face was clearly visible, its size in
the frame, and how steady its position was. The audio track is extracted
with ffmpeg (if installed) and measured like the speech tasks.

What is deliberately NOT measured: facial expressions or emotions. Facial
movement does not reveal inner feelings, and expression classifiers are not
valid for clinical use. Landmark-level head pose is not extracted in this
version (it would need a separately licensed landmark model).

Faces are detected with OpenCV's bundled Haar cascade (Intel licence, shipped
inside opencv-python), on a few frames per second, in memory."""

import logging
import os
import shutil
import subprocess
import tempfile

import numpy as np

log = logging.getLogger("mettafy.assessment.video")

FEATURES_VERSION = "v1.0"
SAMPLES_PER_S = 2
MAX_SECONDS = 600


class VideoError(ValueError):
    pass


def available() -> bool:
    try:
        import cv2  # noqa: F401
    except ImportError:
        return False
    return True


def _cascade():
    import cv2

    path = os.path.join(cv2.data.haarcascades, "haarcascade_frontalface_default.xml")
    c = cv2.CascadeClassifier(path)
    if c.empty():
        raise VideoError("face detector could not be loaded")
    return c


def analyse_file(path: str) -> tuple[dict, dict]:
    import cv2

    cap = cv2.VideoCapture(path)
    if not cap.isOpened():
        raise VideoError("video could not be opened")
    try:
        fps = cap.get(cv2.CAP_PROP_FPS) or 0.0
        if not (1 <= fps <= 120):
            fps = 30.0
        w = int(cap.get(cv2.CAP_PROP_FRAME_WIDTH))
        h = int(cap.get(cv2.CAP_PROP_FRAME_HEIGHT))
        step = max(1, int(round(fps / SAMPLES_PER_S)))
        cascade = _cascade()
        n = sampled = visible = multiple = 0
        sizes, centres, bright, sharp = [], [], [], []
        while True:
            ok = cap.grab()
            if not ok:
                break
            if n % step == 0:
                ok, frame = cap.retrieve()
                if not ok:
                    break
                sampled += 1
                gray = cv2.cvtColor(frame, cv2.COLOR_BGR2GRAY)
                scale = 320 / gray.shape[1] if gray.shape[1] > 320 else 1.0
                small = cv2.resize(gray, None, fx=scale, fy=scale) if scale != 1.0 else gray
                bright.append(float(small.mean()))
                sharp.append(float(cv2.Laplacian(small, cv2.CV_64F).var()))
                faces = cascade.detectMultiScale(small, scaleFactor=1.15, minNeighbors=5,
                                                 minSize=(max(24, small.shape[1] // 10),) * 2)
                if len(faces) >= 1:
                    visible += 1
                    if len(faces) > 1:
                        multiple += 1
                    x, y, fw, fh = max(faces, key=lambda f: f[2] * f[3])
                    sizes.append(fw / small.shape[1])
                    centres.append(((x + fw / 2) / small.shape[1], (y + fh / 2) / small.shape[0]))
            n += 1
            if n / fps > MAX_SECONDS:
                break
    finally:
        cap.release()
    if sampled == 0:
        raise VideoError("no frames could be read")
    moves = [float(np.hypot(b[0] - a[0], b[1] - a[1])) for a, b in zip(centres, centres[1:])]
    features = {
        "version": FEATURES_VERSION,
        "duration_s": round(n / fps, 1),
        "resolution": f"{w}x{h}",
        "frames_sampled": sampled,
        "face_visible_share": round(visible / sampled, 3),
        "multiple_faces_share": round(multiple / sampled, 3),
        "face_size_share": round(float(np.median(sizes)), 3) if sizes else None,
        # Mean move of the face centre between samples, as a share of the
        # frame: higher = more head or camera movement.
        "face_position_change": round(float(np.mean(moves)), 4) if moves else None,
        "brightness_mean": round(float(np.mean(bright)), 1),
        "sharpness_median": round(float(np.median(sharp)), 1),
    }
    issues = []
    if features["face_visible_share"] < 0.6:
        issues.append("face_often_not_visible")
    if features["multiple_faces_share"] > 0.2:
        issues.append("other_people_in_view")
    if features["brightness_mean"] < 50:
        issues.append("too_dark")
    if features["sharpness_median"] < 20:
        issues.append("blurry")
    if features["duration_s"] < 10:
        issues.append("too_short")
    return features, {"ok": not issues, "issues": issues}


def analyse(data: bytes, suffix: str) -> tuple[dict, dict, bytes | None]:
    """(features, quality, audio WAV or None). The video is written to a
    private temporary file only for decoding, then removed."""
    if not available():
        raise VideoError("video analysis is not installed (opencv-python-headless)")
    fd, path = tempfile.mkstemp(suffix="." + (suffix or "webm"))
    try:
        with os.fdopen(fd, "wb") as f:
            f.write(data)
        features, quality = analyse_file(path)
        audio = extract_audio(path)
        return features, quality, audio
    finally:
        try:
            os.unlink(path)
        except FileNotFoundError:
            pass


def extract_audio(path: str) -> bytes | None:
    ff = shutil.which("ffmpeg")
    if not ff:
        return None
    try:
        r = subprocess.run([ff, "-nostdin", "-loglevel", "error", "-i", path, "-vn", "-ac", "1", "-ar", "16000",
                            "-f", "wav", "pipe:1"], capture_output=True, timeout=120, check=False)
    except (subprocess.TimeoutExpired, OSError) as e:
        log.warning("audio extraction failed: %s", type(e).__name__)
        return None
    return r.stdout if r.returncode == 0 and r.stdout else None
