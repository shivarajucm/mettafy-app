import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/i18n/i18n.dart';
import '../../../../core/api/api_client.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/routine_repository.dart';
import '../../data/wellness_catalog.dart';

/// Skeleton rows shown while wellness content loads.
class WellnessLoadingList extends StatelessWidget {
  const WellnessLoadingList({super.key, this.count = 3, this.lines = 2});
  final int count;
  final int lines;

  @override
  Widget build(BuildContext context) => Semantics(
    label: context.l10n.wellLoading,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < count; i++) ...[
          if (i > 0) const SizedBox(height: 12),
          MfSkeletonCard(lines: lines),
        ],
      ],
    ),
  );
}

/// Error banner with retry; offline wording when there is no connection.
class WellnessLoadError extends StatelessWidget {
  const WellnessLoadError({
    super.key,
    required this.error,
    required this.onRetry,
    this.title,
  });
  final Object? error;
  final VoidCallback onRetry;

  /// Defaults to a generic "could not load" title.
  final String? title;

  @override
  Widget build(BuildContext context) {
    final e = error;
    final offline = e is ApiException && e.offline;
    return MfErrorBanner(
      title: offline
          ? context.l10n.wellOffline
          : title ?? context.l10n.wellLoadFailed,
      body: e is ApiException ? e.message : context.l10n.wellCheckConnection,
      icon: offline ? Symbols.cloud_off : Symbols.error,
      onRetry: onRetry,
    );
  }
}

/// What to show when today's routine has no items: the skeleton while it
/// loads, an error with retry, or the designed [empty] state.
class RoutineLoadState extends ConsumerWidget {
  const RoutineLoadState({super.key, required this.empty, this.count = 3});
  final Widget empty;
  final int count;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(routineStatusProvider);
    if (s.loading) return WellnessLoadingList(count: count, lines: 1);
    if (s.error != null) {
      return WellnessLoadError(
        error: s.error,
        title: context.l10n.wellLoadRoutineFailed,
        onRetry: () => ref.read(todayRoutineProvider.notifier).refresh(),
      );
    }
    return empty;
  }
}

/// Toasts a routine change that couldn't be saved (it has been undone).
class RoutineFailureToaster extends ConsumerWidget {
  const RoutineFailureToaster({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(routineStatusProvider, (prev, next) {
      if (next.failures > (prev?.failures ?? 0) && next.failure != null) {
        showMfToast(context, next.failure!, icon: Symbols.error);
      }
    });
    return child;
  }
}

/// Stand-in for a list drawn from the catalogue while it loads or if it
/// can't load; nothing at all once it has loaded (an empty list is fine).
class CatalogLoadState extends ConsumerWidget {
  const CatalogLoadState({super.key, this.count = 2});
  final int count;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = ref.watch(wellnessCatalogAsyncProvider);
    if (c.hasValue) return const SizedBox.shrink();
    if (c.hasError) {
      return WellnessLoadError(
        error: c.error,
        title: context.l10n.wellLoadPracticesFailed,
        onRetry: () => ref.invalidate(wellnessCatalogAsyncProvider),
      );
    }
    return WellnessLoadingList(count: count, lines: 1);
  }
}
