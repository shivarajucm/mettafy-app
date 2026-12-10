import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/design_system/design_system.dart';
import '../../core/i18n/i18n.dart';

/// Voice waveform (.wave) — bars follow the input level. With [level] null it
/// runs the 1.1 s demo loop; [idle] flattens it.
class MfWaveform extends StatefulWidget {
  const MfWaveform({
    super.key,
    this.bars = 24,
    this.height = 40,
    this.color,
    this.idle = false,
    this.level,
  });

  final int bars;
  final double height;
  final Color? color;
  final bool idle;

  /// Live input level 0–1; overrides the demo loop.
  final double? level;

  @override
  State<MfWaveform> createState() => _MfWaveformState();
}

class _MfWaveformState extends State<MfWaveform>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(MfWaveform old) {
    super.didUpdateWidget(old);
    _sync();
  }

  void _sync() {
    if (widget.idle || context.reduceMotion) {
      _c.stop();
    } else if (!_c.isAnimating) {
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.color ?? context.mf.pri;
    const delays = [0.0, .41, .73, .41, .18, .73, 0.0, .41];
    return ExcludeSemantics(
      child: SizedBox(
        height: widget.height,
        child: AnimatedBuilder(
          animation: _c,
          builder: (context, _) => Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < widget.bars; i++) ...[
                if (i > 0) const SizedBox(width: 4),
                Builder(
                  builder: (_) {
                    double h;
                    if (widget.idle) {
                      h = .1;
                    } else {
                      final p = (_c.value + delays[i % delays.length]) % 1;
                      final k = MfMotion.standard.transform(
                        p < .5 ? p * 2 : 2 - p * 2,
                      );
                      final env =
                          widget.level ??
                          (.55 + .45 * math.sin(i / widget.bars * math.pi));
                      h = .18 + .82 * k * env;
                    }
                    return Container(
                      width: 4,
                      height: widget.height * h,
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: widget.idle ? .5 : 1),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    );
                  },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

enum BreathPhase { inhale, hold, exhale, rest }

/// Guided breathing circle (.breath). Scales 0.6 → 1 → 0.6 over a cycle.
/// Under reduced motion the circle stays still and the phase text and count
/// carry the timing, so the exercise still works.
class MfBreathCircle extends StatefulWidget {
  const MfBreathCircle({
    super.key,
    this.size = 248,
    this.inhale = 4,
    this.hold = 0,
    this.exhale = 6,
    this.running = true,
    this.onPhase,
  });

  final double size;
  final int inhale, hold, exhale;
  final bool running;
  final void Function(BreathPhase phase, int secondsLeft)? onPhase;

  @override
  State<MfBreathCircle> createState() => _MfBreathCircleState();
}

class _MfBreathCircleState extends State<MfBreathCircle>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: Duration(seconds: widget.inhale + widget.hold + widget.exhale),
  );

  @override
  void initState() {
    super.initState();
    _c.addListener(_report);
    if (widget.running) _c.repeat();
  }

  @override
  void didUpdateWidget(MfBreathCircle old) {
    super.didUpdateWidget(old);
    // A new pace takes effect in place: keep the position within the cycle
    // so the circle doesn't jump back to the start.
    final total = widget.inhale + widget.hold + widget.exhale;
    if (total != old.inhale + old.hold + old.exhale ||
        widget.inhale != old.inhale ||
        widget.exhale != old.exhale) {
      final at = _c.value;
      _c.duration = Duration(seconds: total);
      _c.value = at; // setting the value stops the controller…
      if (widget.running) _c.repeat(); // …so restart from that point
    }
    if (widget.running && !_c.isAnimating) _c.repeat();
    if (!widget.running) _c.stop();
  }

  (BreathPhase, int, double) _phase() {
    final total = widget.inhale + widget.hold + widget.exhale;
    final t = _c.value * total;
    if (t < widget.inhale) {
      return (
        BreathPhase.inhale,
        (widget.inhale - t).ceil(),
        t / widget.inhale,
      );
    }
    if (t < widget.inhale + widget.hold) {
      return (BreathPhase.hold, (widget.inhale + widget.hold - t).ceil(), 1);
    }
    final e = t - widget.inhale - widget.hold;
    return (
      BreathPhase.exhale,
      (widget.exhale - e).ceil(),
      1 - e / widget.exhale,
    );
  }

  BreathPhase? _last;
  int? _lastSec;
  void _report() {
    final (p, s, _) = _phase();
    if (p != _last || s != _lastSec) {
      _last = p;
      _lastSec = s;
      widget.onPhase?.call(p, s);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduce = context.reduceMotion;
    return ExcludeSemantics(
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          final (_, _, k) = _phase();
          final scale = reduce ? .8 : .6 + .4 * MfMotion.standard.transform(k);
          return SizedBox.square(
            dimension: widget.size,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Transform.scale(
                  scale: scale,
                  child: Container(
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          Color(0x99FFFFFF),
                          Color(0x5C56C8E5),
                          Color(0x0056C8E5),
                        ],
                        stops: [0, .55, .72],
                      ),
                    ),
                  ),
                ),
                Container(
                  width: widget.size * .6,
                  height: widget.size * .6,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withValues(alpha: .65),
                      width: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Media scrubber for players: elapsed / total with a thin track.
class MfScrubber extends StatelessWidget {
  const MfScrubber({
    super.key,
    required this.position,
    required this.duration,
    this.onSeek,
    this.light = true,
  });

  final Duration position;
  final Duration duration;
  final ValueChanged<Duration>? onSeek;
  final bool light;

  String _fmt(Duration d) =>
      '${d.inMinutes}:${(d.inSeconds % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final fg = light ? Colors.white : context.mf.pri;
    final track = light ? Colors.white.withValues(alpha: .24) : context.mf.sf2;
    final v = duration.inMilliseconds == 0
        ? 0.0
        : position.inMilliseconds / duration.inMilliseconds;
    final cap = context.type.caption.copyWith(
      color: light ? Colors.white.withValues(alpha: .8) : context.mf.tx2,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    return Column(
      children: [
        SliderTheme(
          data: SliderThemeData(
            trackHeight: 4,
            activeTrackColor: fg,
            inactiveTrackColor: track,
            thumbColor: fg,
            overlayColor: fg.withValues(alpha: .12),
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
            trackShape: const RoundedRectSliderTrackShape(),
          ),
          child: Slider(
            value: v.clamp(0, 1),
            onChanged: onSeek == null
                ? null
                : (x) => onSeek!(
                    Duration(
                      milliseconds: (duration.inMilliseconds * x).round(),
                    ),
                  ),
            semanticFormatterCallback: (_) =>
                context.l10n.commonPositionOf(_fmt(position), _fmt(duration)),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(_fmt(position), style: cap),
              Text('-${_fmt(duration - position)}', style: cap),
            ],
          ),
        ),
      ],
    );
  }
}
