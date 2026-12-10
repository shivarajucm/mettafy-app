import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/i18n/i18n.dart';
import '../../../core/session/app_session.dart';
import '../../../shared/models/models.dart';
import 'wellness_api.dart';

/// The reviewed practice catalogue from `/wellness/activities` (only
/// published content is ever served). Everything here is read through
/// providers so screens stay unaware of the API.

/// Explore chips (MOB / Wellness / Explore). Tags are content metadata, not
/// clinical labels.
const exploreTags = [
  'Beginner',
  'Gentle',
  'Chair',
  'Restorative',
  'Mobility',
  'Morning',
  'Evening',
];

bool activityHasTag(Activity a, String tag) => switch (tag) {
  'Beginner' => a.level == 'Beginner',
  'Chair' => a.chairFriendly,
  _ => ActivityExtras.of(a.id)?.tags.contains(tag) ?? false,
};

/// Shown label for an [exploreTags] value (the value itself is content
/// metadata and stays in English).
String exploreTagLabel(String tag) => switch (tag) {
  'Beginner' => l10n.wellTagBeginner,
  'Gentle' => l10n.wellTagGentle,
  'Chair' => l10n.wellTagChair,
  'Restorative' => l10n.wellTagRestorative,
  'Mobility' => l10n.wellTagMobility,
  'Morning' => l10n.wellTagMorning,
  'Evening' => l10n.wellTagEvening,
  _ => tag,
};

/// Slug of the wind-down checklist, which lives on the Sleep page.
const windDownChecklistId = 'wind-down-checklist';

/// The one-minute breathing reset (Breathing hero).
const oneMinuteResetId = 'one-minute-reset';

/// The evening body scan (wind-down's last step).
const bodyScanId = 'body-scan-sleep';

/// Eyes-open grounding, offered whenever breath focus doesn't suit.
const groundingId = 'five-senses';

/// One step of a guided session: a pose (video) or a stage (audio).
class SessionStage {
  const SessionStage(this.title, this.line);
  final String title;
  final String line;
}

/// Stages for the player: the reviewed stages, else the steps, else one
/// stage built from the description.
List<SessionStage> stagesFor(Activity a) {
  final s = ActivityExtras.of(a.id)?.stages ?? const [];
  if (s.isNotEmpty) return [for (final x in s) SessionStage(x.title, x.line)];
  if (a.steps.isNotEmpty) {
    return [for (final t in a.steps) SessionStage(t, l10n.wellStageOwnPace(t))];
  }
  return [SessionStage(a.title, a.description)];
}

/// Breathing rhythm in seconds. No retention by default (blueprint §5.2).
class BreathPattern {
  const BreathPattern(this.inhale, this.exhale);
  final int inhale;
  final int exhale;
  String get label => l10n.wellBreathPattern(inhale, exhale);
}

BreathPattern breathPatternFor(String id) {
  final x = ActivityExtras.of(id);
  if (x?.inhale != null && x?.exhale != null) {
    return BreathPattern(x!.inhale!, x.exhale!);
  }
  return const BreathPattern(4, 6);
}

String needsFor(Activity a) =>
    ActivityExtras.of(a.id)?.needs ??
    switch (a.category) {
      ActivityCategory.yoga => l10n.wellNeedsYoga,
      ActivityCategory.meditation ||
      ActivityCategory.sleep => l10n.wellNeedsMeditation,
      ActivityCategory.breathing => l10n.wellNeedsBreathing,
      ActivityCategory.reflection => l10n.wellNeedsReflection,
      _ => l10n.wellNeedsOther,
    };

/// Safety wording per category. Never implies the practice treats anything.
String safetyFor(Activity a) {
  final lead = switch (a.category) {
    ActivityCategory.yoga => l10n.wellSafetyYoga,
    ActivityCategory.breathing => l10n.wellSafetyBreathing,
    ActivityCategory.meditation => l10n.wellSafetyMeditation,
    ActivityCategory.sleep => l10n.wellSafetySleep,
    _ => l10n.wellSafetyOther,
  };
  return l10n.wellSafetyFull(lead, a.stopIf);
}

