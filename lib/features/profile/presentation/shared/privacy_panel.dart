import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/session/app_session.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/privacy_repository.dart';
import 'settings_widgets.dart';

String _msg(Object e) => e is ApiException ? e.message : l10n.profErrorGeneric;

/// Settings → Privacy and data: access, export, delete, retention and who
/// can see what (blueprint §4.1, §14).
class PrivacyPanel extends ConsumerWidget {
  const PrivacyPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final reqAsync = ref.watch(dataRequestsProvider);
    final req = reqAsync.value;
    final holdings = ref.watch(dataHoldingsProvider).value;
    String count(String key, String fallback) {
      if (holdings == null) return fallback;
      for (final h in holdings) {
        if (h.key == key) return h.summary;
      }
      return fallback;
    }

    // Nothing of this kind is held (the summary text comes from the server
    // in the person's language, so compare the count instead).
    bool none(String key) {
      if (holdings == null) return false;
      for (final h in holdings) {
        if (h.key == key) return h.count == 0;
      }
      return false;
    }

    return PanelColumn(
      children: [
        MfBanner(
          icon: Symbols.shield_person,
          tone: MfTone.primary,
          title: l.profOwnDataTitle,
          body: l.profOwnDataBody,
        ),
        if (req?.deletePending ?? false) const DeletionPendingBanner(),
        if (reqAsync.hasError && req == null)
          MfErrorBanner(
            title: l.profRequestsLoadError,
            body: _msg(reqAsync.error!),
            onRetry: () => ref.invalidate(dataRequestsProvider),
          ),
        SettingsGroup(
          title: l.profYourData,
          children: [
            MfListRow(
              title: l.profSeeWhatWeHold,
              subtitle: l.profSeeWhatWeHoldSub,
              icon: Symbols.folder_open,
              onTap: () => _showHoldings(context),
            ),
            const _ExportRow(),
            MfListRow(
              title: l.profManageConsents,
              subtitle: l.profManageConsentsSub,
              icon: Symbols.fact_check,
              onTap: () => context.go(Routes.consents),
            ),
          ],
        ),
        SettingsGroup(
          title: l.profDeleteOneStep,
          description: l.profDeleteOneStepBody,
          children: [
            _DeleteRow(
              what: QuickDelete.recordings,
              title: l.profRetRecordings,
              subtitle: l.profDeleteRecordingsSub(
                count('recordings', l.profKeptRecordings),
              ),
              icon: Symbols.mic,
              empty: none('recordings'),
            ),
            _DeleteRow(
              what: QuickDelete.conversations,
              title: l.profRetConversations,
              subtitle: count('conversations', l.profEverySavedConversation),
              icon: Symbols.forum,
              empty: none('conversations'),
            ),
            _DeleteRow(
              what: QuickDelete.screeningResults,
              title: l.profRetScreening,
              subtitle: l.profDeleteResultsSub(
                count('screening_results', l.profEveryResult),
              ),
              icon: Symbols.assignment,
              empty: none('screening_results'),
            ),
          ],
        ),
        const _RetentionGroup(),
        const _VisibilityGroup(),
        SettingsGroup(
          children: [
            MfListRow(
              title: (req?.deletePending ?? false)
                  ? l.profDeletionRequested
                  : l.profDeleteAccountData,
              subtitle: (req?.deletePending ?? false)
                  ? l.profCancelBefore(formatDate(req!.deleteOn!))
                  : l.profDeleteAccountDataSub,
              icon: Symbols.delete_forever,
              danger: !(req?.deletePending ?? false),
              onTap: (req?.deletePending ?? false)
                  ? null
                  : () => _confirmDelete(context, ref),
            ),
          ],
        ),
      ],
    );
  }

  static Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final l = context.l10n;
    final ok = await showMfConfirm(
      context,
      title: l.profDeleteConfirmTitle,
      body: l.profDeleteConfirmBody,
      confirm: l.profRequestDeletion,
      cancel: l.profKeepMyAccount,
      destructive: true,
    );
    if (ok != true || !context.mounted) return;
    try {
      await ref.read(sessionProvider.notifier).deleteAccount();
    } catch (e) {
      if (context.mounted) showMfToast(context, _msg(e));
      return;
    }
    if (context.mounted) {
      showMfToast(context, l.profDeletionRequestedToast);
      context.go(Routes.welcome);
    }
  }

  static void _showHoldings(BuildContext context) {
    showMfSheet<void>(
      context,
      title: context.l10n.profWhatWeHold,
      scrollable: true,
      builder: (ctx) => Consumer(
        builder: (ctx, ref, _) {
          final async = ref.watch(dataHoldingsProvider);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              ...switch (async) {
                AsyncData(:final value) => [
                  for (final h in value)
                    MfListRow(
                      title: h.label,
                      subtitle: h.summary,
                      icon: h.icon,
                    ),
                ],
                AsyncError(:final error) => [
                  MfErrorBanner(
                    title: ctx.l10n.profLoadErrorThis,
                    body: _msg(error),
                    onRetry: () => ref.invalidate(dataHoldingsProvider),
                  ),
                ],
                _ => [
                  for (var i = 0; i < 4; i++)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: MfSkeleton(height: 20),
                    ),
                ],
              },
              const SizedBox(height: 8),
              Text(
                ctx.l10n.profWhatWeHoldNote,
                style: ctx.type.caption.copyWith(color: ctx.mf.tx2),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ExportRow extends ConsumerStatefulWidget {
  const _ExportRow();

  @override
  ConsumerState<_ExportRow> createState() => _ExportRowState();
}

class _ExportRowState extends ConsumerState<_ExportRow> {
  bool _busy = false;

  Future<void> _run(Future<void> Function() f, {String? done}) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await f();
      if (mounted && done != null) showMfToast(context, done);
    } catch (e) {
      if (mounted) showMfToast(context, _msg(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _download() => _run(() async {
    final doc = await ref.read(dataRequestsProvider.notifier).download();
    final text = const JsonEncoder.withIndent('  ').convert(doc);
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    final req = ref.read(dataRequestsProvider).value;
    await showMfSheet<void>(
      context,
      title: context.l10n.profYourExport,
      scrollable: true,
      builder: (ctx) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            ctx.l10n.profExportCopied((text.length / 1024).ceil()),
            style: ctx.type.bodySmall,
          ),
          const SizedBox(height: 12),
          for (final s in req?.included ?? const <String>[])
            MfListRow(
              title: s,
              icon: Symbols.check_circle,
              iconTone: MfTone.ok,
              chevron: false,
            ),
          if (req?.notIncluded.isNotEmpty ?? false) ...[
            const SizedBox(height: 8),
            Text(ctx.l10n.profNotIncludedYet, style: ctx.type.cardTitle),
            for (final s in req!.notIncluded)
              MfListRow(title: s, icon: Symbols.schedule, chevron: false),
          ],
          const SizedBox(height: 8),
          MfButton(
            label: ctx.l10n.profDone,
            expand: true,
            onPressed: () => Navigator.pop(ctx),
          ),
        ],
      ),
    );
  });

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final async = ref.watch(dataRequestsProvider);
    final req = async.value;
    final n = ref.read(dataRequestsProvider.notifier);
    if (req == null) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 16),
        child: MfSkeleton(height: 20),
      );
    }
    return switch (req.export) {
      ExportStatus.none => MfListRow(
        title: l.profExportCopy,
        subtitle: l.profExportCopySub,
        icon: Symbols.download,
        onTap: _busy
            ? null
            : () => _run(n.requestExport, done: l.profExportRequested),
      ),
      ExportStatus.preparing => MfListRow(
        title: l.profExportPreparing,
        subtitle: l.profExportPreparingSub(formatDate(req.exportRequestedAt!)),
        icon: Symbols.hourglass_top,
        iconTone: MfTone.info,
        onTap: _busy ? null : () => _run(n.refresh),
        chevron: false,
        trailing: MfButton.ghost(
          label: l.profCancel,
          semanticLabel: l.profCancelExport,
          onPressed: _busy
              ? null
              : () => _run(n.cancelExport, done: l.profExportCancelled),
        ),
      ),
      ExportStatus.ready => MfListRow(
        title: l.profExportReady,
        subtitle: req.exportExpiresAt == null
            ? l.profExportAvailable7
            : l.profExportAvailableUntil(formatDate(req.exportExpiresAt!)),
        icon: Symbols.download_done,
        iconTone: MfTone.ok,
        chevron: false,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            MfButton.ghost(
              label: l.profRemove,
              semanticLabel: l.profRemoveExport,
              onPressed: _busy
                  ? null
                  : () => _run(n.cancelExport, done: l.profExportRemoved),
            ),
            MfButton.soft(
              label: l.profDownload,
              onPressed: _busy ? null : _download,
            ),
          ],
        ),
      ),
    };
  }
}

