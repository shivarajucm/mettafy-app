import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/design_system/design_system.dart';
import '../../core/i18n/i18n.dart';
import 'mf_button.dart';
import 'mf_pressable.dart';
import 'mf_surfaces.dart';

/// Skeleton block with the 1.4 s shimmer. Stops under reduced motion and
/// during wind-down.
class MfSkeleton extends StatefulWidget {
  const MfSkeleton({
    super.key,
    this.width,
    this.height = 12,
    this.radius = 10,
    this.circle = false,
  });

  final double? width;
  final double height;
  final double radius;
  final bool circle;

  @override
  State<MfSkeleton> createState() => _MfSkeletonState();
}

class _MfSkeletonState extends State<MfSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: MfMotion.shimmer,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    context.reduceMotion ? _c.stop() : _c.repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return ExcludeSemantics(
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          final x = -1.5 + 3 * _c.value;
          return Container(
            width: widget.width,
            height: widget.height,
            decoration: BoxDecoration(
              shape: widget.circle ? BoxShape.circle : BoxShape.rectangle,
              borderRadius: widget.circle
                  ? null
                  : BorderRadius.circular(widget.radius),
              gradient: LinearGradient(
                begin: Alignment(x - 1, 0),
                end: Alignment(x + 1, 0),
                colors: [c.sf2, c.bd, c.sf2],
                stops: const [.25, .37, .63],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Loading placeholder shaped like a list card.
class MfSkeletonCard extends StatelessWidget {
  const MfSkeletonCard({super.key, this.lines = 1});
  final int lines;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: context.l10n.commonLoading,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: context.mf.bd),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                MfSkeleton(width: 44, height: 44, radius: 14),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FractionallySizedBox(
                        widthFactor: .7,
                        child: MfSkeleton(height: 12),
                      ),
                      SizedBox(height: 8),
                      FractionallySizedBox(
                        widthFactor: .45,
                        child: MfSkeleton(height: 10),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            for (var i = 0; i < lines; i++) ...[
              const SizedBox(height: 8),
              const MfSkeleton(height: 10),
            ],
          ],
        ),
      ),
    );
  }
}

/// Empty state: large icon tile, title, body and one soft action.
class MfEmptyState extends StatelessWidget {
  const MfEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.action,
    this.onAction,
    this.dashed = true,
    this.tone = MfTone.primary,
  });

  final IconData icon;
  final String title;
  final String body;
  final String? action;
  final VoidCallback? onAction;
  final bool dashed;
  final MfTone tone;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final content = Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          MfIconTile(icon, size: MfTileSize.large, tone: tone),
          const SizedBox(height: 12),
          Text(title, style: context.type.section, textAlign: TextAlign.center),
          const SizedBox(height: 6),
          Text(
            body,
            style: context.type.bodySmall.copyWith(color: c.tx2),
            textAlign: TextAlign.center,
          ),
          if (action != null) ...[
            const SizedBox(height: 16),
            MfButton.soft(label: action!, onPressed: onAction),
          ],
        ],
      ),
    );
    if (!dashed) return Center(child: content);
    return CustomPaint(
      painter: _DashedBorder(c.bd2, 24),
      child: SizedBox(width: double.infinity, child: content),
    );
  }
}

class _DashedBorder extends CustomPainter {
  _DashedBorder(this.color, this.radius);
  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final rr = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );
    final path = Path()..addRRect(rr);
    final p = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    for (final m in path.computeMetrics()) {
      var d = 0.0;
      while (d < m.length) {
        canvas.drawPath(m.extractPath(d, math.min(d + 5, m.length)), p);
        d += 9;
      }
    }
  }

  @override
  bool shouldRepaint(_DashedBorder o) => o.color != color;
}

/// Inline error with retry (cloud_off on the error-soft surface).
class MfErrorBanner extends StatelessWidget {
  const MfErrorBanner({
    super.key,
    this.title,
    this.body,
    this.onRetry,
    this.icon = Symbols.cloud_off,
  });

  /// Defaults to "We could not load this".
  final String? title;

  /// Defaults to "Check your connection and try again."
  final String? body;
  final VoidCallback? onRetry;
  final IconData icon;

  @override
  Widget build(BuildContext context) => MfBanner(
    icon: icon,
    title: title ?? context.l10n.commonLoadFailedTitle,
    body: body ?? context.l10n.commonLoadFailedBody,
    tone: MfTone.err,
    action: onRetry == null
        ? null
        : MfButton.ghost(
            label: context.l10n.commonRetry,
            size: MfButtonSize.dense,
            onPressed: onRetry,
          ),
  );
}

