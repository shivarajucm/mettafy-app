"""Server-generated trial lists. The server decides exactly what each task
shows (so it can score it and reproduce it later); the app only draws it.

Every list comes from `random.Random(seed)` with a generator version, both
stored on the run task. Shapes and colours are drawn by the app from fixed
ids (original Mettafy drawings, no third-party images). Colours are chosen
to stay distinct for common colour-vision differences, and every colour
task also differs by shape so colour is never the only cue."""

import random

GENERATOR_VERSION = "1"
SHAPES = ("circle", "square", "triangle", "star", "diamond", "hexagon", "cross", "heart")
COLORS = ("blue", "orange", "teal", "purple", "yellow", "grey")


def seed_for(run_id: str, task_key: str, attempt: int) -> int:
    # Stable across processes (no hash randomisation).
    s = f"{run_id}:{task_key}:{attempt}"
    h = 2166136261
    for ch in s.encode():
        h = ((h ^ ch) * 16777619) & 0xFFFFFFFF
    return h


def _gaps(rng: random.Random, n: int, lo: int, hi: int) -> list[int]:
    return [rng.randint(lo, hi) for _ in range(n)]


def _go_sequence(rng: random.Random, n: int, share: float) -> list[bool]:
    """`n` trials with round(n·share) targets, never three targets in a row
    and never a target first (gives a moment to settle)."""
    k = round(n * share)
    for _ in range(200):
        seq = [True] * k + [False] * (n - k)
        rng.shuffle(seq)
        if seq[0]:
            continue
        if any(seq[i] and seq[i + 1] and seq[i + 2] for i in range(n - 2)):
            continue
        return seq
    return seq


def visual_attention(seed: int, p: dict) -> dict:
    rng = random.Random(seed)
    n, share = int(p.get("trials", 40)), float(p.get("target_share", 0.3))
    gap = p.get("gap_ms", (700, 1300))
    target = {"shape": "star", "color": "orange"}
    others = [(s, c) for s in SHAPES for c in COLORS if (s, c) != ("star", "orange")]
    seq = _go_sequence(rng, n, share)
    gaps = _gaps(rng, n, int(gap[0]), int(gap[1]))
    trials = []
    for i, is_target in enumerate(seq):
        if is_target:
            shape, color = target["shape"], target["color"]
        else:
            shape, color = rng.choice(others)
        trials.append({"i": i, "shape": shape, "color": color, "target": is_target, "gap_ms": gaps[i]})
    return {"target": target, "show_ms": int(p.get("stimulus_ms", 700)), "trials": trials,
            "practice": [{"shape": "star", "color": "orange", "target": True},
                         {"shape": "circle", "color": "blue", "target": False}]}


def visual_memory(seed: int, p: dict) -> dict:
    rng = random.Random(seed)
    size, choices = int(p.get("set_size", 6)), int(p.get("choices", 12))
    pool = [{"shape": s, "color": c} for s in SHAPES for c in COLORS]
    rng.shuffle(pool)
    study = pool[:size]
    lures_now = pool[size:size + choices - size]
    lures_later = pool[size + choices - size:size + 2 * (choices - size)]
    for n, x in enumerate(pool):
        x["id"] = f"m{n}"

    def grid(lures):
        g = [x["id"] for x in study + lures]
        rng.shuffle(g)
        return g

    return {"items": {x["id"]: {"shape": x["shape"], "color": x["color"]} for x in study + lures_now + lures_later},
            "study": [x["id"] for x in study], "show_ms": int(p.get("show_ms", 1200)),
            "immediate": grid(lures_now), "delayed": grid(lures_later), "delay_s": int(p.get("delay_s", 30))}


_RULES = ("shape_row_color_col", "count_steps", "rotation_steps")


def pattern_recognition(seed: int, p: dict) -> dict:
    """3×3 matrices with one missing cell (bottom right) and four options:
    the answer plus three that each break the rule in one attribute."""
    rng = random.Random(seed)
    n = int(p.get("items", 8))
    out = []
    for i in range(n):
        rule = _RULES[i % len(_RULES)] if i < len(_RULES) else rng.choice(_RULES)
        shapes = rng.sample(SHAPES, 3)
        colors = rng.sample(COLORS, 3)
        base_count = rng.randint(1, 2)
        base_rot = rng.choice((0, 45, 90))
        cells = []
        for r in range(3):
            for c in range(3):
                if rule == "shape_row_color_col":
                    cell = {"shape": shapes[r], "color": colors[c], "count": 1, "rotation": 0}
                elif rule == "count_steps":
                    cell = {"shape": shapes[r], "color": colors[0], "count": base_count + c, "rotation": 0}
                else:
                    cell = {"shape": "triangle", "color": colors[r], "count": 1,
                            "rotation": (base_rot + 90 * c) % 360}
                cells.append(cell)
        answer = cells[8]
        distractors = []
        for attr in ("shape", "color", "count", "rotation"):
            d = dict(answer)
            if attr == "shape":
                d["shape"] = rng.choice([s for s in SHAPES if s != answer["shape"]])
            elif attr == "color":
                d["color"] = rng.choice([c for c in COLORS if c != answer["color"]])
            elif attr == "count":
                d["count"] = answer["count"] + rng.choice((-1, 1)) if answer["count"] > 1 else answer["count"] + 1
            else:
                d["rotation"] = (answer["rotation"] + 90) % 360
            if d != answer and d not in distractors:
                distractors.append(d)
        rng.shuffle(distractors)
        options = [answer] + distractors[:3]
        order = list(range(4))
        rng.shuffle(order)
        out.append({"i": i, "rule": rule, "cells": cells[:8], "options": [options[k] for k in order],
                    "answer": order.index(0)})
    return {"items": out, "time_limit_s": int(p.get("time_limit_s", 45))}


