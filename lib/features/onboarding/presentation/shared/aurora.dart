import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/design_system/design_system.dart';

import '../../../../shared/widgets/widgets.dart';

/// The visual layer of the way in (welcome, sign-in, get started, setup):
/// a soft "dawn" version of the public website — pale lavender and cyan
/// light, white frosted cards, slow and gentle motion. Calm by design: no
/// dark ground, nothing flashing. Everything here is decorative and goes
/// still when the device asks for reduced motion.

final mfStageTheme = MfTheme.light();

const _violet = Color(0xFF8065EF);
const _cyan = Color(0xFF38BDE0);
const _ground = Color(0xFFF6F7FC);
// Deeper tones for the orbit lines and sparks, so they read clearly on the
// pale ground without turning heavy.
const _orbitCyan = Color(0xFF1E9AC6);
const _orbitViolet = Color(0xFF6447E2);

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

/// Pale ground with slowly drifting pastel light, one soft aurora ribbon, a
/// faint dot grid (like the website's tech sections) and a few floating
/// motes. On a pointer device the light leans gently towards the cursor.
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
    duration: const Duration(seconds: 48),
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

  // Pastel light, like the website's soft sections: lavender, sky, a hint
  // of peach for warmth.
  static const _blobs = [
    _Blob(Color(0xFFC9BBFF), .1, .06, .7, 1, 0, 1),
    _Blob(Color(0xFF9FE6F7), .92, .18, .58, 1.3, 2.1, -.8),
    _Blob(Color(0xFFE4DCFF), .3, .96, .66, .8, 4.2, .6),
    _Blob(Color(0xFFFFD6CF), .9, .9, .5, 1.1, 1.3, -.5),
    _Blob(Color(0xFFB9F0FB), .52, .5, .34, 1.6, 3.3, 1.2),
  ];
  static const _alpha = [.75, .55, .7, .35, .3];

  // Slow motes drifting upwards.
  static final _motes = () {
    final r = math.Random(7);
    return [
      for (var i = 0; i < 26; i++)
        (
          Offset(r.nextDouble(), r.nextDouble()),
          1.2 + r.nextDouble() * 2.2,
          r.nextDouble() * math.pi * 2,
          .5 + r.nextDouble(),
        ),
    ];
  }();

  @override
  void paint(Canvas canvas, Size size) {
    final v = t.value;
    final p = pointer();
    canvas.drawRect(Offset.zero & size, Paint()..color = _ground);

    for (var i = 0; i < _blobs.length; i++) {
      final b = _blobs[i];
      final a = 2 * math.pi * v * b.speed + b.phase;
      final c = Offset(
        size.width * (b.x + math.sin(a) * .06) + p.dx * 24 * b.depth,
        size.height * (b.y + math.cos(a * .8) * .05) + p.dy * 18 * b.depth,
      );
      final radius =
          math.max(size.width, size.height) *
          b.r *
          (1 + math.sin(a * 1.3) * .04);
      canvas.drawCircle(
        c,
        radius,
        Paint()
          ..shader = ui.Gradient.radial(c, radius, [
            b.color.withValues(alpha: _alpha[i]),
            b.color.withValues(alpha: 0),
          ]),
      );
    }

    _ribbon(canvas, size, v, p);
    _grid(canvas, size, v, p);

    final mote = Paint();
    var n = 0;
    for (final (pos, r, ph, speed) in _motes) {
      final y = (pos.dy - v * speed * 2) % 1;
      final x = pos.dx + math.sin(2 * math.pi * v * 3 + ph) * .01;
      final fade = math.sin(math.pi * y); // in at the bottom, out at the top
      // Mostly violet, every third one sky blue, as on the website.
      final tone = n++ % 3 == 2 ? _cyan : _violet;
      final at = Offset(x * size.width - p.dx * 5, y * size.height - p.dy * 5);
      if (r > 2.6) {
        // The larger motes carry a soft halo.
        mote.color = tone.withValues(alpha: .06 * fade);
        canvas.drawCircle(at, r * 2.6, mote);
      }
      mote.color = tone.withValues(alpha: .16 * fade);
      canvas.drawCircle(at, r, mote);
    }
  }

  /// One wide, very soft band of light across the screen, swaying slowly:
  /// the "aurora", kept pastel so it calms rather than dazzles.
  void _ribbon(Canvas canvas, Size size, double v, Offset p) {
    final a = 2 * math.pi * v;
    final w = size.width, h = size.height;
    final thick = math.max(w, h) * .22;
    canvas.save();
    canvas.translate(
      w * .5 + p.dx * 14,
      h * (.42 + math.sin(a) * .04) + p.dy * 10,
    );
    canvas.rotate(-.38 + math.sin(a * 2) * .03);
    final band = Rect.fromCenter(
      center: Offset.zero,
      width: math.max(w, h) * 2,
      height: thick,
    );
    canvas.drawRect(
      band,
      Paint()
        ..shader = ui.Gradient.linear(
          band.topCenter,
          band.bottomCenter,
          [
            const Color(0xFFD9CCFF).withValues(alpha: 0),
            const Color(0xFFD9CCFF).withValues(alpha: .32),
            const Color(0xFFBDEFFA).withValues(alpha: .26),
            const Color(0xFFBDEFFA).withValues(alpha: 0),
          ],
          const [0, .45, .6, 1],
        ),
    );
    canvas.restore();
  }

  /// A faint dot grid that shows only around the upper corner and fades
  /// out, giving the page a quiet, crafted texture.
  void _grid(Canvas canvas, Size size, double v, Offset p) {
    const gap = 26.0;
    final shift = Offset(p.dx * 4, p.dy * 4);
    final points = <Offset>[
      for (var x = gap / 2; x < size.width; x += gap)
        for (var y = gap / 2; y < size.height; y += gap) Offset(x, y) + shift,
    ];
    final focus = Offset(size.width * .78, size.height * .12);
    canvas.drawPoints(
      ui.PointMode.points,
      points,
      Paint()
        ..strokeWidth = 1.6
        ..strokeCap = StrokeCap.round
        ..shader =
            ui.Gradient.radial(focus, math.max(size.width, size.height) * .55, [
              const Color(0xFF6447E2).withValues(alpha: .16),
              const Color(0xFF6447E2).withValues(alpha: 0),
            ]),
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
    duration: const Duration(milliseconds: 1000),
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
        final scale = 1 + (_soft ? .025 : .07) * k;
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
                      color: _violet.withValues(alpha: .22 + .14 * k),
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
    duration: const Duration(milliseconds: 4200),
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
      HapticFeedback.lightImpact();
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
              _violet,
              _cyan,
              reach - .7,
            )!.withValues(alpha: .7 * (1 - burst)),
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
    this.fill = .72,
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
            Colors.white.withValues(alpha: (fill + .1).clamp(0, 1)),
            Colors.white.withValues(alpha: fill),
          ],
        ),
        border: Border.all(color: Colors.white.withValues(alpha: .9)),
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
                  color: _violet.withValues(alpha: s.hovered ? .34 : .2),
                  blurRadius: s.hovered ? 30 : 20,
                  offset: const Offset(0, 10),
                ),
              ],
              border: s.focused
                  ? Border.all(color: const Color(0xFF3730A3), width: 2)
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
      colors: [Color(0xFF3730A3), Color(0xFF5146E5), Color(0xFF8065EF)],
      stops: [0, .5, 1],
    ).createShader(r),
    child: Text(text, style: style, textAlign: align),
  );
}

