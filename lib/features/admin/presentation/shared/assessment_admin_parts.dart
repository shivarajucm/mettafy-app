import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/api/api_client.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import 'admin_layout.dart';

/// Body of one tab inside a tabbed admin page: an optional action row,
/// then groups spaced like [AdminPage] children.
class AdminTabBody extends StatelessWidget {
  const AdminTabBody({
    super.key,
    this.actions = const [],
    required this.children,
  });

  final List<Widget> actions;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final items = [
      if (actions.isNotEmpty)
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.end,
            children: actions,
          ),
        ),
      ...children,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < items.length; i++) ...[
          if (i > 0) const SizedBox(height: 24),
          items[i],
        ],
      ],
    );
  }
}

/// Tone for any status string the assessment admin API returns.
MfTone assessmentStatusTone(String s) => switch (s) {
  'published' || 'approved' || 'completed' || 'done' => MfTone.ok,
  'draft' || 'queued' || 'running' => MfTone.info,
  'rejected' || 'dead' => MfTone.warn,
  _ => MfTone.neutral,
};

String humaniseKey(String s) {
  if (s.isEmpty) return s;
  final t = s.replaceAll(RegExp(r'[_-]+'), ' ').trim();
  return t[0].toUpperCase() + t.substring(1);
}

String shortDate(DateTime? d) {
  if (d == null) return '—';
  final l = d.toLocal();
  const m = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', //
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  return '${l.day} ${m[l.month - 1]} ${l.year}';
}

String fileSize(int bytes) {
  if (bytes < 1024) return '$bytes B';
  if (bytes < 1 << 20) return '${(bytes / 1024).toStringAsFixed(1)} KB';
  return '${(bytes / (1 << 20)).toStringAsFixed(1)} MB';
}

/// The server's plain-language message for a failed call.
String apiMessage(Object e) => e is ApiException
    ? e.message
    : 'Something went wrong. Try again in a moment.';

/// Read-only, pretty-printed JSON in a monospace, scrollable box, with a
/// copy button.
class AdminJsonView extends StatelessWidget {
  const AdminJsonView(this.data, {super.key, this.maxHeight = 360});
  final Object? data;
  final double maxHeight;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final text = const JsonEncoder.withIndent('  ').convert(data);
    return AdminSoftBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AdminLabel(
            'Blueprint',
            trailing: MfIconButton(
              icon: Symbols.content_copy,
              label: 'Copy blueprint JSON',
              size: 36,
              iconSize: 18,
              onPressed: () {
                Clipboard.setData(ClipboardData(text: text));
                showMfToast(context, 'Blueprint copied');
              },
            ),
          ),
          const SizedBox(height: 8),
          ConstrainedBox(
            constraints: BoxConstraints(maxHeight: maxHeight),
            child: Scrollbar(
              child: SingleChildScrollView(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SelectableText(
                    text,
                    style: context.type.mono.copyWith(
                      fontSize: 12,
                      color: c.tx,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A label + value line used for yes/no licence facts.
class AdminYesNo extends StatelessWidget {
  const AdminYesNo(this.label, this.value, {super.key});
  final String label;
  final bool value;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          MfIcon(
            value ? Symbols.check_circle : Symbols.do_not_disturb_on,
            size: 18,
            color: value ? c.okt : c.tx3,
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(label, style: context.type.bodySmall)),
        ],
      ),
    );
  }
}

/// A list of blocker keys shown as calm "pending" lines.
class AdminBlockers extends StatelessWidget {
  const AdminBlockers(this.blockers, {super.key, this.ready = 'Ready.'});
  final List<String> blockers;
  final String ready;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    if (blockers.isEmpty) {
      return Row(
        children: [
          MfIcon(Symbols.check_circle, size: 18, color: c.okt),
          const SizedBox(width: 8),
          Expanded(child: Text(ready, style: t.bodySmall)),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final b in blockers)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: Row(
              children: [
                MfIcon(Symbols.pending, size: 18, color: c.warnt),
                const SizedBox(width: 8),
                Expanded(child: Text(blockerLabel(b), style: t.bodySmall)),
              ],
            ),
          ),
      ],
    );
  }
}

String blockerLabel(String b) {
  if (b.startsWith('instrument_not_released:')) {
    return 'Questionnaire ${b.split(':').last} is not released yet';
  }
  return switch (b) {
    'commercial_use_not_permitted' => 'Licence does not allow commercial use',
    'licence_not_cleared' => 'Licence not yet confirmed by a named person',
    'consent_reference_missing' =>
      'No consent or model release reference for the people shown',
    'attribution_missing' => 'Attribution text missing',
    _ => humaniseKey(b),
  };
}

/// Simple modal form frame: title, body fields, Cancel + primary action
/// that shows the server's message inline on failure.
class AdminFormDialog extends StatefulWidget {
  const AdminFormDialog({
    super.key,
    required this.title,
    required this.body,
    required this.confirm,
    required this.onConfirm,
    this.intro,
  });

  final String title;
  final String? intro;
  final Widget body;
  final String confirm;

  /// Returns normally on success (the dialog closes with `true`); throws
  /// to show the message.
  final Future<void> Function() onConfirm;

  @override
  State<AdminFormDialog> createState() => _AdminFormDialogState();
}

class _AdminFormDialogState extends State<AdminFormDialog> {
  bool _busy = false;
  String? _error;

  Future<void> _go() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.onConfirm();
      if (mounted) Navigator.pop(context, true);
    } on FormatException catch (e) {
      setState(() => _error = e.message);
    } catch (e) {
      setState(() => _error = apiMessage(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.type;
    final c = context.mf;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(widget.title, style: t.section),
        if (widget.intro != null) ...[
          const SizedBox(height: 8),
          Text(widget.intro!, style: t.bodySmall.copyWith(color: c.tx2)),
        ],
        const SizedBox(height: 16),
        widget.body,
        if (_error != null) ...[
          const SizedBox(height: 12),
          MfBanner(
            icon: Symbols.info,
            tone: MfTone.warn,
            title: 'Not saved',
            body: _error!,
          ),
        ],
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: MfButton.secondary(
                label: 'Cancel',
                onPressed: _busy ? null : () => Navigator.pop(context),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: MfButton(
                label: widget.confirm,
                loading: _busy,
                onPressed: _busy ? null : _go,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Opens [AdminFormDialog]. Resolves to true when it was confirmed.
Future<bool> showAdminForm(
  BuildContext context, {
  required String title,
  String? intro,
  required Widget body,
  required String confirm,
  required Future<void> Function() onConfirm,
  double maxWidth = 560,
}) async =>
    await showMfModal<bool>(
      context,
      maxWidth: maxWidth,
      builder: (_) => AdminFormDialog(
        title: title,
        intro: intro,
        body: body,
        confirm: confirm,
        onConfirm: onConfirm,
      ),
    ) ==
    true;