class _DeleteRow extends ConsumerStatefulWidget {
  const _DeleteRow({
    required this.what,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.empty = false,
  });
  final QuickDelete what;
  final String title;
  final String subtitle;
  final IconData icon;

  /// Nothing to delete: the button is disabled.
  final bool empty;

  @override
  ConsumerState<_DeleteRow> createState() => _DeleteRowState();
}

class _DeleteRowState extends ConsumerState<_DeleteRow> {
  bool _busy = false;

  Future<void> _delete() async {
    final l = context.l10n;
    final ok = await showMfConfirm(
      context,
      title: l.profDeleteWhatTitle(widget.title.toLowerCase()),
      body: l.profDeleteWhatBody,
      confirm: l.profDelete,
      destructive: true,
    );
    if (ok != true || !mounted) return;
    setState(() => _busy = true);
    try {
      await ref.read(dataRequestsProvider.notifier).quickDelete(widget.what);
      if (mounted) showMfToast(context, l.profDeletedToast(widget.title));
    } catch (e) {
      if (mounted) showMfToast(context, _msg(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => MfListRow(
    title: widget.title,
    subtitle: widget.subtitle,
    icon: widget.icon,
    trailing: MfButton.ghost(
      label: _busy ? context.l10n.profDeleting : context.l10n.profDelete,
      semanticLabel: context.l10n.profDeleteWhatLabel(widget.title),
      onPressed: _busy || widget.empty ? null : _delete,
    ),
  );
}

/// "Your account will be deleted on …" with Cancel. Shown on Privacy and on
/// Profile while a deletion request is pending.
class DeletionPendingBanner extends ConsumerStatefulWidget {
  const DeletionPendingBanner({super.key});

  @override
  ConsumerState<DeletionPendingBanner> createState() =>
      _DeletionPendingBannerState();
}

class _DeletionPendingBannerState extends ConsumerState<DeletionPendingBanner> {
  bool _busy = false;

  Future<void> _cancel() async {
    setState(() => _busy = true);
    try {
      await ref.read(dataRequestsProvider.notifier).cancelDelete();
      if (mounted) {
        showMfToast(context, context.l10n.profDeletionCancelled);
      }
    } catch (e) {
      if (mounted) showMfToast(context, _msg(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final req = ref.watch(dataRequestsProvider).value;
    if (req == null || !req.deletePending) return const SizedBox.shrink();
    return Semantics(
      liveRegion: true,
      child: MfBanner(
        icon: Symbols.schedule,
        tone: MfTone.warn,
        title: l.profDeletionPendingTitle(formatDate(req.deleteOn!)),
        body: l.profDeletionPendingBody,
        action: MfButton.ghost(
          label: l.profCancel,
          semanticLabel: l.profCancelDeletion,
          onPressed: _busy ? null : _cancel,
        ),
      ),
    );
  }
}

class _RetentionGroup extends ConsumerWidget {
  const _RetentionGroup();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final rules = ref.watch(retentionProvider).value;
    return SettingsGroup(
      title: context.l10n.profRetentionTitle,
      children: [
        if (rules == null)
          for (var i = 0; i < 4; i++)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: MfSkeleton(height: 20),
            )
        else
          for (final r in rules)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MfIconTile(
                    r.icon,
                    size: MfTileSize.small,
                    tone: MfTone.neutral,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(r.dataType, style: context.type.cardTitle),
                            MfBadge(r.keptFor, tone: MfTone.primary),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          r.detail,
                          style: context.type.bodySmall.copyWith(color: c.tx2),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
      ],
    );
  }
}

class _VisibilityGroup extends ConsumerWidget {
  const _VisibilityGroup();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final rules = ref.watch(visibilityProvider);
    final grants = ref.watch(grantsProvider);
    return SettingsGroup(
      title: l.profWhoSeesTitle,
      children: [
        for (final r in rules) ...[
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MfIconTile(
                  r.icon,
                  size: MfTileSize.small,
                  tone: MfTone.neutral,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(r.who, style: context.type.cardTitle),
                      const SizedBox(height: 4),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MfIcon(Symbols.visibility, size: 16, color: c.okt),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              l.profSees(r.sees),
                              style: context.type.bodySmall,
                            ),
                          ),
                        ],
                      ),
                      if (r.never != null) ...[
                        const SizedBox(height: 4),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MfIcon(
                              Symbols.visibility_off,
                              size: 16,
                              color: c.tx2,
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                l.profNever(r.never!),
                                style: context.type.bodySmall.copyWith(
                                  color: c.tx2,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Right under "Your professional": who has access right now.
          if (r.icon == Symbols.stethoscope)
            ...switch (grants) {
              AsyncData(:final value) when value.isEmpty => [
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                    start: 52,
                    bottom: 12,
                  ),
                  child: Text(
                    l.profNoGrants,
                    style: context.type.caption.copyWith(color: c.tx2),
                  ),
                ),
              ],
              AsyncData(:final value) => [
                for (final g in value)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(start: 40),
                    child: MfListRow(
                      title: g.name,
                      subtitle: g.paused
                          ? l.profGrantPaused
                          : g.expiresAt == null
                          ? l.profGrantSees(g.categoriesLabel)
                          : l.profGrantSeesUntil(
                              g.categoriesLabel,
                              formatDate(g.expiresAt!),
                            ),
                      icon: g.paused ? Symbols.pause_circle : Symbols.share,
                      iconTone: g.paused ? MfTone.neutral : MfTone.coral,
                      onTap: g.appointmentCode == null
                          ? null
                          : () => context.go(Routes.appointments),
                    ),
                  ),
              ],
              AsyncError() => [
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                    start: 52,
                    bottom: 12,
                  ),
                  child: MfLink(
                    l.profGrantsError,
                    onTap: () => ref.invalidate(grantsProvider),
                  ),
                ),
              ],
              _ => [
                const Padding(
                  padding: EdgeInsetsDirectional.only(start: 52, bottom: 12),
                  child: MfSkeleton(height: 16),
                ),
              ],
            },
        ],
      ],
    );
  }
}
