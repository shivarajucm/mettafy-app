"""Deterministic scoring of task events against the stored trial list.
Plain arithmetic with tests; no model is involved.

These are performance measures (speed, accuracy, consistency). They are not
compared with population norms and are never turned into a statement about
a condition. Reaction times depend on the device, so they are only compared
with the person's earlier results on the same device class
(`device_class`)."""

import math
import statistics
from statistics import NormalDist

SCORING_VERSION = "t1.0"
MAX_EVENTS = 400
MIN_RT_MS = 120  # faster than this is an anticipation, not a response


class TaskError(ValueError):
    """Events that do not fit the task (wrong count, unknown trial)."""


def device_class(device: dict) -> str:
    """Comparable devices: platform + input. A phone tap and a desktop
    mouse click are not compared."""
    platform = str(device.get("platform", "unknown"))[:20]
    pointer = str(device.get("input", "touch" if platform in ("android", "ios") else "mouse"))[:10]
    return f"{platform}/{pointer}"


def _rt_stats(rts: list[int]) -> dict:
    if not rts:
        return {"mean_rt_ms": None, "median_rt_ms": None, "rt_sd_ms": None, "rt_cv": None}
    mean = statistics.fmean(rts)
    sd = statistics.pstdev(rts) if len(rts) > 1 else 0.0
    return {"mean_rt_ms": round(mean), "median_rt_ms": round(statistics.median(rts)), "rt_sd_ms": round(sd),
            "rt_cv": round(sd / mean, 3) if mean else None}


def _by_index(events: list[dict], n: int) -> dict[int, dict]:
    if len(events) > MAX_EVENTS:
        raise TaskError("Too many events for this task")
    out: dict[int, dict] = {}
    for e in events:
        i = e.get("i")
        if not isinstance(i, int) or not 0 <= i < n:
            raise TaskError("An event refers to a trial that is not part of this task")
        out[i] = e
    return out


def _rt(e: dict | None) -> int | None:
    v = (e or {}).get("rt_ms")
    return int(v) if isinstance(v, (int, float)) and 0 <= v < 60_000 else None


def _interrupted(events: list[dict]) -> int:
    return sum(1 for e in events if e.get("interrupted"))


def dprime(hits: int, misses: int, fas: int, crs: int) -> float | None:
    """Sensitivity with the log-linear correction (Hautus 1995), so 0 % and
    100 % rates stay finite."""
    if hits + misses == 0 or fas + crs == 0:
        return None
    h = (hits + 0.5) / (hits + misses + 1)
    f = (fas + 0.5) / (fas + crs + 1)
    z = NormalDist().inv_cdf
    return round(z(h) - z(f), 3)


def _quality(issues: list[str]) -> dict:
    return {"ok": not issues, "issues": issues}


def go_no_go(stim: dict, events: list[dict]) -> tuple[dict, dict]:
    """Visual and auditory attention: respond to targets, withhold otherwise."""
    trials = stim["trials"]
    ev = _by_index(events, len(trials))
    hits = misses = fas = crs = anticip = 0
    rts: list[int] = []
    for t in trials:
        e = ev.get(t["i"])
        rt = _rt(e)
        responded = bool(e and e.get("responded")) and rt is not None
        if responded and rt < MIN_RT_MS:
            anticip += 1
            responded = False
        if t["target"]:
            if responded:
                hits += 1
                rts.append(rt)
            else:
                misses += 1
        else:
            if responded:
                fas += 1
            else:
                crs += 1
    n_t, n_n = hits + misses, fas + crs
    metrics = {
        "trials": len(trials), "hits": hits, "misses": misses, "false_alarms": fas, "correct_rejections": crs,
        "anticipations": anticip,
        "hit_rate": round(hits / n_t, 3) if n_t else None,
        "false_alarm_rate": round(fas / n_n, 3) if n_n else None,
        "accuracy": round((hits + crs) / len(trials), 3) if trials else None,
        "sensitivity_dprime": dprime(hits, misses, fas, crs),
        **_rt_stats(rts),
    }
    issues = []
    if len(ev) < len(trials) * 0.9:
        issues.append("incomplete")
    if hits + fas == 0:
        issues.append("no_responses")
    if n_n and fas / n_n > 0.7:
        issues.append("responding_to_everything")
    if _interrupted(events) > 2:
        issues.append("interrupted")
    return metrics, _quality(issues)


