import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/i18n/i18n.dart';
import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/wellness_catalog.dart';
import 'wellness_cards.dart';
import '../../data/wellness_api.dart';

/// Breath gradient hero: the one-minute reset, one tap away.
class BreathingHero extends ConsumerWidget {
  const BreathingHero({super.key, this.wide = false});
  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final soft = Colors.white.withValues(alpha: .88);
    final l = context.l10n;
    return MfArtPanel(
      art: MfArt.breath,
      image: bannerImage(ref, 'hero-breathing'),
      imageShade: .1,
      imageScrim: MfImageScrim.left,
      radius: 24,
      padding: EdgeInsets.all(wide ? 32 : 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l.wellOneMinute.toUpperCase(),
            style: context.type.eyebrow.copyWith(color: soft),
          ),
          const SizedBox(height: 6),
          Text(
            l.wellPauseAnywhere,
            style: (wide ? context.type.h2 : context.type.h3).copyWith(
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l.wellSixBreaths,
            style: context.type.bodySmall.copyWith(color: soft),
          ),
          const SizedBox(height: 16),
          MfButton(
            label: l.wellStartOneMinuteReset,
            icon: Symbols.play_arrow,
            variant: MfButtonVariant.onImage,
            onPressed: () =>
                context.push(Routes.breathingSession(oneMinuteResetId)),
          ),
        ],
      ),
    );
  }
}

/// A breathing exercise: rhythm, length, description and Start.
class BreathingExerciseCard extends StatelessWidget {
  const BreathingExerciseCard(this.activity, {super.key});
  final Activity activity;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final p = breathPatternFor(activity.id);
    final l = context.l10n;
    return MfCard(
      onTap: () => context.push(Routes.activity(activity.id)),
      semanticLabel: l.wellBreathCardSemantic(
        activity.title,
        p.label,
        activity.minutes,
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              ActivityThumb(activity, size: 56, radius: 14),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(activity.title, style: context.type.cardTitle),
                    const SizedBox(height: 2),
                    Text(
                      l.wellPatternMinutes(p.label, activity.minutes),
                      style: context.type.caption
                          .copyWith(color: c.tx2)
                          .tabular,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            activity.description,
            style: context.type.bodySmall.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 12),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: MfButton.soft(
              label: l.wellStart,
              icon: Symbols.play_arrow,
              size: MfButtonSize.dense,
              semanticLabel: l.wellStartNamed(activity.title),
              onPressed: () =>
                  context.push(Routes.breathingSession(activity.id)),
            ),
          ),
        ],
      ),
    );
  }
}

/// Gentle by design: no holding, stop if dizzy (blueprint §5.2).
class BreathingSafetyNote extends StatelessWidget {
  const BreathingSafetyNote({super.key});

  @override
  Widget build(BuildContext context) => MfBanner(
    icon: Symbols.health_and_safety,
    tone: MfTone.info,
    title: context.l10n.wellGentleByDesign,
    body: context.l10n.wellGentleByDesignBody,
  );
}

/// For people who would rather not focus on the breath.
class EyesOpenAlternative extends ConsumerWidget {
  const EyesOpenAlternative({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final grounding = ref.watch(catalogActivityProvider(groundingId));
    return MfCard(
      variant: MfCardVariant.soft,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(
              context.l10n.wellPreferNotBreath,
              style: context.type.section,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            context.l10n.wellPreferNotBreathBody,
            style: context.type.bodySmall.copyWith(color: c.tx2),
          ),
          if (grounding != null) ...[
            const SizedBox(height: 12),
            ActivityRowCard(grounding),
          ],
        ],
      ),
    );
  }
}