/// Toast: inverse surface, check icon, auto-dismisses. Announced to screen
/// readers through the SnackBar live region.
void showMfToast(
  BuildContext context,
  String message, {
  IconData icon = Symbols.check_circle,
  String? action,
  VoidCallback? onAction,
}) {
  final c = context.mf;
  ScaffoldMessenger.maybeOf(context)
    ?..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 3),
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 96),
        content: Row(
          children: [
            MfIcon(icon, size: 20, color: c.bg),
            const SizedBox(width: 10),
            Expanded(child: Text(message)),
          ],
        ),
        action: action == null
            ? null
            : SnackBarAction(
                label: action,
                textColor: c.lav,
                onPressed: onAction ?? () {},
              ),
      ),
    );
}

/// Bottom sheet: 28 top radius, drag handle, 45 % scrim, slides up 280 ms.
/// On tablet and desktop the same content opens as a centred modal panel.
Future<T?> showMfSheet<T>(
  BuildContext context, {
  required WidgetBuilder builder,
  String? title,
  bool scrollable = false,
}) {
  final wide = MediaQuery.sizeOf(context).width >= 700;
  if (wide) {
    return showMfModal<T>(
      context,
      title: title,
      builder: builder,
      maxWidth: 480,
    );
  }
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    sheetAnimationStyle: AnimationStyle(
      duration: MfMotion.sheetIn,
      reverseDuration: MfMotion.sheetOut,
      curve: MfMotion.enter,
    ),
    builder: (ctx) {
      final body = Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          12,
          20,
          34 + MediaQuery.viewInsetsOf(ctx).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: ctx.mf.bd2,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            if (title != null) ...[
              Text(title, style: ctx.type.section),
              const SizedBox(height: 12),
            ],
            builder(ctx),
          ],
        ),
      );
      return scrollable ? SingleChildScrollView(child: body) : body;
    },
  );
}

