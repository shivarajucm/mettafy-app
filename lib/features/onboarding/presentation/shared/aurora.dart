import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';

/// The visual layer of the way in (welcome, sign-in, onboarding): the same
/// night sky as the public website's hero. Everything here is decorative
/// and quietens when the device asks for reduced motion.

final mfNightTheme = MfTheme.dark();

const _indigo = Color(0xFF5146E5);
const _violet = Color(0xFF8065EF);
const _cyan = Color(0xFF38BDE0);
const _plum = Color(0xFF3B2F8F);

/// The signature gradient (buttons, selected options, progress).
const auroraGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0xFF4D3BCB), Color(0xFF8668F4), Color(0xFF57C9EA)],
  stops: [0, .62, 1],
);

// ── The orb's heartbeat ─────────────────────────────────────────────────────

/// Every [ReactiveOrb] on screen answers these: a choice, a step forward, a
/// keystroke. Strong beats bounce and ripple; soft ones only brighten.
final orbBeat = ValueNotifier<({int n, bool soft})>((n: 0, soft: false));

void pulseOrb({bool soft = false}) =>
    orbBeat.value = (n: orbBeat.value.n + 1, soft: soft);

// ── Backdrop ────────────────────────────────────────────────────────────────

/// Midnight ground with drifting aurora light and a faint starfield. On a
/// pointer device the light leans gently towards the cursor.
class AuroraBackdrop extends StatefulWidget {
  const AuroraBackdrop({super.key, required this.child});
  final Widget child;

  @override
  State<AuroraBackdrop> createState() => _AuroraBackdropState();
}

class _AuroraBackdropState extends State<AuroraBackdrop>
    with SingleTickerProviderStateMixin {
  late final AnimationController _t = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 36),
  );
  Offset _pointer = Offset.zero;
  Offset _target = Offset.zero;

  @override
  void initState() {
    super.initState();
    _t.addListener(() => _pointer = Offset.lerp(_pointer, _target, .04)!);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (context.reduceMotion) {
      _t.stop();
    } else if (!_t.isAnimating) {
      _t.repeat();
    }
  }

  @override
  void dispose() {
    _t.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) => MouseRegion(
        opaque: false,
        onHover: (e) => _target = Offset(
          (e.localPosition.dx / box.maxWidth) * 2 - 1,
          (e.localPosition.dy / box.maxHeight) * 2 - 1,
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            RepaintBoundary(
              child: CustomPaint(painter: _AuroraPainter(_t, () => _pointer)),
            ),
            widget.child,
          ],
        ),
      ),
    );
  }
}

class _Blob {
  const _Blob(
    this.color,
    this.x,
    this.y,
    this.r,
    this.speed,
    this.phase,
    this.depth,
  );
  final Color color;
  final double x, y, r, speed, phase, depth;
}

class _AuroraPainter extends CustomPainter {
  _AuroraPainter(this.t, this.pointer) : super(repaint: t);
  final Animation<double> t;
  final Offset Function() pointer;

  static const _blobs = [
    _Blob(_indigo, .12, .08, .78, 1, 0, 1),
    _Blob(_violet, .88, .22, .62, 1.4, 2.1, -.8),
    _Blob(_cyan, .28, .98, .64, .8, 4.2, .6),
    _Blob(_plum, .92, .92, .58, 1.2, 1.3, -.5),
    _Blob(_violet, .5, .52, .36, 2, 3.3, 1.2),
  ];
  static const _alpha = [.46, .36, .24, .42, .12];

  static final _stars = () {
    final r = math.Random(7);
    return [
      for (var i = 0; i < 54; i++)
        (
          Offset(r.nextDouble(), r.nextDouble()),
          .5 + r.nextDouble() * 1.1,
          r.nextDouble() * math.pi * 2,
          1 + r.nextInt(3).toDouble(),
        ),
    ];
  }();