// ── Progress ────────────────────────────────────────────────────────────────

/// Where the person is in a short flow: its name and a glowing bar split
/// into one segment per step.
class FlowProgress extends StatelessWidget {
  const FlowProgress({
    super.key,
    required this.label,
    required this.steps,
    required this.at,
    this.within = 0,
  });

  final String label;

  /// Number of steps in the flow, and the current one (0-based).
  final int steps, at;

  /// 0–1 progress inside the current step (the questions of the check).
  final double within;

  @override
  Widget build(BuildContext context) {
    double fill(int i) {
      if (i < at) return 1;
      if (i > at) return 0;
      return (.5 + within * .5).clamp(.08, 1.0);
    }

    final pct = (((at + .5 + within * .5) / steps) * 100).round().clamp(0, 100);
    return Semantics(
      label: label,
      value: '$pct%',
      excludeSemantics: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: context.type.caption.copyWith(
              color: context.mf.tx2,
              fontWeight: FontWeight.w600,
              letterSpacing: .2,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              for (var i = 0; i < steps; i++) ...[
                if (i > 0) SizedBox(width: steps > 6 ? 3 : 6),
                Expanded(
                  child: _Segment(value: fill(i), active: i == at),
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
        color: const Color(0xFF8065EF).withValues(alpha: .14),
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
                        color: _cyan.withValues(alpha: .35),
                        blurRadius: 8,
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
      (rx: r * 1.85, ry: r * .62, tilt: -.32, speed: 1.0, color: _orbitCyan),
      (rx: r * 1.6, ry: r * .5, tilt: .42, speed: -1.4, color: _orbitViolet),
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
          ..strokeWidth = 1.5
          ..shader = ui.Gradient.linear(
            rect.centerLeft,
            rect.centerRight,
            [
              o.color.withValues(alpha: .08),
              o.color.withValues(alpha: .8),
              o.color.withValues(alpha: .08),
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
          ..color = o.color.withValues(alpha: front ? .55 : .2)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
        canvas.drawCircle(p, front ? 5 : 3.5, glow);
        canvas.drawCircle(
          p,
          front ? 2.8 : 1.9,
          Paint()..color = o.color.withValues(alpha: front ? 1 : .55),
        );
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _OrbitPainter old) => false;
}
