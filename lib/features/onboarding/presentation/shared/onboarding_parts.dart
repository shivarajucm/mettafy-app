import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/onboarding_steps.dart';
import '../../../../core/i18n/i18n.dart';
import 'aurora.dart';

/// Marks a subtree that already sits on the aurora (the web split layout),
/// so frames inside it don't paint a second sky. [card] is true inside the
/// web glass card: the frame then hugs its content instead of filling a
/// phone-sized box, so the actions sit right under the fields.
class AuroraStage extends InheritedWidget {
  const AuroraStage({super.key, this.card = false, required super.child});
  final bool card;

  static AuroraStage? of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AuroraStage>();

  @override
  bool updateShouldNotify(AuroraStage old) => old.card != card;
}

/// Puts [child] on the night theme and, unless an [AuroraStage] above
/// already does, on the animated aurora.
class NightStage extends StatelessWidget {
  const NightStage({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final page = Theme(
      data: mfNightTheme,
      child: Material(type: MaterialType.transparency, child: child),
    );
    if (AuroraStage.of(context) != null) return page;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: AuroraBackdrop(child: AuroraStage(child: page)),
    );
  }
}

/// One page of the way in (onboarding step, sign-in, two-step code):
/// back · four-chapter progress (or a title) · optional Skip, the body, and
/// the actions. On phones the actions are pinned at the bottom; in the web
/// card they follow the content directly.
class OnboardingFrame extends StatefulWidget {
  const OnboardingFrame({
    super.key,
    this.step,
    this.within = 0,
    this.title,
    this.onBack,
    this.onSkip,
    required this.children,
    this.footer = const [],
    this.contentKey,
    this.orb = true,
  });

  /// A small reactive orb above the content on phones (the web shows its
  /// orb on the story side). Off for pages with their own orb.
  final bool orb;

  /// Board step number. Null hides the progress (sign-in).
  final int? step;

  /// 0–1 progress inside the step (the questions of the check).
  final double within;

  /// Shown in the top bar when there is no step progress.
  final String? title;

  /// Null hides the back arrow (nothing to go back to).
  final VoidCallback? onBack;
  final VoidCallback? onSkip;
  final List<Widget> children;
  final List<Widget> footer;

  /// Changing this slides the body along (step change).
  final Object? contentKey;

  @override
  State<OnboardingFrame> createState() => _OnboardingFrameState();
}

class _OnboardingFrameState extends State<OnboardingFrame> {
  @override
  void didUpdateWidget(OnboardingFrame old) {
    super.didUpdateWidget(old);
    if (old.contentKey != widget.contentKey) pulseOrb();
  }

  @override
  Widget build(BuildContext context) =>
      NightStage(child: Builder(builder: _page));