  @override
  void paint(Canvas canvas, Size size) {
    final v = t.value;
    final p = pointer();
    final shortest = size.shortestSide;
    canvas.drawRect(Offset.zero & size, Paint()..color = MfColors.midnight);

    for (var i = 0; i < _blobs.length; i++) {
      final b = _blobs[i];
      final a = 2 * math.pi * v * b.speed + b.phase;
      final c = Offset(
        size.width * (b.x + math.sin(a) * .07) + p.dx * 28 * b.depth,
        size.height * (b.y + math.cos(a * .8) * .06) + p.dy * 22 * b.depth,
      );
      final radius =
          math.max(size.width, size.height) *
          b.r *
          (1 + math.sin(a * 1.3) * .05);
      canvas.drawCircle(
        c,
        radius,
        Paint()
          ..blendMode = BlendMode.screen
          ..shader = ui.Gradient.radial(c, radius, [
            b.color.withValues(alpha: _alpha[i]),
            b.color.withValues(alpha: 0),
          ]),
      );
    }

    // A slow diagonal sheen, like light crossing glass.
    final sweep = (v * 3 % 1) * 1.6 - .3;
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = ui.Gradient.linear(
          Offset(size.width * (sweep - .3), 0),
          Offset(size.width * (sweep + .3), size.height),
          [
            Colors.white.withValues(alpha: 0),
            Colors.white.withValues(alpha: .025),
            Colors.white.withValues(alpha: 0),
          ],
          [0, .5, 1],
        ),
    );

    final star = Paint();
    for (final (pos, r, ph, k) in _stars) {
      final tw = .5 + .5 * math.sin(2 * math.pi * v * k * 4 + ph);
      star.color = Colors.white.withValues(alpha: .08 + .32 * tw);
      canvas.drawCircle(
        Offset(pos.dx * size.width - p.dx * 6, pos.dy * size.height - p.dy * 6),
        r * (shortest < 500 ? .9 : 1),
        star,
      );
    }

    // Vignette keeps text crisp at the edges.
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = ui.Gradient.radial(
          size.center(Offset.zero),
          math.max(size.width, size.height) * .75,
          [Colors.transparent, MfColors.midnight.withValues(alpha: .7)],
          [.55, 1],
        ),
    );
  }

  @override
  bool shouldRepaint(covariant _AuroraPainter old) => false;
}

// ── Orb ─────────────────────────────────────────────────────────────────────

/// The companion orb with a soft glow that answers [pulseOrb]: it bounces
/// and sends out a ripple. Tapping it does the same. With [draggable] it can
/// be nudged and springs back.
class ReactiveOrb extends StatefulWidget {
  const ReactiveOrb({
    super.key,
    this.size = 120,
    this.state = MfOrbState.idle,
    this.draggable = false,
    this.label,
  });

  final double size;
  final MfOrbState state;
  final bool draggable;
  final String? label;

  @override
  State<ReactiveOrb> createState() => _ReactiveOrbState();
}

class _ReactiveOrbState extends State<ReactiveOrb>
    with TickerProviderStateMixin {
  late final AnimationController _beat = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 720),
  );
  late final AnimationController _back = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );
  bool _soft = false;
  Offset _drag = Offset.zero;
  Offset _from = Offset.zero;

  @override
  void initState() {
    super.initState();
    orbBeat.addListener(_onBeat);
    _back.addListener(
      () => setState(
        () => _drag = Offset.lerp(
          _from,
          Offset.zero,
          Curves.elasticOut.transform(_back.value),
        )!,
      ),
    );
  }

  void _onBeat() {
    if (!mounted || context.reduceMotion) return;
    final soft = orbBeat.value.soft;
    if (soft && _beat.isAnimating && !_soft) return; // don't cut a big beat
    _soft = soft;
    _beat.forward(from: 0);
  }

  @override
  void dispose() {
    orbBeat.removeListener(_onBeat);
    _beat.dispose();
    _back.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.size;
    final orb = AnimatedBuilder(
      animation: _beat,
      builder: (context, child) {
        final v = _beat.value;
        final k = math.sin(math.pi * v) * (1 - v * .35);
        final scale = 1 + (_soft ? .035 : .11) * k;
        return SizedBox(
          width: s * 1.9,
          height: s * 1.9,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Glow.
              Container(
                width: s,
                height: s,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: _violet.withValues(alpha: .45 + .25 * k),
                      blurRadius: s * (.55 + .2 * k),
                      spreadRadius: s * .04,
                    ),
                  ],
                ),
              ),
              if (!_soft && _beat.isAnimating)
                CustomPaint(
                  size: Size.square(s * 1.9),
                  painter: _RipplePainter(v, s / 2),
                ),
              Transform.scale(scale: scale, child: child),
            ],
          ),
        );
      },
      child: MfOrb(size: s, state: widget.state, label: widget.label),
    );
    final tappable = GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        HapticFeedback.lightImpact();
        pulseOrb();
      },
      onPanUpdate: widget.draggable
          ? (d) => setState(() {
              _back.stop();
              final next = _drag + d.delta * .45;
              final max = s * .35;
              _drag = next.distance > max ? next / next.distance * max : next;
            })
          : null,
      onPanEnd: widget.draggable
          ? (_) {
              _from = _drag;
              _back.forward(from: 0);
              pulseOrb(soft: true);
            }
          : null,
      child: Transform.translate(offset: _drag, child: orb),
    );
    // Laid out at the orb's own size; the glow and ripples overflow it.
    return SizedBox(
      width: s,
      height: s,
      child: OverflowBox(
        maxWidth: s * 1.9,
        maxHeight: s * 1.9,
        child: tappable,
      ),
    );
  }
}

