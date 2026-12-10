import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'admin_providers.dart';
import 'assessment_admin_api.dart';

/// Riverpod state for the "Assessments" admin workspace (pathways, media
/// library, collections, reviewers, licensing register, analytics). Every
/// list comes from `/assessment/admin`; nothing here is sample data.

NotifierProvider<AdminValue<T>, T> _value<T>(T initial) =>
    NotifierProvider<AdminValue<T>, T>(() => AdminValue<T>(initial));

/// Selected tab of the workspace (0 = Instruments).
final assessmentTabProvider = _value<int>(0);

// ── Pathways ────────────────────────────────────────────────────────────────
final adminPathwaysProvider = FutureProvider<PathwayList>(
  (ref) => ref.watch(assessmentAdminApiProvider).pathways(),
);
final pathwaySelectedProvider = _value<String?>(null);
final pathwayStatusFilterProvider = _value<String?>(null);

final visiblePathwaysProvider = Provider<List<AdminPathway>>((ref) {
  final f = ref.watch(pathwayStatusFilterProvider);
  final all = ref.watch(adminPathwaysProvider).value?.items ?? const [];
  return [
    for (final p in all)
      if (f == null || p.status == f) p,
  ];
});

// ── Media library ───────────────────────────────────────────────────────────
final mediaCategoryProvider = _value<String?>(null);
final mediaStatusProvider = _value<String?>(null);
final mediaSelectedProvider = _value<String?>(null);

final adminMediaProvider = FutureProvider<MediaList>(
  (ref) => ref
      .watch(assessmentAdminApiProvider)
      .media(
        category: ref.watch(mediaCategoryProvider),
        status: ref.watch(mediaStatusProvider),
      ),
);

final mediaAssetProvider = FutureProvider.family<MediaAsset, String>(
  (ref, id) => ref.watch(assessmentAdminApiProvider).asset(id),
);

final mediaUsageProvider = FutureProvider.family<MediaUsage, String>(
  (ref, id) => ref.watch(assessmentAdminApiProvider).usage(id),
);

// ── Collections, reviewers, register, analytics ─────────────────────────────
final adminCollectionsProvider = FutureProvider<List<MediaCollection>>(
  (ref) => ref.watch(assessmentAdminApiProvider).collections(),
);

final adminReviewersProvider = FutureProvider<List<ClinicalReviewer>>(
  (ref) => ref.watch(assessmentAdminApiProvider).reviewers(),
);

final licensingRegisterProvider = FutureProvider<LicensingRegister>(
  (ref) => ref.watch(assessmentAdminApiProvider).register(),
);

final assessmentAnalyticsDaysProvider = _value<int>(30);

final assessmentAnalyticsProvider = FutureProvider<AssessmentAnalytics>(
  (ref) => ref
      .watch(assessmentAdminApiProvider)
      .analytics(ref.watch(assessmentAnalyticsDaysProvider)),
);