  Widget _page(BuildContext context) {
    final l = context.l10n;
    final card = AuroraStage.of(context)?.card ?? false;
    final step = widget.step;

    final header = Padding(
      padding: EdgeInsetsDirectional.fromSTEB(12, card ? 14 : 8, 12, 8),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 44),
        child: Row(
          children: [
            if (widget.onBack != null)
              _GlassIconButton(
                icon: Symbols.arrow_back,
                label: l.onbBack,
                onPressed: widget.onBack!,
              )
            else
              const SizedBox(width: 44),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: step == null
                    ? Semantics(
                        header: true,
                        child: Text(
                          widget.title ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.type.section,
                        ),
                      )
                    : ChapterProgress(step: step, within: widget.within),
              ),
            ),
            if (widget.onSkip != null)
              MfButton.ghost(label: l.onbSkip, onPressed: widget.onSkip)
            else
              const SizedBox(width: 8),
          ],
        ),
      ),
    );

    final body = SingleChildScrollView(
      key: ValueKey(widget.contentKey),
      padding: EdgeInsetsDirectional.fromSTEB(
        card ? 28 : 20,
        12,
        card ? 28 : 20,
        card ? 8 : 24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < widget.children.length; i++) ...[
            if (i > 0) const SizedBox(height: 20),
            MfRise(index: i, child: widget.children[i]),
          ],
        ],
      ),
    );

    final rtl = Directionality.of(context) == TextDirection.rtl;
    final switcher = AnimatedSwitcher(
      duration: context.motion(const Duration(milliseconds: 420)),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      layoutBuilder: (current, previous) => Stack(
        alignment: Alignment.topCenter,
        children: [...previous, ?current],
      ),
      transitionBuilder: (child, a) {
        final incoming = child.key == ValueKey(widget.contentKey);
        if (context.reduceMotion || !incoming) {
          return FadeTransition(opacity: a, child: child);
        }
        // Shared axis: the new page slides in from the reading direction.
        return FadeTransition(
          opacity: a,
          child: SlideTransition(
            position: Tween(
              begin: Offset(rtl ? -.08 : .08, 0),
              end: Offset.zero,
            ).animate(a),
            child: child,
          ),
        );
      },
      child: body,
    );

    final actions = widget.footer.isEmpty
        ? null
        : Padding(
            padding: EdgeInsetsDirectional.fromSTEB(
              card ? 28 : 20,
              12,
              card ? 28 : 20,
              card ? 28 : 16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < widget.footer.length; i++) ...[
                  if (i > 0) const SizedBox(height: 8),
                  widget.footer[i],
                ],
              ],
            ),
          );

    if (card) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          header,
          Flexible(child: switcher),
          ?actions,
        ],
      );
    }
    return SafeArea(
      child: Column(
        children: [
          header,
          if (widget.orb)
            const Padding(
              padding: EdgeInsets.only(top: 4, bottom: 8),
              child: ExcludeSemantics(child: ReactiveOrb(size: 56)),
            ),
          Expanded(child: switcher),
          if (actions != null)
            DecoratedBox(
              // A soft fade so content scrolling under the actions dims.
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    MfColors.midnight.withValues(alpha: 0),
                    MfColors.midnight.withValues(alpha: .55),
                  ],
                ),
              ),
              child: actions,
            ),
        ],
      ),
    );
  }
}

class _GlassIconButton extends StatelessWidget {
  const _GlassIconButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => MfPressable(
    onTap: onPressed,
    semanticLabel: label,
    pressScale: .92,
    borderRadius: BorderRadius.circular(22),
    builder: (context, s, child) => AnimatedContainer(
      duration: MfMotion.micro,
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: s.hovered ? .14 : .07),
        border: Border.all(
          color: s.focused ? Colors.white : Colors.white.withValues(alpha: .12),
          width: s.focused ? 2 : 1,
        ),
      ),
      alignment: Alignment.center,
      child: child,
    ),
    child: MfIcon(icon, size: 22, color: Colors.white),
  );
}

/// Primary action of a step: the glowing aurora button.
class StepCta extends StatelessWidget {
  const StepCta({
    super.key,
    required this.label,
    required this.onPressed,
    this.loading = false,
  });
  final String label;
  final VoidCallback? onPressed;
  final bool loading;

  @override
  Widget build(BuildContext context) =>
      GlowButton(label: label, onPressed: onPressed, loading: loading);
}

/// Shakes its child gently whenever [trigger] changes to a non-null value
/// (a sign-in error, a rejected form).
class ShakeOnChange extends StatefulWidget {
  const ShakeOnChange({super.key, required this.trigger, required this.child});
  final Object? trigger;
  final Widget child;

  @override
  State<ShakeOnChange> createState() => _ShakeOnChangeState();
}

class _ShakeOnChangeState extends State<ShakeOnChange>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 460),
  );

  @override
  void didUpdateWidget(ShakeOnChange old) {
    super.didUpdateWidget(old);
    if (widget.trigger != null &&
        widget.trigger != old.trigger &&
        !context.reduceMotion) {
      HapticFeedback.heavyImpact();
      _c.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _c,
    builder: (context, child) {
      final v = _c.value;
      final dx = v == 0 || v == 1
          ? 0.0
          : 10 *
                (1 - v) *
                (v * 5 * 2 % 2 < 1 ? 1 : -1) *
                ((v * 10 % 1) - .5).abs() *
                2;
      return Transform.translate(offset: Offset(dx, 0), child: child);
    },
    child: widget.child,
  );
}

/// Four-segment strength meter under a new password. Decorative: the
/// helper text states the rule.
class PasswordMeter extends StatelessWidget {
  const PasswordMeter(this.password, {super.key});
  final String password;