class _RipplePainter extends CustomPainter {
  _RipplePainter(this.v, this.r);
  final double v, r;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    for (final lag in [0.0, .18]) {
      final p = ((v - lag) / (1 - lag)).clamp(0.0, 1.0);
      if (p <= 0) continue;
      final radius = r * (1 + p * .85);
      canvas.drawCircle(
        c,
        radius,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2 * (1 - p) + .5
          ..shader = ui.Gradient.sweep(c, [
            _cyan.withValues(alpha: .7 * (1 - p)),
            _violet.withValues(alpha: .7 * (1 - p)),
            _cyan.withValues(alpha: .7 * (1 - p)),
          ]),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RipplePainter old) => old.v != v;
}

/// Completion moment: the orb with rings that keep blooming outwards and a
/// burst of sparks once.
class BloomOrb extends StatefulWidget {
  const BloomOrb({super.key, this.size = 128});
  final double size;

  @override
  State<BloomOrb> createState() => _BloomOrbState();
}

class _BloomOrbState extends State<BloomOrb> with TickerProviderStateMixin {
  late final AnimationController _rings = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3200),
  );
  late final AnimationController _burst = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (context.reduceMotion) return;
    if (!_rings.isAnimating) _rings.repeat();
    if (_burst.value == 0) {
      _burst.forward();
      HapticFeedback.mediumImpact();
    }
  }

  @override
  void dispose() {
    _rings.dispose();
    _burst.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.size;
    return SizedBox(
      width: s * 2.4,
      height: s * 2.4,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: Listenable.merge([_rings, _burst]),
            builder: (context, _) => CustomPaint(
              size: Size.square(s * 2.4),
              painter: _BloomPainter(_rings.value, _burst.value, s / 2),
            ),
          ),
          ReactiveOrb(size: s, state: MfOrbState.speaking),
        ],
      ),
    );
  }
}

class _BloomPainter extends CustomPainter {
  _BloomPainter(this.rings, this.burst, this.r);
  final double rings, burst, r;
  static final _sparks = () {
    final rnd = math.Random(3);
    return [
      for (var i = 0; i < 18; i++)
        (
          i / 18 * 2 * math.pi + rnd.nextDouble() * .3,
          .7 + rnd.nextDouble() * .6,
        ),
    ];
  }();

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    for (var i = 0; i < 3; i++) {
      final p = (rings + i / 3) % 1;
      canvas.drawCircle(
        c,
        r * (1.05 + p * 1.25),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5
          ..color = Color.lerp(
            _cyan,
            _violet,
            p,
          )!.withValues(alpha: .45 * (1 - p)),
      );
    }
    if (burst > 0 && burst < 1) {
      final e = Curves.easeOutCubic.transform(burst);
      for (final (angle, reach) in _sparks) {
        final d = r * (1.1 + e * 1.1 * reach);
        final pos = c + Offset(math.cos(angle), math.sin(angle)) * d;
        canvas.drawCircle(
          pos,
          2.6 * (1 - burst) + .4,
          Paint()
            ..color = Color.lerp(
              Colors.white,
              _cyan,
              reach - .7,
            )!.withValues(alpha: 1 - burst),
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _BloomPainter old) =>
      old.rings != rings || old.burst != burst;
}

// ── Surfaces and controls ───────────────────────────────────────────────────

/// Frosted glass panel.
class GlassPanel extends StatelessWidget {
  const GlassPanel({
    super.key,
    required this.child,
    this.radius = 28,
    this.blur = 24,
    this.padding = EdgeInsets.zero,
    this.fill = .06,
  });

  final Widget child;
  final double radius, blur, fill;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final r = BorderRadius.circular(radius);
    final panel = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: r,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withValues(alpha: fill + .03),
            Colors.white.withValues(alpha: fill * .5),
          ],
        ),
        border: Border.all(color: Colors.white.withValues(alpha: .11)),
      ),
      child: Padding(padding: padding, child: child),
    );
    return ClipRRect(
      borderRadius: r,
      child: blur <= 0
          ? panel
          : BackdropFilter(
              filter: ui.ImageFilter.blur(sigmaX: blur, sigmaY: blur),
              child: panel,
            ),
    );
  }
}

