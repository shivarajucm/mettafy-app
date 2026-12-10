import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/api/api_client.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/care_repository.dart';

/// Skeleton while care data first loads, an error banner with retry when
/// it can't be fetched, or null when there is data to show.
Widget? careLoadView({
  required bool loading,
  Object? error,
  required VoidCallback onRetry,
  int skeletons = 3,
}) {
  if (error != null) {
    final offline = error is ApiException && error.offline;
    return MfErrorBanner(
      title: offline ? l10n.careOfflineTitle : l10n.careLoadFailedTitle,
      body: error is ApiException ? error.message : l10n.careCheckConnection,
      onRetry: onRetry,
    );
  }
  if (loading) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < skeletons; i++) ...[
          const MfSkeletonCard(lines: 3),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
  return null;
}

/// For the professional list.
Widget? careProsLoadView(WidgetRef ref) {
  final v = ref.watch(careProsProvider);
  return careLoadView(
    loading: v.isLoading && !v.hasValue,
    error: v.hasValue ? null : v.error,
    onRetry: () => ref.invalidate(careProsProvider),
  );
}

/// For the appointments list.
Widget? careAppointmentsLoadView(WidgetRef ref, {int skeletons = 2}) {
  final s = ref.watch(careAppointmentsLoadProvider);
  final hasData = ref.watch(careAppointmentsProvider).isNotEmpty;
  return careLoadView(
    loading: s.loading && !hasData,
    error: hasData ? null : s.error,
    skeletons: skeletons,
    onRetry: () => ref.read(careAppointmentsProvider.notifier).refresh(),
  );
}

/// Shown by full-screen appointment pages while the list loads, or when
/// the id is unknown.
class CareAppointmentMissing extends ConsumerWidget {
  const CareAppointmentMissing({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final view = careAppointmentsLoadView(ref, skeletons: 1);
    return Material(
      color: context.mf.bg,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              view ??
                  MfEmptyState(
                    icon: Symbols.event_busy,
                    title: context.l10n.careAppointmentMissingTitle,
                    body: context.l10n.careAppointmentMissingBody,
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