  static int score(String p) {
    if (p.isEmpty) return 0;
    var s = 0;
    if (p.length >= 8) s++;
    if (p.length >= 12) s++;
    if (RegExp(r'[a-z]').hasMatch(p) && RegExp(r'[A-Z]').hasMatch(p)) s++;
    if (RegExp(r'\d').hasMatch(p) && RegExp(r'[^A-Za-z0-9]').hasMatch(p)) s++;
    return s.clamp(1, 4);
  }

  @override
  Widget build(BuildContext context) {
    final s = score(password);
    const colors = [
      Color(0xFFFF929B),
      Color(0xFFF1BE70),
      Color(0xFF69D7F1),
      Color(0xFF70D5A1),
    ];
    return ExcludeSemantics(
      child: Row(
        children: [
          for (var i = 0; i < 4; i++) ...[
            if (i > 0) const SizedBox(width: 4),
            Expanded(
              child: AnimatedContainer(
                duration: context.motion(const Duration(milliseconds: 280)),
                curve: Curves.easeOutCubic,
                height: 4,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2),
                  color: i < s
                      ? colors[s - 1]
                      : Colors.white.withValues(alpha: .1),
                  boxShadow: i < s
                      ? [
                          BoxShadow(
                            color: colors[s - 1].withValues(alpha: .5),
                            blurRadius: 8,
                          ),
                        ]
                      : null,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Eyebrow · H2 title (header) · secondary body.
class StepHeading extends StatelessWidget {
  const StepHeading({
    super.key,
    required this.eye,
    required this.title,
    this.body,
  });
  final String eye;
  final String title;
  final String? body;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          eye.toUpperCase(),
          style: context.type.eyebrow.copyWith(color: c.pri),
        ),
        const SizedBox(height: 8),
        Semantics(header: true, child: Text(title, style: context.type.h2)),
        if (body != null && body!.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(body!, style: context.type.body.copyWith(color: c.tx2)),
        ],
      ],
    );
  }
}

/// Option list: glass cards with an icon, label + note and a mark. The
/// chosen card lights up with the aurora edge and the orb answers.
class StepOptions extends StatelessWidget {
  const StepOptions({
    super.key,
    required this.options,
    required this.selected,
    required this.multi,
    required this.onTap,
    this.icons = true,
  });

  final List<StepOption> options;
  final List<bool> selected;
  final bool multi;

  /// False for answer scales, where the mark alone says it all.
  final bool icons;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      explicitChildNodes: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < options.length; i++) ...[
            if (i > 0) const SizedBox(height: 10),
            MfRise(
              index: i,
              child: GlassOption(
                label: options[i].label,
                note: options[i].note,
                icon: icons ? options[i].icon : null,
                selected: selected[i],
                round: !multi,
                onTap: () {
                  HapticFeedback.selectionClick();
                  pulseOrb(soft: true);
                  onTap(i);
                },
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class GlassOption extends StatelessWidget {
  const GlassOption({
    super.key,
    required this.label,
    this.note,
    this.icon,
    required this.selected,
    required this.round,
    required this.onTap,
  });

  final String label;
  final String? note;
  final IconData? icon;
  final bool selected, round;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final r = BorderRadius.circular(18);
    final dur = context.motion(const Duration(milliseconds: 260));
    return MfPressable(
      onTap: onTap,
      selected: selected,
      semanticLabel: note == null || note!.isEmpty ? label : '$label. $note',
      pressScale: .97,
      borderRadius: r,
      builder: (context, s, child) => AnimatedScale(
        scale: selected ? 1.0 : (s.hovered ? 1.01 : 1),
        duration: dur,
        curve: Curves.easeOutBack,
        child: AnimatedContainer(
          duration: dur,
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.all(1.5),
          decoration: BoxDecoration(
            borderRadius: r,
            gradient: selected
                ? auroraGradient
                : LinearGradient(
                    colors: [
                      Colors.white.withValues(
                        alpha: s.focused ? .9 : (s.hovered ? .22 : .12),
                      ),
                      Colors.white.withValues(
                        alpha: s.focused ? .9 : (s.hovered ? .14 : .06),
                      ),
                    ],
                  ),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: const Color(0xFF8065EF).withValues(alpha: .35),
                      blurRadius: 22,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : null,
          ),
          child: AnimatedContainer(
            duration: dur,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.5),
              color: selected
                  ? const Color(0xFF1B1A3F)
                  : const Color(
                      0xFF121935,
                    ).withValues(alpha: s.hovered ? .82 : .7),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: child,
          ),
        ),
      ),
      child: Row(
        children: [
          if (icon != null) ...[
            AnimatedContainer(
              duration: dur,
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: selected
                    ? Colors.white.withValues(alpha: .14)
                    : c.pri.withValues(alpha: .12),
              ),
              alignment: Alignment.center,
              child: MfIcon(
                icon!,
                size: 22,
                color: selected ? Colors.white : c.pri,
              ),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: context.type.cardTitle),
                if (note != null && note!.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    note!,
                    style: context.type.bodySmall.copyWith(color: c.tx2),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 10),
          StepMark(on: selected, round: round),
        ],
      ),
    );
  }
}

/// Check mark: pops in with a spring when chosen.
class StepMark extends StatelessWidget {
  const StepMark({super.key, required this.on, this.round = false});
  final bool on;
  final bool round;

  @override
  Widget build(BuildContext context) {
    final dur = context.motion(const Duration(milliseconds: 320));
    return ExcludeSemantics(
      child: AnimatedContainer(
        duration: dur,
        curve: Curves.easeOutCubic,
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          gradient: on ? auroraGradient : null,
          borderRadius: BorderRadius.circular(round ? 12 : 8),
          border: on
              ? null
              : Border.all(
                  color: Colors.white.withValues(alpha: .28),
                  width: 1.5,
                ),
        ),
        child: AnimatedScale(
          scale: on ? 1 : 0,
          duration: dur,
          curve: Curves.elasticOut,
          child: const MfIcon(Symbols.check, size: 16, color: Colors.white),
        ),
      ),
    );
  }
}

/// Info cards (.card row g12 p16 with .ico).
class StepItems extends StatelessWidget {
  const StepItems({super.key, required this.items, this.trailing});
  final List<StepItem> items;

  /// Optional trailing widget per item.
  final Widget? Function(int index)? trailing;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < items.length; i++) ...[
          if (i > 0) const SizedBox(height: 12),
          GlassPanel(
            radius: 18,
            blur: 0,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                MfIconTile(items[i].icon),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(items[i].title, style: context.type.cardTitle),
                      const SizedBox(height: 2),
                      Text(
                        items[i].body,
                        style: context.type.bodySmall.copyWith(color: c.tx2),
                      ),
                    ],
                  ),
                ),
                if (trailing?.call(i) case final t?) ...[
                  const SizedBox(width: 8),
                  t,
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// "Why we ask" note (.card.soft with a lock).
class WhyCard extends StatelessWidget {
  const WhyCard(this.text, {super.key, this.icon = Symbols.lock});
  final String text;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return GlassPanel(
      radius: 18,
      blur: 0,
      fill: .09,
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MfIcon(icon, size: 20, color: c.pri),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: context.type.bodySmall)),
        ],
      ),
    );
  }
}

