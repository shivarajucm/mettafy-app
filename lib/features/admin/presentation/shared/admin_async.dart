import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/api/api_client.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/admin_models.dart';
import '../../data/admin_providers.dart';
import 'admin_layout.dart';

/// Loading → skeleton rows; error → [MfErrorBanner] with retry (offline
/// wording when there is no connection); data → [data]. A refresh keeps the
/// previous data on screen.
class AdminAsync<T> extends StatelessWidget {
  const AdminAsync({
    super.key,
    required this.value,
    required this.data,
    required this.onRetry,
    this.skeletonRows = 5,
    this.title = 'We could not load this',
  });

  final AsyncValue<T> value;
  final Widget Function(T data) data;
  final VoidCallback onRetry;
  final int skeletonRows;
  final String title;

  @override
  Widget build(BuildContext context) => value.when(
    data: data,
    loading: () => AdminSkeleton(rows: skeletonRows),
    error: (e, _) => AdminErrorBanner(error: e, onRetry: onRetry, title: title),
  );
}

class AdminErrorBanner extends StatelessWidget {
  const AdminErrorBanner({
    super.key,
    required this.error,
    required this.onRetry,
    this.title = 'We could not load this',
  });

  final Object error;
  final VoidCallback onRetry;
  final String title;

  @override
  Widget build(BuildContext context) {
    final e = error;
    final offline = e is ApiException && e.offline;
    return MfErrorBanner(
      title: offline ? 'You’re offline' : title,
      body: e is ApiException
          ? e.message
          : 'Something went wrong. Try again in a moment.',
      icon: offline ? Symbols.cloud_off : Symbols.error,
      onRetry: onRetry,
    );
  }
}

/// Skeleton for a table or panel while it loads.
class AdminSkeleton extends StatelessWidget {
  const AdminSkeleton({super.key, this.rows = 5});
  final int rows;

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Loading',
    child: MfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < rows; i++) ...[
            if (i > 0) const SizedBox(height: 18),
            Row(
              children: [
                const MfSkeleton(width: 36, height: 36, radius: 10),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MfSkeleton(width: i.isEven ? 220 : 160, height: 12),
                      const SizedBox(height: 8),
                      const MfSkeleton(width: 120, height: 10),
                    ],
                  ),
                ),
                const MfSkeleton(width: 72, height: 20, radius: 999),
              ],
            ),
          ],
        ],
      ),
    ),
  );
}

/// Runs an admin write with a toast for the result. Returns true on success.
Future<bool> runAdminAction(
  BuildContext context,
  Future<void> Function() action, {
  required String done,
  IconData icon = Symbols.task_alt,
}) async {
  try {
    await action();
    if (context.mounted) showMfToast(context, done, icon: icon);
    return true;
  } on ApiException catch (e) {
    if (context.mounted) showMfToast(context, e.message, icon: Symbols.error);
    return false;
  } catch (_) {
    if (context.mounted) {
      showMfToast(
        context,
        'Something went wrong. Try again in a moment.',
        icon: Symbols.error,
      );
    }
    return false;
  }
}

/// A reason option for [pickAdminReason].
typedef AdminReasonChoice = ({String key, String label});

/// Confirm dialog with a required reason category (never free text).
/// Returns the chosen key, or null when cancelled.
Future<String?> pickAdminReason(
  BuildContext context, {
  required String title,
  required String body,
  required List<AdminReasonChoice> options,
  required String confirm,
  bool destructive = false,
}) {
  return showMfModal<String>(
    context,
    maxWidth: 460,
    builder: (ctx) => _ReasonPicker(
      title: title,
      body: body,
      options: options,
      confirm: confirm,
      destructive: destructive,
    ),
  );
}

class _ReasonPicker extends StatefulWidget {
  const _ReasonPicker({
    required this.title,
    required this.body,
    required this.options,
    required this.confirm,
    required this.destructive,
  });

  final String title;
  final String body;
  final List<AdminReasonChoice> options;
  final String confirm;
  final bool destructive;

  @override
  State<_ReasonPicker> createState() => _ReasonPickerState();
}

class _ReasonPickerState extends State<_ReasonPicker> {
  String? _key;

  @override
  Widget build(BuildContext context) {
    final t = context.type;
    final c = context.mf;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(widget.title, style: t.section),
        const SizedBox(height: 8),
        Text(widget.body, style: t.bodySmall.copyWith(color: c.tx2)),
        const SizedBox(height: 16),
        const AdminLabel('Reason'),
        const SizedBox(height: 4),
        for (final o in widget.options)
          AdminRadioLine(
            label: o.label,
            selected: _key == o.key,
            onTap: () => setState(() => _key = o.key),
          ),
        const SizedBox(height: 8),
        const AdminFootnote(
          'The reason is recorded in the audit log with your name.',
          icon: Symbols.history,
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: MfButton.secondary(
                label: 'Cancel',
                onPressed: () => Navigator.pop(context),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: MfButton(
                label: widget.confirm,
                variant: widget.destructive
                    ? MfButtonVariant.danger
                    : MfButtonVariant.primary,
                onPressed: _key == null
                    ? null
                    : () => Navigator.pop(context, _key),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Reason options from the API's list.
List<AdminReasonChoice> reasonChoices(List<ReasonOption> options) => [
  for (final o in options) (key: o.key, label: o.label),
];

/// Asks for a reason from the categories the server allows. Shows a toast
/// when the list can't be loaded.
Future<String?> askAdminReason(
  BuildContext context,
  WidgetRef ref, {
  required List<ReasonOption> Function(AdminReasons r) pick,
  required String title,
  required String body,
  required String confirm,
  bool destructive = false,
}) async {
  AdminReasons reasons;
  try {
    reasons = await ref.read(adminReasonsProvider.future);
  } on ApiException catch (e) {
    if (context.mounted) showMfToast(context, e.message, icon: Symbols.error);
    return null;
  }
  if (!context.mounted) return null;
  return pickAdminReason(
    context,
    title: title,
    body: body,
    options: reasonChoices(pick(reasons)),
    confirm: confirm,
    destructive: destructive,
  );
}