// ── Providers ──────────────────────────────────────────────────────────────

/// The whole published catalogue (loading / error / data). Reloads when a
/// different person signs in.
final wellnessCatalogAsyncProvider = FutureProvider<List<Activity>>((ref) {
  ref.watch(sessionProvider.select((s) => s.userId));
  return ref.watch(wellnessApiProvider).activities();
});

/// The catalogue as a plain list (empty while loading). Lists that need a
/// loading or error state watch [wellnessCatalogAsyncProvider] as well.
final wellnessCatalogProvider = Provider<List<Activity>>(
  (ref) => ref.watch(wellnessCatalogAsyncProvider).value ?? const [],
);

/// Practices this person said felt uncomfortable or made things worse.
/// They stay findable in the library but are never suggested.
final serverSuppressedProvider = Provider<Set<String>>(
  (ref) => {
    for (final a in ref.watch(wellnessCatalogProvider))
      if (ActivityExtras.of(a.id)?.suppressed ?? false) a.id,
  },
);

/// Full detail for one practice: stages, alternatives, saved state.
final activityDetailProvider = FutureProvider.family<ActivityDetail, String>((
  ref,
  id,
) {
  ref.watch(sessionProvider.select((s) => s.userId));
  return ref.watch(wellnessApiProvider).activity(id);
});

/// Null while unknown (not in the catalogue and no detail yet).
final activityOrNullProvider = Provider.family<Activity?, String>((ref, id) {
  final d = ref.watch(activityDetailProvider(id)).value;
  if (d != null) return d.activity;
  for (final a in ref.watch(wellnessCatalogProvider)) {
    if (a.id == id) return a;
  }
  return null;
});

/// Players only open once the activity has loaded; this placeholder is a
/// last resort so nothing dead-ends.
final activityProvider = Provider.family<Activity, String>(
  (ref, id) =>
      ref.watch(activityOrNullProvider(id)) ??
      Activity(
        id: id,
        title: l10n.wellPracticeFallback,
        category: ActivityCategory.meditation,
        minutes: 5,
        art: MfArt.meditation,
        icon: Symbols.self_improvement,
      ),
);

/// Eyes-open, chair-based or shorter options for "Not today?" and detail:
/// the reviewed alternatives, never anything this person asked us to stop
/// suggesting.
final alternativesProvider = Provider.family<List<Activity>, String>((ref, id) {
  final hidden = ref.watch(serverSuppressedProvider);
  final detail = ref.watch(activityDetailProvider(id)).value;
  if (detail != null) {
    return [
      for (final a in detail.alternatives)
        if (!hidden.contains(a.id)) a,
    ];
  }
  final all = ref.watch(wellnessCatalogProvider);
  final self = ref.watch(activityOrNullProvider(id));
  if (self == null) return const [];
  final byId = {for (final a in all) a.id: a};
  final listed = [
    for (final x in self.alternatives)
      if (byId[x] != null && !hidden.contains(x)) byId[x]!,
  ];
  if (listed.isNotEmpty) return listed;
  final same =
      all
          .where(
            (a) =>
                a.id != id &&
                !hidden.contains(a.id) &&
                a.category == self.category &&
                a.minutes <= self.minutes,
          )
          .toList()
        ..sort(
          (a, b) => (b.eyesOpen || b.chairFriendly ? 1 : 0).compareTo(
            a.eyesOpen || a.chairFriendly ? 1 : 0,
          ),
        );
  return same.take(2).toList();
});

/// Breathing exercises listed on the Breathing screen.
final breathingExercisesProvider = Provider<List<Activity>>(
  (ref) =>
      ref
          .watch(wellnessCatalogProvider)
          .where((a) => a.category == ActivityCategory.breathing)
          .toList()
        ..sort((a, b) => a.minutes.compareTo(b.minutes)),
);

/// Looks one practice up in the loaded catalogue.
final catalogActivityProvider = Provider.family<Activity?, String>((ref, id) {
  for (final a in ref.watch(wellnessCatalogProvider)) {
    if (a.id == id) return a;
  }
  return null;
});