/// The primary action on the way in: aurora gradient, a glow that grows on
/// hover, a slow shimmer, and a gentle press.
class GlowButton extends StatefulWidget {
  const GlowButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.loading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool loading;

  @override
  State<GlowButton> createState() => _GlowButtonState();
}

class _GlowButtonState extends State<GlowButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _shine = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3600),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (context.reduceMotion) {
      _shine.stop();
    } else if (!_shine.isAnimating) {
      _shine.repeat();
    }
  }

  @override
  void dispose() {
    _shine.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onPressed != null && !widget.loading;
    return Semantics(
      button: true,
      enabled: enabled,
      label: widget.label,
      excludeSemantics: true,
      child: MfPressable(
        onTap: enabled
            ? () {
                HapticFeedback.selectionClick();
                widget.onPressed!();
              }
            : null,
        pressScale: .975,
        borderRadius: BorderRadius.circular(18),
        builder: (context, s, child) => AnimatedOpacity(
          duration: MfMotion.micro,
          opacity: widget.onPressed == null ? .42 : 1,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            height: 56,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: auroraGradient,
              boxShadow: [
                BoxShadow(
                  color: _violet.withValues(alpha: s.hovered ? .55 : .32),
                  blurRadius: s.hovered ? 34 : 24,
                  offset: const Offset(0, 10),
                ),
              ],
              border: s.focused
                  ? Border.all(color: Colors.white, width: 2)
                  : null,
            ),
            child: child,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Stack(
            fit: StackFit.expand,
            children: [
              AnimatedBuilder(
                animation: _shine,
                builder: (context, _) {
                  final x = _shine.value * 3 - 1; // mostly off-screen
                  return DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment(x - .6, -1),
                        end: Alignment(x + .6, 1),
                        colors: [
                          Colors.white.withValues(alpha: 0),
                          Colors.white.withValues(alpha: .22),
                          Colors.white.withValues(alpha: 0),
                        ],
                      ),
                    ),
                  );
                },
              ),
              Center(
                child: widget.loading
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.4,
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        widget.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.type.button.copyWith(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Text with the aurora gradient (headlines).
class AuroraText extends StatelessWidget {
  const AuroraText(this.text, {super.key, required this.style, this.align});
  final String text;
  final TextStyle style;
  final TextAlign? align;

  @override
  Widget build(BuildContext context) => ShaderMask(
    blendMode: BlendMode.srcIn,
    shaderCallback: (r) => const LinearGradient(
      colors: [Colors.white, Color(0xFFD9CFFF), Color(0xFF9FE6F7)],
      stops: [0, .55, 1],
    ).createShader(r),
    child: Text(text, style: style, textAlign: align),
  );
}

// ── Progress in chapters ────────────────────────────────────────────────────

/// Onboarding in four chapters instead of "step 7 of 20": the current
/// chapter's name and four segments that fill as the person goes.
class ChapterProgress extends StatelessWidget {
  const ChapterProgress({super.key, required this.step, this.within = 0});

  /// Board step (2–20).
  final int step;

  /// 0–1 progress inside the step (questions of the check).
  final double within;

  static const _bounds = [(2, 5), (6, 12), (13, 17), (18, 20)];

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final names = [
      l.onbChapterAccount,
      l.onbChapterAboutYou,
      l.onbChapterCheck,
      l.onbChapterPlan,
    ];
    final current = _bounds.indexWhere((b) => step >= b.$1 && step <= b.$2);
    final active = current < 0 ? 0 : current;
    double fill(int i) {
      if (i < active || step >= 20) return 1; // the last step completes it
      if (i > active) return 0;
      final (a, b) = _bounds[i];
      return ((step - a + .5 + within * .5) / (b - a + 1)).clamp(.08, 1.0);
    }

    return Semantics(
      label: l.onbStepOf(step, 20),
      excludeSemantics: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedSwitcher(
            duration: context.motion(const Duration(milliseconds: 320)),
            transitionBuilder: (child, a) => FadeTransition(
              opacity: a,
              child: SlideTransition(
                position: Tween(
                  begin: const Offset(0, .4),
                  end: Offset.zero,
                ).animate(a),
                child: child,
              ),
            ),
            child: Text(
              '${active + 1} · ${names[active]}',
              key: ValueKey(active),
              style: context.type.caption.copyWith(
                color: Colors.white.withValues(alpha: .78),
                fontWeight: FontWeight.w600,
                letterSpacing: .2,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              for (var i = 0; i < 4; i++) ...[
                if (i > 0) const SizedBox(width: 6),
                Expanded(
                  child: _Segment(value: fill(i), active: i == active),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({required this.value, required this.active});
  final double value;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 5,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .12),
        borderRadius: BorderRadius.circular(3),
      ),
      child: TweenAnimationBuilder<double>(
        tween: Tween(end: value),
        duration: context.motion(const Duration(milliseconds: 560)),
        curve: Curves.easeOutCubic,
        builder: (context, v, _) => FractionallySizedBox(
          alignment: AlignmentDirectional.centerStart,
          widthFactor: v,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [_cyan, _violet]),
              borderRadius: BorderRadius.circular(3),
              boxShadow: active
                  ? [
                      BoxShadow(
                        color: _cyan.withValues(alpha: .55),
                        blurRadius: 10,
                      ),
                    ]
                  : null,
            ),
          ),
        ),
      ),
    );
  }
}

// ── Orbits ──────────────────────────────────────────────────────────────────

/// Two tilted orbits with travelling sparks around [child] (the welcome
/// orb). Purely decorative.
class OrbitRings extends StatefulWidget {
  const OrbitRings({super.key, required this.size, required this.child});

  /// Diameter of the orb inside.
  final double size;
  final Widget child;

  @override
  State<OrbitRings> createState() => _OrbitRingsState();
}

class _OrbitRingsState extends State<OrbitRings>
    with SingleTickerProviderStateMixin {
  late final AnimationController _t = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 14),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (context.reduceMotion) {
      _t.stop();
    } else if (!_t.isAnimating) {
      _t.repeat();
    }
  }

  @override
  void dispose() {
    _t.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final box = widget.size * 2.1;
    return SizedBox(
      width: box,
      height: widget.size * 1.5,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          IgnorePointer(
            child: RepaintBoundary(
              child: CustomPaint(
                size: Size(box, box),
                painter: _OrbitPainter(_t, widget.size / 2),
              ),
            ),
          ),
          widget.child,
        ],
      ),
    );
  }
}

