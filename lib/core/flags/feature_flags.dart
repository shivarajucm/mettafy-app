import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../app/router/routes.dart';
import '../../shared/widgets/widgets.dart';
import '../api/api_providers.dart';
import '../i18n/i18n.dart';
import '../session/app_session.dart';

/// Features an administrator can pause (admin → Settings → Features).
enum Feature {
  companion,
  capture,
  booking,
  videoCalls;

  /// The key in `/admin/flags/public`.
  String get key => this == videoCalls ? 'video_calls' : name;
}

/// Which features are on. Read from `GET /admin/flags/public` after sign-in.
/// Everything stays on when the flags can't be read: pausing is an operational
/// switch, never a reason to lock someone out of the app.
class FeatureFlags {
  const FeatureFlags([this.off = const {}]);

  final Set<Feature> off;

  bool isOn(Feature f) => !off.contains(f);

  factory FeatureFlags.fromJson(Map<String, dynamic> j) => FeatureFlags({
    for (final f in Feature.values)
      if (j[f.key] == false) f,
  });
}

class FeatureFlagsNotifier extends Notifier<FeatureFlags> {
  @override
  FeatureFlags build() {
    final signedIn = ref.watch(sessionProvider.select((s) => s.signedIn));
    if (signedIn) Future.microtask(refresh);
    return const FeatureFlags();
  }

  Future<void> refresh() async {
    try {
      final j = await ref.read(apiClientProvider).get('/admin/flags/public');
      if (j is Map<String, dynamic>) state = FeatureFlags.fromJson(j);
    } catch (_) {
      // Keep the last known flags.
    }
  }
}

final featureFlagsProvider =
    NotifierProvider<FeatureFlagsNotifier, FeatureFlags>(
      FeatureFlagsNotifier.new,
    );

/// Shows [child] when [feature] is on, otherwise a calm "paused" message that
/// always points to crisis help.
class FeatureGate extends ConsumerWidget {
  const FeatureGate({super.key, required this.feature, required this.child});

  final Feature feature;
  final Widget child;

  static (String, String) _copy(L10n l, Feature f) => switch (f) {
    Feature.companion => (
      l.flagCompanionPausedTitle,
      l.flagCompanionPausedBody,
    ),
    Feature.capture => (l.flagCapturePausedTitle, l.flagCapturePausedBody),
    Feature.videoCalls => (
      l.flagVideoCallsPausedTitle,
      l.flagVideoCallsPausedBody,
    ),
    Feature.booking => (l.flagBookingPausedTitle, l.flagBookingPausedBody),
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(featureFlagsProvider).isOn(feature)) return child;
    final l = context.l10n;
    final (title, body) = _copy(l, feature);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: MfEmptyState(
                icon: Symbols.pause_circle,
                title: title,
                body: l.flagPausedBody(body),
                action: l.commonGetHelpNow,
                onAction: () => context.go(Routes.crisis),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