def visual_memory(stim: dict, events: list[dict]) -> tuple[dict, dict]:
    """Events: one per phase, {"i": 0|1, "phase": "immediate"|"delayed",
    "selected": [item ids], "rt_ms": time to finish}."""
    study = set(stim["study"])
    out: dict = {"set_size": len(study)}
    issues = []
    phases = {e.get("phase"): e for e in events if isinstance(e, dict)}
    for phase in ("immediate", "delayed"):
        grid = stim[phase]
        e = phases.get(phase)
        if e is None:
            out[phase] = None
            issues.append(f"{phase}_missing")
            continue
        sel = [s for s in e.get("selected", []) if isinstance(s, str)]
        if not set(sel) <= set(grid):
            raise TaskError("A selected item was not on the screen")
        sel_set = set(sel)
        hits = len(sel_set & study)
        fas = len(sel_set - study)
        lures = len(grid) - len(study)
        correct = hits + (lures - fas)
        out[phase] = {
            "hits": hits, "false_alarms": fas, "misses": len(study) - hits,
            "recognition_accuracy": round(correct / len(grid), 3),
            # Corrected recognition: hit rate minus false-alarm rate.
            "corrected_recognition": round(hits / len(study) - (fas / lures if lures else 0), 3),
            "completion_ms": _rt(e),
        }
    if out.get("immediate") and out.get("delayed"):
        out["retention"] = round(out["delayed"]["hits"] / out["immediate"]["hits"], 3) \
            if out["immediate"]["hits"] else None
    if _interrupted(events):
        issues.append("interrupted")
    return out, _quality(issues)


def pattern_recognition(stim: dict, events: list[dict]) -> tuple[dict, dict]:
    items = stim["items"]
    ev = _by_index(events, len(items))
    correct = timeouts = 0
    times: list[int] = []
    for it in items:
        e = ev.get(it["i"])
        choice = (e or {}).get("choice")
        if choice is None:
            timeouts += 1
            continue
        if choice == it["answer"]:
            correct += 1
        if (rt := _rt(e)) is not None:
            times.append(rt)
    metrics = {"items": len(items), "correct": correct, "timeouts": timeouts,
               "accuracy": round(correct / len(items), 3) if items else None,
               "total_time_ms": sum(times), **_rt_stats(times)}
    issues = []
    if timeouts > len(items) / 2:
        issues.append("many_timeouts")
    if len(ev) < len(items):
        issues.append("incomplete")
    if _interrupted(events) > 1:
        issues.append("interrupted")
    return metrics, _quality(issues)


def task_switching(stim: dict, events: list[dict]) -> tuple[dict, dict]:
    trials = stim["trials"]
    ev = _by_index(events, len(trials))
    acc = {"repeat": [0, 0], "switch": [0, 0]}
    rts: dict[str, list[int]] = {"repeat": [], "switch": []}
    persev = incongruent_switch = timeouts = 0
    for t in trials:
        if t["i"] == 0:
            continue  # the first trial is neither a switch nor a repeat
        kind = "switch" if t["switch"] else "repeat"
        e = ev.get(t["i"])
        choice = (e or {}).get("choice")
        if choice not in ("left", "right"):
            timeouts += 1
            acc[kind][1] += 1
            continue
        acc[kind][1] += 1
        right = choice == t["answer"]
        if right:
            acc[kind][0] += 1
            if (rt := _rt(e)) is not None and rt >= MIN_RT_MS:
                rts[kind].append(rt)
        if t["switch"] and not t["congruent"]:
            incongruent_switch += 1
            if not right:
                persev += 1  # answered by the previous rule
    a = {k: round(v[0] / v[1], 3) if v[1] else None for k, v in acc.items()}
    rs = {k: _rt_stats(v) for k, v in rts.items()}
    switch_cost = None
    if rs["switch"]["mean_rt_ms"] is not None and rs["repeat"]["mean_rt_ms"] is not None:
        switch_cost = rs["switch"]["mean_rt_ms"] - rs["repeat"]["mean_rt_ms"]
    all_rt = rts["repeat"] + rts["switch"]
    total = acc["repeat"][1] + acc["switch"][1]
    metrics = {
        "trials": len(trials), "accuracy_repeat": a["repeat"], "accuracy_switch": a["switch"],
        "accuracy": round((acc["repeat"][0] + acc["switch"][0]) / total, 3) if total else None,
        "mean_rt_repeat_ms": rs["repeat"]["mean_rt_ms"], "mean_rt_switch_ms": rs["switch"]["mean_rt_ms"],
        "switch_cost_ms": switch_cost,
        "perseveration_errors": persev, "incongruent_switch_trials": incongruent_switch,
        "timeouts": timeouts, "rt_cv": _rt_stats(all_rt)["rt_cv"],
    }
    issues = []
    if timeouts > len(trials) * 0.25:
        issues.append("many_timeouts")
    if metrics["accuracy"] is not None and metrics["accuracy"] < 0.55:
        issues.append("near_chance")  # likely the rule was not understood: offer a retry
    if _interrupted(events) > 2:
        issues.append("interrupted")
    return metrics, _quality(issues)