def task_switching(seed: int, p: dict) -> dict:
    """Cue COLOUR: blue → left, orange → right. Cue SHAPE: circle → left,
    square → right. Half the stimuli are incongruent (the two rules give
    different answers), where perseveration can be seen."""
    rng = random.Random(seed)
    n, share = int(p.get("trials", 48)), float(p.get("switch_share", 0.4))
    trials, rule = [], rng.choice(("color", "shape"))
    for i in range(n):
        switch = i > 0 and rng.random() < share
        if switch:
            rule = "shape" if rule == "color" else "color"
        shape, color = rng.choice(("circle", "square")), rng.choice(("blue", "orange"))
        by_color = "left" if color == "blue" else "right"
        by_shape = "left" if shape == "circle" else "right"
        trials.append({"i": i, "rule": rule, "shape": shape, "color": color, "switch": switch,
                       "answer": by_color if rule == "color" else by_shape, "congruent": by_color == by_shape,
                       "gap_ms": rng.randint(400, 700)})
    return {"mapping": {"color": {"left": "blue", "right": "orange"}, "shape": {"left": "circle", "right": "square"}},
            "trials": trials, "timeout_ms": 3000}


def auditory_attention(seed: int, p: dict, tones: dict[str, list[str]]) -> dict:
    """`tones`: role → media version ids ({"target": [...], "standard": [...]})."""
    rng = random.Random(seed)
    n, share = int(p.get("trials", 40)), float(p.get("target_share", 0.3))
    gap = p.get("gap_ms", (900, 1500))
    seq = _go_sequence(rng, n, share)
    gaps = _gaps(rng, n, int(gap[0]), int(gap[1]))
    trials = [{"i": i, "target": t, "media": rng.choice(tones["target"] if t else tones["standard"]),
               "gap_ms": gaps[i]} for i, t in enumerate(seq)]
    return {"trials": trials, "response_window_ms": 1200,
            "practice": [{"target": True, "media": tones["target"][0]},
                         {"target": False, "media": tones["standard"][0]}]}


def emotion_recognition(seed: int, p: dict, faces: list[dict]) -> dict:
    """`faces`: [{"version_id": .., "label": ..}] from the published collection."""
    rng = random.Random(seed)
    labels = sorted({f["label"] for f in faces})
    n = min(int(p.get("trials", 24)), len(faces))
    picked = rng.sample(faces, n)
    return {"labels": labels, "show_ms": int(p.get("show_ms", 2500)),
            "trials": [{"i": i, "media": f["version_id"], "answer": f["label"]} for i, f in enumerate(picked)]}


def speech(seed: int, p: dict) -> dict:
    rng = random.Random(seed)
    prompts = p.get("prompts")
    out = {"seconds": int(p.get("seconds", 60)), "min_seconds": int(p.get("min_seconds", 20))}
    if prompts:
        out["prompt"] = rng.choice(prompts)
    if p.get("story"):
        out["story"], out["story_id"] = p["story"], p.get("story_id")
    return out


def interview(seed: int, p: dict) -> dict:
    return {"prompts": list(p.get("prompts", [])), "seconds_per_prompt": int(p.get("seconds_per_prompt", 45))}


def public(kind: str, stim: dict) -> dict:
    """What the app receives: the answers stay on the server."""
    s = {k: v for k, v in stim.items() if k not in ("seed",)}
    if kind == "visual_attention":
        s["trials"] = [{k: v for k, v in t.items() if k != "target"} for t in s.get("trials", [])]
    elif kind == "auditory_attention":
        s["trials"] = [{k: v for k, v in t.items() if k != "target"} for t in s.get("trials", [])]
    elif kind == "pattern_recognition":
        s["items"] = [{k: v for k, v in t.items() if k not in ("answer", "rule")} for t in s.get("items", [])]
    elif kind == "task_switching":
        s["trials"] = [{k: v for k, v in t.items() if k not in ("answer", "congruent", "switch")}
                       for t in s.get("trials", [])]
    elif kind == "emotion_recognition":
        s["trials"] = [{k: v for k, v in t.items() if k != "answer"} for t in s.get("trials", [])]
    return s