/// Small secondary text link with a 44 px target (discreet entry points).
class QuietLink extends StatelessWidget {
  const QuietLink(
    this.text, {
    super.key,
    required this.onTap,
    this.emphasis = false,
  });
  final String text;
  final VoidCallback onTap;

  /// Brand colour instead of muted grey, for the link most people need.
  final bool emphasis;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MfPressable(
      onTap: onTap,
      pressScale: 1,
      semanticLabel: text,
      borderRadius: BorderRadius.circular(MfRadius.dense),
      builder: (context, s, child) => AnimatedContainer(
        duration: MfMotion.micro,
        constraints: const BoxConstraints(minHeight: 40),
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: s.hovered ? c.sf2 : c.sf2.withValues(alpha: 0),
          borderRadius: BorderRadius.circular(MfRadius.dense),
        ),
        alignment: Alignment.center,
        child: child,
      ),
      child: Text(
        text,
        style: context.type.bodySmall.copyWith(
          color: emphasis ? c.pri : c.tx.withValues(alpha: .72),
          fontWeight: emphasis ? FontWeight.w600 : FontWeight.w500,
        ),
      ),
    );
  }
}

/// The orb wrapped in a halo ring (.halo) — completion moment.
class HaloOrb extends StatelessWidget {
  const HaloOrb({super.key, this.size = 132});
  final double size;

  @override
  Widget build(BuildContext context) =>
      ExcludeSemantics(child: BloomOrb(size: size));
}