class _OrbitPainter extends CustomPainter {
  _OrbitPainter(this.t, this.r) : super(repaint: t);
  final Animation<double> t;
  final double r;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final orbits = [
      (rx: r * 1.85, ry: r * .62, tilt: -.32, speed: 1.0, color: _cyan),
      (rx: r * 1.6, ry: r * .5, tilt: .42, speed: -1.4, color: _violet),
    ];
    for (final o in orbits) {
      canvas.save();
      canvas.translate(c.dx, c.dy);
      canvas.rotate(o.tilt);
      final rect = Rect.fromCenter(
        center: Offset.zero,
        width: o.rx * 2,
        height: o.ry * 2,
      );
      canvas.drawOval(
        rect,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2
          ..shader = ui.Gradient.linear(
            rect.centerLeft,
            rect.centerRight,
            [
              o.color.withValues(alpha: 0),
              o.color.withValues(alpha: .7),
              o.color.withValues(alpha: 0),
            ],
            [0, .5, 1],
          ),
      );
      for (var k = 0; k < 2; k++) {
        final a = 2 * math.pi * (t.value * o.speed + k / 2);
        final p = Offset(math.cos(a) * o.rx, math.sin(a) * o.ry);
        // Behind the orb (upper half) the spark dims.
        final front = math.sin(a) > 0;
        final glow = Paint()
          ..color = o.color.withValues(alpha: front ? .5 : .15)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
        canvas.drawCircle(p, front ? 5 : 3.5, glow);
        canvas.drawCircle(
          p,
          front ? 2.4 : 1.6,
          Paint()..color = Colors.white.withValues(alpha: front ? .95 : .4),
        );
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _OrbitPainter old) => false;
}
