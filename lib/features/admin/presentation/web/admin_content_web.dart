import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/admin_models.dart';
import '../../data/admin_providers.dart';
import '../shared/admin_async.dart';
import '../shared/admin_layout.dart';
import '../shared/admin_status.dart';
import '../shared/admin_table.dart';

/// WEB / Admin / Content Library (AdminContent.dc.html): approval queue on
/// the left, the review panel for the selected version on the right.
/// Draft → clinical review → approved → published → retired (§5.5).
class AdminContentWeb extends ConsumerWidget {
  const AdminContentWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(contentItemsProvider);
    final all = value.value?.items ?? const <ContentItem>[];
    final rows = ref.watch(visibleContentProvider);
    final filter = ref.watch(contentFilterProvider);
    final selected = ref.watch(contentSelectedProvider);

    void open(ContentItem r, bool split) {
      ref.read(contentSelectedProvider.notifier).set(r.id);
      if (!split) {
        showAdminDetail(
          context,
          title: 'Review · version ${r.version}',
          builder: (_) => const ContentReviewPanel(bare: true),
        );
      }
    }

    return AdminPage(
      breadcrumbs: const ['Clinical Content', 'Approval queue'],
      title: 'Clinical content',
      subtitle:
          'Nothing reaches members until a named reviewer has approved '
          'that exact version.',
      children: [
        AdminFilterBar(
          filters: [
            for (final f in ContentFilter.values)
              AdminFilter(
                f.label,
                count: value.hasValue
                    ? all.where((i) => f.matches(i.status)).length
                    : null,
                selected: filter == f,
                onTap: () => ref
                    .read(contentFilterProvider.notifier)
                    .set(filter == f ? null : f),
              ),
          ],
          trailing: [
            AdminSearch(
              hint: 'Search content',
              width: 220,
              onChanged: ref.read(contentQueryProvider.notifier).set,
            ),
          ],
        ),
        AdminAsync<Object>(
          value: value,
          onRetry: () => ref.invalidate(contentItemsProvider),
          data: (_) => AdminSplit(
            breakpoint: 960,
            panel: const ContentReviewPanel(),
            main: (context, split) => AdminTable<ContentItem>(
              semanticLabel: 'Content awaiting action or recently changed',
              rows: rows,
              idOf: (r) => r.id,
              selectedId: selected ?? rows.firstOrNull?.id,
              minWidth: 680,
              onTap: (r) => open(r, split),
              rowLabel: (r) =>
                  '${r.title}, ${r.categoryLabel}, version '
                  '${r.version}, ${r.status.label}',
              emptyTitle: filter == ContentFilter.needsAction
                  ? 'Nothing waiting for review'
                  : 'Nothing matches these filters',
              emptyBody: 'Try another filter or clear the search.',
              footer: filter == null
                  ? 'Showing ${rows.length} of ${all.length} items'
                  : 'Showing ${rows.length} of ${all.length} · ${filter.label.toLowerCase()}',
              columns: [
                AdminColumn('Title', flex: 2.2, cell: (_, r) => Text(r.title)),
                AdminColumn(
                  'Type',
                  flex: 1.2,
                  cell: (_, r) => AdminCellText(r.categoryLabel, muted: true),
                ),
                AdminColumn(
                  'Version',
                  flex: .6,
                  cell: (_, r) => AdminCellText('${r.version}', tabular: true),
                ),
                AdminColumn(
                  'Reviewer',
                  flex: 1.3,
                  cell: (_, r) => AdminCellText(
                    r.reviewer ?? 'Not yet approved',
                    muted: r.reviewer == null,
                  ),
                ),
                AdminColumn(
                  'Status',
                  flex: 1.5,
                  cell: (_, r) =>
                      AdminBadge(r.status.label, tone: r.status.tone),
                ),
                AdminColumn(
                  'Updated',
                  flex: .8,
                  cell: (_, r) => AdminCellText(
                    adminDate(r.updated),
                    muted: true,
                    tabular: true,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Review panel: the copy under review, checklist, approve / request
/// changes, publishing, and the §5.5 metadata.
class ContentReviewPanel extends ConsumerWidget {
  const ContentReviewPanel({super.key, this.bare = false});
  final bool bare;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id =
        ref.watch(contentSelectedProvider) ??
        ref.watch(visibleContentProvider).firstOrNull?.id;
    if (id == null) {
      return AdminPanel(
        bare: bare,
        label: 'Review panel',
        children: const [
          MfEmptyState(
            icon: Symbols.fact_check,
            title: 'Nothing selected',
            body: 'Choose an item to review it.',
            dashed: false,
            tone: MfTone.neutral,
          ),
        ],
      );
    }
    return AdminPanel(
      bare: bare,
      label: 'Review panel',
      children: [
        AdminAsync<ContentItem>(
          value: ref.watch(contentDetailProvider(id)),
          skeletonRows: 4,
          onRetry: () => ref.invalidate(contentDetailProvider(id)),
          data: (item) => _ContentReview(item: item),
        ),
      ],
    );
  }
}

class _ContentReview extends ConsumerWidget {
  const _ContentReview({required this.item});
  final ContentItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final checks =
        ref.watch(contentChecksProvider)[item.id] ??
        List.filled(contentChecklist.length, false);
    final publishNow = ref.watch(contentPublishNowProvider);
    final open = checks.where((v) => !v).length;
    final allOk = open == 0;
    final actions = ref.read(adminActionsProvider);
    final v = item.version;

    Future<void> act(String action, String done, {String? reason}) =>
        runAdminAction(
          context,
          () => actions.content(item.id, action, reason: reason),
          done: done,
        );

    Future<void> approve() async {
      final ok = await runAdminAction(
        context,
        () => actions.content(item.id, 'approve'),
        done: publishNow
            ? 'Version $v approved.'
            : 'Version $v approved. Publish it when you’re ready.',
      );
      if (ok && publishNow && context.mounted) {
        await act(
          'publish',
          'Version $v approved and published. Recorded in the audit log.',
        );
      }
    }

    Future<void> withReason(
      String action, {
      required String title,
      required String body,
      required String confirm,
      required String done,
      bool destructive = false,
    }) async {
      final reason = await askAdminReason(
        context,
        ref,
        pick: (r) => r.content,
        title: title,
        body: body,
        confirm: confirm,
        destructive: destructive,
      );
      if (reason == null || !context.mounted) return;
      await act(action, done, reason: reason);
    }

    final requestChanges = MfButton.secondary(
      label: 'Request changes',
      expand: true,
      onPressed: () => withReason(
        'request_changes',
        title: 'Send “${item.title}” back to draft?',
        body: '${item.owner} revises it and submits it again for review.',
        confirm: 'Request changes',
        done: 'Changes requested. Back to draft.',
      ),
    );

    final hint = allOk
        ? 'Approving records your name and today’s date against this version.'
        : 'Complete every checklist item to approve. '
              '${open == 1 ? 'One item is' : '$open items are'} still open.';

    final buttons = switch (item.status) {
      ReviewStatus.draft => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MfButton(
            label: 'Send for clinical review',
            icon: Symbols.send,
            expand: true,
            onPressed: () =>
                act('submit', 'Version $v sent for clinical review.'),
          ),
          const SizedBox(height: 8),
          Text(
            'Drafts are never shown to members.',
            style: t.caption.copyWith(color: c.tx2),
          ),
        ],
      ),
      ReviewStatus.inReview => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MfButton(
            label: 'Approve version $v',
            expand: true,
            onPressed: allOk ? approve : null,
          ),
          const SizedBox(height: 8),
          requestChanges,
          const SizedBox(height: 8),
          Semantics(
            liveRegion: true,
            child: Text(hint, style: t.caption.copyWith(color: c.tx2)),
          ),
        ],
      ),
      ReviewStatus.approved => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MfButton(
            label: 'Publish version $v',
            expand: true,
            icon: Symbols.publish,
            onPressed: () async {
              final ok = await showMfConfirm(
                context,
                title: 'Publish “${item.title}”?',
                body:
                    'Members can find it and it can be recommended from now on.',
                confirm: 'Publish',
              );
              if (ok == true && context.mounted) {
                await act('publish', 'Version $v published to members.');
              }
            },
          ),
          const SizedBox(height: 8),
          requestChanges,
          const SizedBox(height: 8),
          Text(
            'Approved by ${item.reviewer ?? 'a reviewer'} on '
            '${adminDate(item.reviewedAt)}. Publishing is recorded in the '
            'audit log.',
            style: t.caption.copyWith(color: c.tx2),
          ),
        ],
      ),
      ReviewStatus.published => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MfButton.secondary(
            label: 'Retire this version',
            expand: true,
            icon: Symbols.archive,
            onPressed: () => withReason(
              'retire',
              title: 'Retire “${item.title}”?',
              body:
                  'It is removed from the library and from recommendations. '
                  'The record and its approvals stay in the audit log.',
              confirm: 'Retire',
              done: '“${item.title}” retired.',
              destructive: true,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Live for members. Next clinical review '
            '${adminDate(item.reviewDate)}.',
            style: t.caption.copyWith(color: c.tx2),
          ),
        ],
      ),
      ReviewStatus.retired => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const MfBanner(
            icon: Symbols.archive,
            tone: MfTone.neutral,
            title: 'Retired',
            body: 'Not shown to members. A new version needs a fresh review.',
          ),
          const SizedBox(height: 8),
          MfButton.secondary(
            label: 'Start version ${v + 1} as a draft',
            expand: true,
            onPressed: () =>
                act('reopen', 'Version ${v + 1} started as a draft.'),
          ),
        ],
      ),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AdminPanelHeader(
          eyebrow: '${item.categoryLabel} · version $v',
          title: item.title,
          badge: MfBadge(item.status.label, tone: item.status.tone),
          subtitle: '${item.format} · ${item.minutes} min · ${item.intensity}',
        ),
        const SizedBox(height: 16),
        AdminSoftBox(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AdminLabel('What members see'),
              const SizedBox(height: 4),
              Text(
                (item.description ?? '').isEmpty
                    ? 'No description yet.'
                    : item.description!,
                style: t.bodySmall.copyWith(color: c.tx2),
              ),
              if (item.steps.isNotEmpty) ...[
                const SizedBox(height: 8),
                for (var i = 0; i < item.steps.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 2),
                    child: Text(
                      '${i + 1}. ${item.steps[i]}',
                      style: t.caption.copyWith(color: c.tx2),
                    ),
                  ),
              ],
              if ((item.stopIf ?? '').isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(item.stopIf!, style: t.caption.copyWith(color: c.warnt)),
              ],
            ],
          ),
        ),
        if (item.status == ReviewStatus.inReview) ...[
          const SizedBox(height: 16),
          const AdminLabel('Clinical review checklist'),
          const SizedBox(height: 6),
          AdminChecklist(
            items: contentChecklist,
            values: checks,
            onToggle: (i) => ref
                .read(contentChecksProvider.notifier)
                .toggle(item.id, i, length: contentChecklist.length),
          ),
        ],
        const SizedBox(height: 16),
        MergeSemantics(
          child: Row(
            children: [
              if (item.reviewer != null)
                MfAvatar(adminInitials(item.reviewer!), size: 36, coral: true)
              else
                MfIconTile(
                  Symbols.person,
                  size: MfTileSize.small,
                  tone: MfTone.neutral,
                ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.reviewer ?? 'Not approved yet',
                      style: t.bodySmall.w6,
                    ),
                    Text(
                      item.reviewer == null
                          ? 'The approving reviewer is recorded by name'
                          : 'Approved ${adminDate(item.reviewedAt)}',
                      style: t.caption.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        buttons,
        if (item.status == ReviewStatus.inReview) ...[
          const SizedBox(height: 16),
          const MfDivider(),
          const SizedBox(height: 16),
          const AdminLabel('Publishing'),
          const SizedBox(height: 4),
          AdminRadioLine(
            label: 'Publish as soon as it is approved',
            selected: publishNow,
            onTap: () => ref.read(contentPublishNowProvider.notifier).set(true),
          ),
          AdminRadioLine(
            label: 'Approve now, publish later',
            selected: !publishNow,
            onTap: () =>
                ref.read(contentPublishNowProvider.notifier).set(false),
          ),
          const SizedBox(height: 4),
          const AdminFootnote(
            'Every approval and publish is written to the audit log with the '
            'person’s name.',
          ),
        ],
        const SizedBox(height: 16),
        const MfDivider(),
        const SizedBox(height: 16),
        const AdminLabel('Content details'),
        const SizedBox(height: 8),
        AdminFacts([
          ('Owner', item.owner),
          ('Instructor', item.instructor),
          ('Language', item.language),
          ('Audience', item.audience),
          (
            'Evidence note',
            (item.evidence ?? '').isEmpty ? 'Missing' : item.evidence!,
          ),
          (
            'Contraindications',
            item.contraindications.isEmpty
                ? 'None listed'
                : item.contraindications.join(', '),
          ),
          ('Next review', adminDate(item.reviewDate)),
        ], labelWidth: 112),
      ],
    );
  }
}
