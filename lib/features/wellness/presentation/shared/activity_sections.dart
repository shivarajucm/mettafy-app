import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/i18n/i18n.dart';
import '../../../../app/router/routes.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/routine_repository.dart';
import '../../data/wellness_catalog.dart';
import '../../data/wellness_state.dart';
import 'wellness_cards.dart';
import 'wellness_states.dart';

/// Eyebrow over a session title: "Yoga · Evening" when it is in today's
/// routine, otherwise "Yoga · 15 min".
String activityEyebrow(WidgetRef ref, Activity a) {
  final slot = ref
      .watch(todayRoutineProvider)
      .where((r) => r.activity.id == a.id)
      .map((r) => r.slot.label)
      .firstOrNull;
  return l10n.wellEyebrow(
    a.category.label,
    slot ?? l10n.wellMinutesShort(a.minutes),
  );
}

/// The body sections shared by phone and web detail: what it is, why it is
/// suggested, what you need, the steps, comfort and safety.
List<Widget> activityBodySections(BuildContext context, Activity a) => [
  Text(
    a.description.isEmpty ? a.meta : a.description,
    style: context.type.body,
  ),
  if (a.reason != null) SuggestedBecause(a.reason!),
  DetailSection(title: context.l10n.wellYouWillNeed, body: needsFor(a)),
  if (a.steps.isNotEmpty)
    DetailSection(
      title: a.category == ActivityCategory.yoga
          ? context.l10n.wellThePoses
          : context.l10n.wellWhatHappens,
      child: StepsList(a.steps),
    ),
  DetailSection(title: context.l10n.wellComfortSafety, body: safetyFor(a)),
];

/// Saved toggle used on the detail cover.
class SaveActivityButton extends ConsumerWidget {
  const SaveActivityButton(this.activity, {super.key, this.onImage = true});
  final Activity activity;
  final bool onImage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final saved = ref.watch(savedActivitiesProvider).contains(activity.id);
    return MfIconButton(
      icon: Symbols.bookmark,
      fill: saved,
      label: saved
          ? context.l10n.wellRemoveFromSaved
          : context.l10n.wellSaveForLater,
      variant: onImage
          ? MfIconButtonVariant.glass
          : MfIconButtonVariant.surface,
      onPressed: () {
        final now = ref
            .read(savedActivitiesProvider.notifier)
            .toggle(activity.id);
        showMfToast(
          context,
          now
              ? context.l10n.wellSavedForLater
              : context.l10n.wellRemovedFromSaved,
          icon: Symbols.bookmark,
        );
      },
    );
  }
}

/// Index of the activity in today's routine, or null.
int? routineIndexOf(WidgetRef ref, String id) {
  final items = ref.watch(todayRoutineProvider);
  for (var i = 0; i < items.length; i++) {
    if (items[i].activity.id == id) return i;
  }
  return null;
}

/// While a practice isn't known yet: skeleton while loading, "not
/// available" for an unknown or withdrawn id, otherwise an error with retry.
class ActivityLoadFallback extends ConsumerWidget {
  const ActivityLoadFallback(this.id, {super.key});
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final d = ref.watch(activityDetailProvider(id));
    final e = d.error;
    if (d.hasError) {
      if (e is ApiException && e.notFound) return const ActivityNotFound();
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: WellnessLoadError(
              error: e,
              title: context.l10n.wellLoadPracticeFailed,
              onRetry: () => ref.invalidate(activityDetailProvider(id)),
            ),
          ),
        ),
      );
    }
    return const Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MfSkeleton(height: 240, radius: 24),
          SizedBox(height: 20),
          WellnessLoadingList(count: 2),
        ],
      ),
    );
  }
}

/// Shown for an unknown or withdrawn activity id.
class ActivityNotFound extends StatelessWidget {
  const ActivityNotFound({super.key});

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: MfEmptyState(
          icon: Symbols.self_improvement,
          title: context.l10n.wellPracticeUnavailable,
          body: context.l10n.wellPracticeUnavailableBody,
          action: context.l10n.wellOpenLibrary,
          onAction: () => context.go(Routes.library),
        ),
      ),
    ),
  );
}