/// Modal: fades and scales from 0.96, focus trapped, primary action last.
Future<T?> showMfModal<T>(
  BuildContext context, {
  required WidgetBuilder builder,
  String? title,
  double maxWidth = 420,
}) {
  return showGeneralDialog<T>(
    context: context,
    barrierDismissible: true,
    barrierLabel: context.l10n.commonClose,
    barrierColor: context.mf.scrim,
    transitionDuration: context.motion(const Duration(milliseconds: 260)),
    pageBuilder: (ctx, a, b) => SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Material(
              color: ctx.mf.el,
              borderRadius: BorderRadius.circular(MfRadius.modal),
              clipBehavior: Clip.antiAlias,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (title != null) ...[
                      Row(
                        children: [
                          Expanded(child: Text(title, style: ctx.type.section)),
                          MfIconButton(
                            icon: Symbols.close,
                            label: ctx.l10n.commonClose,
                            size: 36,
                            iconSize: 20,
                            onPressed: () => Navigator.of(ctx).pop(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                    ],
                    builder(ctx),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ),
    transitionBuilder: (ctx, a, b, child) {
      final curved = CurvedAnimation(parent: a, curve: MfMotion.enter);
      return FadeTransition(
        opacity: curved,
        child: ScaleTransition(
          scale: Tween(
            begin: ctx.reduceMotion ? 1.0 : .96,
            end: 1.0,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}

/// Two-button confirm modal ("Leave without saving?").
Future<bool?> showMfConfirm(
  BuildContext context, {
  required String title,
  required String body,
  String? cancel,
  String? confirm,
  bool destructive = false,
}) {
  return showMfModal<bool>(
    context,
    builder: (ctx) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(title, style: ctx.type.section),
          const SizedBox(height: 8),
          Text(body, style: ctx.type.bodySmall.copyWith(color: ctx.mf.tx2)),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: MfButton.secondary(
                  label: cancel ?? ctx.l10n.commonCancel,
                  onPressed: () => Navigator.pop(ctx, false),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: MfButton(
                  label: confirm ?? ctx.l10n.commonConfirm,
                  variant: destructive
                      ? MfButtonVariant.danger
                      : MfButtonVariant.primary,
                  onPressed: () => Navigator.pop(ctx, true),
                ),
              ),
            ],
          ),
        ],
      );
    },
  );
}

/// Typing indicator · three dots · 1.2 s loop with 150 ms stagger.
class MfTypingDots extends StatefulWidget {
  const MfTypingDots({super.key, this.color});
  final Color? color;

  @override
  State<MfTypingDots> createState() => _MfTypingDotsState();
}

class _MfTypingDotsState extends State<MfTypingDots>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: MfMotion.typing,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    context.reduceMotion ? _c.stop() : _c.repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.color ?? context.mf.tx2;
    return Semantics(
      label: context.l10n.commonCompanionTyping,
      child: SizedBox(
        height: 22,
        child: AnimatedBuilder(
          animation: _c,
          builder: (context, _) => Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < 3; i++) ...[
                if (i > 0) const SizedBox(width: 4),
                Builder(
                  builder: (_) {
                    var p = (_c.value - i * .125) % 1;
                    if (p < 0) p += 1;
                    // 0–80 %: rest, peak at 40 %.
                    final k = p < .4
                        ? p / .4
                        : (p < .8 ? 1 - (p - .4) / .4 : 0.0);
                    return Transform.translate(
                      offset: Offset(0, -3 * k),
                      child: Opacity(
                        opacity: .3 + .7 * k,
                        child: Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                          ),
                        ),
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

/// Chat bubble. AI bubbles sit on a bordered surface with a tight bottom-left
/// corner; the person's bubbles are indigo with a tight bottom-right corner.
class MfChatBubble extends StatelessWidget {
  const MfChatBubble({
    super.key,
    required this.fromMe,
    this.text,
    this.child,
    this.maxWidthFactor = .84,
  });

  final bool fromMe;
  final String? text;
  final Widget? child;
  final double maxWidthFactor;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Align(
      alignment: fromMe
          ? AlignmentDirectional.centerEnd
          : AlignmentDirectional.centerStart,
      child: LayoutBuilder(
        builder: (context, box) {
          return ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: box.maxWidth * maxWidthFactor,
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: fromMe ? c.pri : c.sf,
                border: fromMe ? null : Border.all(color: c.bd),
                borderRadius: BorderRadiusDirectional.only(
                  topStart: const Radius.circular(20),
                  topEnd: const Radius.circular(20),
                  bottomStart: Radius.circular(fromMe ? 20 : 6),
                  bottomEnd: Radius.circular(fromMe ? 6 : 20),
                ),
              ),
              child:
                  child ??
                  Text(
                    text ?? '',
                    style: context.type.body.copyWith(
                      color: fromMe ? c.onpri : c.tx,
                    ),
                  ),
            ),
          );
        },
      ),
    );
  }
}

/// Staggered "rise" entrance: fades in while moving up 12 px over 700 ms.
/// Use [index] for the 60 ms stagger. No-op under reduced motion.
class MfRise extends StatelessWidget {
  const MfRise({super.key, required this.child, this.index = 0});
  final Widget child;
  final int index;

  @override
  Widget build(BuildContext context) {
    if (context.reduceMotion) return child;
    final delay = index * MfMotion.stagger.inMilliseconds;
    final total = MfMotion.rise.inMilliseconds + delay;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: total),
      builder: (context, v, child) {
        final local = ((v * total - delay) / MfMotion.rise.inMilliseconds)
            .clamp(0.0, 1.0);
        final k = MfMotion.enter.transform(local);
        return Opacity(
          opacity: k,
          child: Transform.translate(
            offset: Offset(0, 12 * (1 - k)),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}

/// Small tappable row used in lists and settings: icon, title, subtitle,
/// trailing widget or chevron.
class MfListRow extends StatelessWidget {
  const MfListRow({
    super.key,
    required this.title,
    this.subtitle,
    this.icon,
    this.iconTone = MfTone.neutral,
    this.leading,
    this.trailing,
    this.onTap,
    this.chevron = true,
    this.padding = const EdgeInsets.symmetric(vertical: 12),
    this.danger = false,
  });

  final String title;
  final String? subtitle;
  final IconData? icon;
  final MfTone iconTone;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool chevron;
  final EdgeInsetsGeometry padding;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final row = Padding(
      padding: padding,
      child: Row(
        children: [
          if (leading != null) ...[leading!, const SizedBox(width: 12)],
          if (icon != null) ...[
            MfIconTile(
              icon!,
              size: MfTileSize.small,
              tone: danger ? MfTone.err : iconTone,
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: context.type.cardTitle.copyWith(
                    color: danger ? c.errt : c.tx,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    style: context.type.bodySmall.copyWith(color: c.tx2),
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null) ...[const SizedBox(width: 8), trailing!],
          if (onTap != null && chevron) ...[
            const SizedBox(width: 8),
            MfIcon(Symbols.chevron_right, size: 20, color: c.tx3),
          ],
        ],
      ),
    );
    if (onTap == null) return row;
    return MfPressable(
      onTap: onTap,
      pressScale: .99,
      semanticLabel: title,
      borderRadius: BorderRadius.circular(12),
      child: row,
    );
  }
}
