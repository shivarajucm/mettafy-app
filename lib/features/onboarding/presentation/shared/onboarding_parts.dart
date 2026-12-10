import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/onboarding_steps.dart';
import '../../../../core/i18n/i18n.dart';

/// Phone page of one onboarding step (.ph > .pt / .pb / .pf):
/// back · "Step N of 20" with one progress bar · optional Skip, then the
/// scrolling body and a pinned footer for the actions.
class OnboardingFrame extends StatelessWidget {
  const OnboardingFrame({
    super.key,
    this.step,
    this.title,
    this.onBack,
    this.onSkip,
    required this.children,
    this.footer = const [],
    this.contentKey,
  });

  /// Board step number. Null hides the progress (professional sign-in).
  final int? step;

  /// Shown in the top bar when there is no step progress.
  final String? title;

  /// Null hides the back arrow (nothing to go back to).
  final VoidCallback? onBack;
  final VoidCallback? onSkip;
  final List<Widget> children;
  final List<Widget> footer;

  /// Changing this cross-fades the body (step change).
  final Object? contentKey;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final label = step == null ? null : l.onbStepOf(step!, kOnboardingSteps);

    final header = Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 12, 8),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 44),
        child: Row(
          children: [
            if (onBack != null)
              MfIconButton(
                icon: Symbols.arrow_back,
                label: l.onbBack,
                onPressed: onBack,
              )
            else
              const SizedBox(width: 44),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: label == null
                    ? Semantics(
                        header: true,
                        child: Text(
                          title ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.type.section,
                        ),
                      )
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            label,
                            style: context.type.caption
                                .copyWith(color: c.tx2)
                                .tabular,
                          ),
                          const SizedBox(height: 6),
                          MfProgressBar(
                            value: step! / kOnboardingSteps,
                            label: label,
                          ),
                        ],
                      ),
              ),
            ),
            if (onSkip != null)
              MfButton.ghost(label: l.onbSkip, onPressed: onSkip)
            else
              const SizedBox(width: 8),
          ],
        ),
      ),
    );

    final body = SingleChildScrollView(
      key: ValueKey(contentKey),
      padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) const SizedBox(height: 20),
            MfRise(index: i, child: children[i]),
          ],
        ],
      ),
    );

    return Material(
      color: c.bg,
      child: SafeArea(
        child: Column(
          children: [
            header,
            Expanded(
              child: AnimatedSwitcher(
                duration: context.motion(MfMotion.screen),
                switchInCurve: MfMotion.enter,
                switchOutCurve: MfMotion.exit,
                layoutBuilder: (current, previous) => Stack(
                  fit: StackFit.expand,
                  children: [...previous, ?current],
                ),
                child: body,
              ),
            ),
            if (footer.isNotEmpty)
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var i = 0; i < footer.length; i++) ...[
                      if (i > 0) const SizedBox(height: 8),
                      footer[i],
                    ],
                  ],
                ),
              ),
          ],
        ),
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

/// Option list (.opt): primary icon, label + note, check mark on the right.
/// Multi choice marks are rounded squares, single choice marks are circles.
class StepOptions extends StatelessWidget {
  const StepOptions({
    super.key,
    required this.options,
    required this.selected,
    required this.multi,
    required this.onTap,
  });

  final List<StepOption> options;
  final List<bool> selected;
  final bool multi;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Semantics(
      container: true,
      explicitChildNodes: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < options.length; i++) ...[
            if (i > 0) const SizedBox(height: 8),
            MfOption(
              label: options[i].label,
              description: options[i].note,
              selected: selected[i],
              onTap: () => onTap(i),
              leading: MfIcon(options[i].icon, size: 24, color: c.pri),
              mark: MfOptionMark.none,
              trailing: StepMark(on: selected[i], round: !multi),
            ),
          ],
        ],
      ),
    );
  }
}

/// Check mark (.cb): 22 px, radius 7 (multi) or round (single).
class StepMark extends StatelessWidget {
  const StepMark({super.key, required this.on, this.round = false});
  final bool on;
  final bool round;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return ExcludeSemantics(
      child: AnimatedContainer(
        duration: context.motion(const Duration(milliseconds: 160)),
        curve: MfMotion.standard,
        width: 22,
        height: 22,
        decoration: BoxDecoration(
          color: on ? c.pri : c.sf,
          borderRadius: BorderRadius.circular(round ? 11 : 7),
          border: Border.all(color: on ? c.pri : c.bd2, width: 1.5),
        ),
        child: AnimatedOpacity(
          opacity: on ? 1 : 0,
          duration: context.motion(MfMotion.micro),
          child: MfIcon(Symbols.check, size: 16, color: c.onpri),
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
          MfCard(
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
    return MfCard(
      variant: MfCardVariant.soft,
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
  Widget build(BuildContext context) => ExcludeSemantics(
    child: MfOrb(size: size, state: MfOrbState.speaking),
  );
}