def emotion_recognition(stim: dict, events: list[dict]) -> tuple[dict, dict]:
    trials = stim["trials"]
    ev = _by_index(events, len(trials))
    per: dict[str, list[int]] = {}
    rts: list[int] = []
    correct = 0
    for t in trials:
        e = ev.get(t["i"])
        ok = (e or {}).get("choice") == t["answer"]
        per.setdefault(t["answer"], [0, 0])
        per[t["answer"]][1] += 1
        if ok:
            correct += 1
            per[t["answer"]][0] += 1
        if (rt := _rt(e)) is not None:
            rts.append(rt)
    metrics = {"trials": len(trials), "correct": correct,
               "accuracy": round(correct / len(trials), 3) if trials else None,
               "by_label": {k: round(v[0] / v[1], 3) for k, v in sorted(per.items())}, **_rt_stats(rts)}
    issues = ["incomplete"] if len(ev) < len(trials) * 0.9 else []
    return metrics, _quality(issues)


def self_report(params: dict, events: list[dict]) -> tuple[dict, dict]:
    """Events: [{"i": n, "key": "mood", "value": 0–10}] — or a skipped item."""
    items = {it["key"]: it for it in params.get("items", [])}
    values: dict[str, int | None] = {k: None for k in items}
    for e in events:
        k = e.get("key")
        if k not in items:
            raise TaskError("Unknown question")
        v = e.get("value")
        if v is None:
            continue
        if not isinstance(v, int) or not items[k]["min"] <= v <= items[k]["max"]:
            raise TaskError("That answer is out of range")
        values[k] = v
    return {"values": values, "version": params.get("version", "1")}, _quality([])


SCORERS = {
    "visual_attention": go_no_go, "auditory_attention": go_no_go, "visual_memory": visual_memory,
    "pattern_recognition": pattern_recognition, "task_switching": task_switching,
    "emotion_recognition": emotion_recognition,
}


def score_task(kind: str, stim: dict, params: dict, events: list[dict]) -> tuple[dict, dict]:
    if not isinstance(events, list) or not all(isinstance(e, dict) for e in events):
        raise TaskError("Events must be a list of objects")
    if kind == "self_report":
        return self_report(params, events)
    fn = SCORERS.get(kind)
    if fn is None:
        raise TaskError("This task is not scored from events")
    return fn(stim, events)


def headline(kind: str, metrics: dict) -> dict | None:
    """One plain number per task for the report and trends, or None."""
    m = metrics or {}
    if kind in ("visual_attention", "auditory_attention"):
        return {"label": "Accuracy", "value": m.get("accuracy"), "unit": "share",
                "secondary": {"label": "Typical response time", "value": m.get("median_rt_ms"), "unit": "ms"}}
    if kind == "visual_memory":
        im, de = m.get("immediate") or {}, m.get("delayed") or {}
        return {"label": "Shapes remembered", "value": im.get("hits"), "of": m.get("set_size"), "unit": "count",
                "secondary": {"label": "A little later", "value": de.get("hits"), "of": m.get("set_size"),
                              "unit": "count"}}
    if kind == "pattern_recognition":
        return {"label": "Patterns completed", "value": m.get("correct"), "of": m.get("items"), "unit": "count"}
    if kind == "task_switching":
        return {"label": "Accuracy", "value": m.get("accuracy"), "unit": "share",
                "secondary": {"label": "Extra time when the rule changes", "value": m.get("switch_cost_ms"),
                              "unit": "ms"}}
    if kind == "emotion_recognition":
        return {"label": "Expressions matched", "value": m.get("correct"), "of": m.get("trials"), "unit": "count"}
    if kind == "video_interview":
        sp, vi = m.get("speech") or {}, m.get("video") or {}
        return {"label": "Speaking time", "value": sp.get("speaking_s"), "unit": "s",
                "secondary": {"label": "Face in view", "value": vi.get("face_visible_share"), "unit": "share"}
                if vi.get("face_visible_share") is not None else None}
    if kind in ("speech_fluency", "speech_semantic"):
        rate = m.get("speech_rate_wpm")
        return {"label": "Speaking time", "value": m.get("speaking_s"), "unit": "s",
                "secondary": {"label": "Words a minute", "value": rate, "unit": "wpm"} if rate else None}
    return None


def finite(x) -> bool:
    return isinstance(x, (int, float)) and math.isfinite(x)
