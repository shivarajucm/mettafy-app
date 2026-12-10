import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/api/api_client.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/assessment_admin_api.dart';
import '../../data/assessment_admin_providers.dart';
import '../shared/admin_async.dart';
import '../shared/admin_layout.dart';
import '../shared/admin_status.dart';
import '../shared/admin_table.dart';
import '../shared/assessment_admin_parts.dart';

const _assetStatuses = ['draft', 'approved', 'rejected', 'retired'];
const _sourceKinds = ['original', 'licensed', 'synthetic'];

// ── Media library ───────────────────────────────────────────────────────────

/// WEB / Admin / Assessments / Media library — Mettafy's own copies of every
/// stimulus, with provenance and licence per asset and immutable versions.
class MediaLibraryTab extends ConsumerWidget {
  const MediaLibraryTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(adminMediaProvider);
    final list = value.value;
    final rows = list?.items ?? const <MediaAsset>[];
    final category = ref.watch(mediaCategoryProvider);
    final status = ref.watch(mediaStatusProvider);
    final selected = ref.watch(mediaSelectedProvider);

    void open(MediaAsset a, bool split) {
      ref.read(mediaSelectedProvider.notifier).set(a.id);
      if (!split) {
        showAdminDetail(
          context,
          title: a.name,
          builder: (_) => const MediaAssetPanel(bare: true),
        );
      }
    }

    return AdminTabBody(
      actions: [
        MfButton.secondary(
          label: 'New asset',
          icon: Symbols.add,
          size: MfButtonSize.dense,
          onPressed: list == null
              ? null
              : () => _createAsset(context, ref, list),
        ),
        MfButton.secondary(
          label: 'Refresh',
          icon: Symbols.refresh,
          size: MfButtonSize.dense,
          onPressed: () => ref.invalidate(adminMediaProvider),
        ),
      ],
      children: [
        if (list != null)
          MfBanner(
            icon: Symbols.lock,
            tone: list.storage == 'cloudinary' ? MfTone.ok : MfTone.info,
            title: list.storage == 'cloudinary'
                ? 'Stored privately on Cloudinary'
                : 'Stored privately on this server (development)',
            body:
                'Live assessments only use files from this library. Approve '
                'an asset only once its licence allows commercial use and, '
                'for people shown, a consent or model release is recorded.',
          ),
        AdminFilterBar(
          filters: [
            AdminFilter(
              'All',
              selected: status == null,
              onTap: () => ref.read(mediaStatusProvider.notifier).set(null),
            ),
            for (final s in _assetStatuses)
              AdminFilter(
                humaniseKey(s),
                selected: status == s,
                onTap: () => ref.read(mediaStatusProvider.notifier).set(s),
              ),
          ],
          trailing: [
            AdminSelect<String?>(
              label: 'Category',
              value: category,
              width: 220,
              options: [null, ...?list?.categories],
              labelOf: (c) => c == null ? 'All categories' : humaniseKey(c),
              onChanged: ref.read(mediaCategoryProvider.notifier).set,
            ),
          ],
        ),
        AdminAsync<MediaList>(
          value: value,
          onRetry: () => ref.invalidate(adminMediaProvider),
          data: (_) => AdminSplit(
            panel: const MediaAssetPanel(),
            breakpoint: 1020,
            main: (context, split) => AdminTable<MediaAsset>(
              semanticLabel: 'Assessment media assets',
              rows: rows,
              idOf: (a) => a.id,
              selectedId: selected ?? rows.firstOrNull?.id,
              minWidth: 720,
              onTap: (a) => open(a, split),
              rowLabel: (a) => '${a.name}, ${a.category}, ${a.status}',
              emptyTitle: 'No assets here',
              emptyBody: 'Create an asset, then upload its file.',
              footer: 'Showing ${rows.length} assets',
              columns: [
                AdminColumn(
                  'Asset',
                  flex: 2,
                  cell: (_, a) => AdminCellStack(a.name, a.key),
                ),
                AdminColumn(
                  'Category',
                  flex: 1.3,
                  cell: (_, a) =>
                      AdminCellText(humaniseKey(a.category), muted: true),
                ),
                AdminColumn(
                  'Source',
                  flex: 1,
                  cell: (_, a) =>
                      AdminCellText(humaniseKey(a.sourceKind), muted: true),
                ),
                AdminColumn(
                  'Licence',
                  flex: 1.1,
                  cell: (_, a) => AdminBadge(
                    a.blockers.isEmpty ? 'Clear' : 'Open items',
                    tone: a.blockers.isEmpty ? MfTone.ok : MfTone.warn,
                  ),
                ),
                AdminColumn(
                  'Status',
                  flex: 1,
                  cell: (_, a) => AdminBadge(
                    humaniseKey(a.status),
                    tone: assessmentStatusTone(a.status),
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

class _AssetDraft {
  final key = TextEditingController();
  final name = TextEditingController();
  final sourceName = TextEditingController();
  final sourceUrl = TextEditingController();
  final licenceType = TextEditingController();
  final attribution = TextEditingController();
  final consent = TextEditingController();
  final restrictions = TextEditingController();
  final language = TextEditingController();
  final meta = TextEditingController(text: '{}');
  String category = '';
  String mediaType = '';
  String sourceKind = 'original';
  bool commercial = false;
  bool redistribution = false;
  bool derivatives = false;

  void dispose() {
    for (final c in [
      key, name, sourceName, sourceUrl, licenceType, attribution, consent, //
      restrictions, language, meta,
    ]) {
      c.dispose();
    }
  }

  Map<String, Object?> toJson() {
    Object? meta;
    try {
      meta = jsonDecode(this.meta.text.trim().isEmpty ? '{}' : this.meta.text);
    } on FormatException {
      throw const FormatException('Extra details must be valid JSON.');
    }
    if (meta is! Map) {
      throw const FormatException('Extra details must be a JSON object.');
    }
    return {
      'key': key.text.trim(),
      'name': name.text.trim(),
      'category': category,
      'media_type': mediaType,
      if (language.text.trim().isNotEmpty) 'language': language.text.trim(),
      'source_kind': sourceKind,
      'source_name': sourceName.text.trim(),
      'source_url': sourceUrl.text.trim(),
      'licence_type': licenceType.text.trim(),
      'commercial_use': commercial,
      'redistribution': redistribution,
      'derivatives': derivatives,
      'attribution': attribution.text.trim(),
      'consent_reference': consent.text.trim(),
      'restrictions': restrictions.text.trim(),
      'meta': meta,
    };
  }
}

Future<void> _createAsset(
  BuildContext context,
  WidgetRef ref,
  MediaList list,
) async {
  final d = _AssetDraft()
    ..category = list.categories.firstOrNull ?? ''
    ..mediaType = list.mediaTypes.firstOrNull ?? '';
  final ok = await showAdminForm(
    context,
    title: 'New media asset',
    intro:
        'Record where the file comes from and what its licence allows. The '
        'file is uploaded as a version afterwards; nothing is shown to '
        'members until the asset is approved and published in a collection.',
    maxWidth: 640,
    confirm: 'Create draft',
    body: StatefulBuilder(
      builder: (context, set) {
        Widget sel(
          String label,
          String value,
          List<String> options,
          ValueChanged<String> onChanged,
        ) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AdminLabel(label),
            const SizedBox(height: 4),
            AdminSelect<String>(
              label: label,
              value: value,
              width: 260,
              options: options,
              labelOf: humaniseKey,
              onChanged: (v) => set(() => onChanged(v)),
            ),
          ],
        );
        Widget check(String label, bool v, ValueChanged<bool> f) => Row(
          children: [
            MfCheckbox(value: v, onChanged: (x) => set(() => f(x))),
            const SizedBox(width: 8),
            Expanded(child: Text(label, style: context.type.bodySmall)),
          ],
        );
        const gap = SizedBox(height: 12);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MfTextField(
              label: 'Key',
              hint: 'tone-high-1000, face-set-a-01',
              controller: d.key,
            ),
            gap,
            MfTextField(label: 'Name', controller: d.name),
            gap,
            Wrap(
              spacing: 16,
              runSpacing: 12,
              children: [
                sel(
                  'Category',
                  d.category,
                  list.categories,
                  (v) => d.category = v,
                ),
                sel(
                  'Media type',
                  d.mediaType,
                  list.mediaTypes,
                  (v) => d.mediaType = v,
                ),
                sel(
                  'Source',
                  d.sourceKind,
                  _sourceKinds,
                  (v) => d.sourceKind = v,
                ),
              ],
            ),
            gap,
            MfTextField(label: 'Source name', controller: d.sourceName),
            gap,
            MfTextField(
              label: 'Source URL (optional)',
              controller: d.sourceUrl,
            ),
            gap,
            MfTextField(
              label: 'Licence type',
              hint: 'Mettafy original, commercial licence #…',
              controller: d.licenceType,
            ),
            gap,
            check(
              'Commercial use allowed',
              d.commercial,
              (v) => d.commercial = v,
            ),
            check(
              'Redistribution allowed',
              d.redistribution,
              (v) => d.redistribution = v,
            ),
            check(
              'Derivative works allowed',
              d.derivatives,
              (v) => d.derivatives = v,
            ),
            gap,
            MfTextField(
              label: 'Attribution (if required)',
              controller: d.attribution,
              maxLines: 2,
            ),
            gap,
            MfTextField(
              label: 'Consent or model release reference',
              helper: 'Required for images, video or speech of real people.',
              controller: d.consent,
            ),
            gap,
            MfTextField(
              label: 'Restrictions',
              controller: d.restrictions,
              maxLines: 2,
            ),
            gap,
            MfTextField(
              label: 'Language (optional)',
              hint: 'en',
              controller: d.language,
            ),
            gap,
            MfTextField(
              label: 'Extra details (JSON)',
              helper: 'e.g. {"label": "happy"} for faces, {"role": "target"}',
              controller: d.meta,
              maxLines: 3,
            ),
          ],
        );
      },
    ),
    onConfirm: () async {
      final a = await ref
          .read(assessmentAdminApiProvider)
          .createAsset(d.toJson());
      ref.read(mediaSelectedProvider.notifier).set(a.id);
    },
  );
  d.dispose();
  if (ok) {
    ref.invalidate(adminMediaProvider);
    if (context.mounted) showMfToast(context, 'Draft asset created');
  }
}

class MediaAssetPanel extends ConsumerWidget {
  const MediaAssetPanel({super.key, this.bare = false});
  final bool bare;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rows = ref.watch(adminMediaProvider).value?.items ?? const [];
    final id = ref.watch(mediaSelectedProvider) ?? rows.firstOrNull?.id;
    if (id == null) {
      return AdminPanel(
        bare: bare,
        label: 'Asset details',
        children: const [
          MfEmptyState(
            icon: Symbols.perm_media,
            title: 'No asset selected',
            body: 'Choose an asset to see its versions and licence.',
          ),
        ],
      );
    }
    final value = ref.watch(mediaAssetProvider(id));
    return AdminPanel(
      bare: bare,
      label: 'Asset details',
      children: [
        AdminAsync<MediaAsset>(
          value: value,
          skeletonRows: 3,
          onRetry: () => ref.invalidate(mediaAssetProvider(id)),
          data: (a) => _AssetDetail(a),
        ),
      ],
    );
  }
}

class _AssetDetail extends ConsumerWidget {
  const _AssetDetail(this.a);
  final MediaAsset a;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.type;
    final c = context.mf;
    final api = ref.read(assessmentAdminApiProvider);

    void refresh() {
      ref.invalidate(mediaAssetProvider(a.id));
      ref.invalidate(adminMediaProvider);
    }

    Future<void> act(String action, String done) async {
      if (await runAdminAction(
        context,
        () => api.assetAction(a.id, action),
        done: done,
      )) {
        refresh();
      }
    }

    Future<void> clearLicence() async {
      final by = TextEditingController();
      final ok = await showAdminForm(
        context,
        title: 'Confirm the licence',
        intro:
            'Record who confirmed that the licence covers commercial use in '
            'the app (for example, the lawyer who reviewed it).',
        confirm: 'Record',
        body: MfTextField(label: 'Confirmed by (name, role)', controller: by),
        onConfirm: () => api.clearLicence(a.id, by.text.trim()),
      );
      by.dispose();
      if (ok) {
        refresh();
        if (context.mounted) {
          showMfToast(context, 'Licence confirmation recorded');
        }
      }
    }

    Future<void> usage() => showAdminDetail(
      context,
      title: 'Usage of ${a.key}',
      builder: (_) => _UsageView(a.id),
    );

    final versions = a.versions ?? const <MediaVersion>[];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AdminPanelHeader(
          eyebrow: '${a.key} · ${humaniseKey(a.mediaType)}',
          title: a.name,
          badge: MfBadge(
            humaniseKey(a.status),
            tone: assessmentStatusTone(a.status),
          ),
          subtitle: humaniseKey(a.category),
        ),
        const SizedBox(height: 16),
        AdminFacts([
          ('Source', '${humaniseKey(a.sourceKind)} · ${a.sourceName}'),
          if (a.sourceUrl.isNotEmpty) ('Source URL', a.sourceUrl),
          ('Licence', a.licenceType),
          ('Licence confirmed', a.licenceClearedBy ?? 'Not yet'),
          if (a.consentReference.isNotEmpty)
            ('Consent ref.', a.consentReference),
          if (a.language != null) ('Language', a.language!),
          ('Approved', shortDate(a.approvedAt)),
          if (a.meta.isNotEmpty) ('Details', jsonEncode(a.meta)),
        ], labelWidth: 130),
        const SizedBox(height: 12),
        AdminSoftBox(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AdminYesNo('Commercial use', a.commercialUse),
              AdminYesNo('Redistribution', a.redistribution),
              AdminYesNo('Derivative works', a.derivatives),
              if (a.attribution.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(
                  'Attribution: ${a.attribution}',
                  style: t.caption.copyWith(color: c.tx2),
                ),
              ],
              if (a.restrictions.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  'Restrictions: ${a.restrictions}',
                  style: t.caption.copyWith(color: c.tx2),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 16),
        const AdminLabel('Ready to approve?'),
        const SizedBox(height: 8),
        AdminBlockers(a.blockers, ready: 'Licence and consent checks pass.'),
        const SizedBox(height: 16),
        AdminLabel('Versions (${versions.length})'),
        const SizedBox(height: 8),
        if (versions.isEmpty)
          Text(
            'No file uploaded yet.',
            style: t.bodySmall.copyWith(color: c.tx2),
          )
        else
          for (final v in versions.reversed) _VersionRow(v),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            Tooltip(
              message:
                  'Uploading needs a file picker, which is not in this build '
                  'yet. Upload with the API: POST /api/assessment/admin/media/'
                  '{id}/versions (multipart field "file").',
              child: const MfButton.secondary(
                label: 'Upload version',
                icon: Symbols.upload,
                size: MfButtonSize.dense,
              ),
            ),
            MfButton.secondary(
              label: 'Confirm licence',
              icon: Symbols.gavel,
              size: MfButtonSize.dense,
              onPressed: clearLicence,
            ),
            if (a.status == 'draft')
              MfButton(
                label: 'Approve',
                icon: Symbols.verified,
                size: MfButtonSize.dense,
                onPressed: () => act('approve', 'Asset approved'),
              ),
            if (a.status == 'draft')
              MfButton.secondary(
                label: 'Reject',
                icon: Symbols.block,
                size: MfButtonSize.dense,
                onPressed: () => act('reject', 'Asset rejected'),
              ),
            if (a.status != 'retired')
              MfButton.secondary(
                label: 'Retire',
                icon: Symbols.archive,
                size: MfButtonSize.dense,
                onPressed: () => act('retire', 'Asset retired'),
              ),
            MfButton.ghost(
              label: 'Usage',
              icon: Symbols.query_stats,
              size: MfButtonSize.dense,
              onPressed: usage,
            ),
          ],
        ),
        const SizedBox(height: 16),
        const AdminFootnote(
          'Files are never replaced: a new upload is a new version, so past '
          'assessments stay reproducible. Retiring keeps old files readable.',
          icon: Symbols.history,
        ),
      ],
    );
  }
}

class _VersionRow extends StatelessWidget {
  const _VersionRow(this.v);
  final MediaVersion v;

  @override
  Widget build(BuildContext context) {
    final t = context.type;
    final c = context.mf;
    final url = v.preview.isEmpty ? null : mediaUrl(v.preview);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (v.isImage && url != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                url,
                width: 48,
                height: 48,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) =>
                    const SizedBox(width: 48, height: 48),
              ),
            )
          else
            MfIconTile(
              v.contentType.startsWith('audio/')
                  ? Symbols.graphic_eq
                  : Symbols.description,
              size: MfTileSize.small,
            ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Version ${v.version} · ${v.contentType}',
                  style: t.bodySmall.w6,
                ),
                Text(
                  '${fileSize(v.size)} · sha256 ${v.sha256.length > 12 ? v.sha256.substring(0, 12) : v.sha256}… · '
                  '${v.provider} · ${shortDate(v.createdAt)}',
                  style: t.caption.copyWith(color: c.tx2),
                ),
                if (v.notes.isNotEmpty)
                  Text(v.notes, style: t.caption.copyWith(color: c.tx2)),
              ],
            ),
          ),
          if (url != null)
            MfLink(
              'Open',
              icon: Symbols.open_in_new,
              onTap: () =>
                  launchUrl(Uri.parse(url), webOnlyWindowName: '_blank'),
            ),
        ],
      ),
    );
  }
}

class _UsageView extends ConsumerWidget {
  const _UsageView(this.id);
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.type;
    final c = context.mf;
    return AdminAsync<MediaUsage>(
      value: ref.watch(mediaUsageProvider(id)),
      onRetry: () => ref.invalidate(mediaUsageProvider(id)),
      skeletonRows: 2,
      data: (u) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const AdminLabel('Times shown, by version'),
          const SizedBox(height: 8),
          if (u.byVersion.isEmpty)
            Text('Not shown yet.', style: t.bodySmall.copyWith(color: c.tx2)),
          for (final r in u.byVersion)
            Text('Version ${r.version}: ${r.timesShown}', style: t.bodySmall),
          const SizedBox(height: 16),
          const AdminLabel('In collections'),
          const SizedBox(height: 8),
          if (u.collections.isEmpty)
            Text(
              'In no collection.',
              style: t.bodySmall.copyWith(color: c.tx2),
            ),
          for (final col in u.collections)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '${col.key} v${col.version}',
                      style: t.bodySmall,
                    ),
                  ),
                  AdminBadge(
                    humaniseKey(col.status),
                    tone: assessmentStatusTone(col.status),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// ── Collections ─────────────────────────────────────────────────────────────

/// WEB / Admin / Assessments / Collections — versioned stimulus sets that
/// blueprint tasks reference by key. Published collections are immutable.
class CollectionsTab extends ConsumerWidget {
  const CollectionsTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(adminCollectionsProvider);
    final rows = value.value ?? const <MediaCollection>[];
    final api = ref.read(assessmentAdminApiProvider);

    Future<void> publish(MediaCollection col) async {
      final ok = await showAdminForm(
        context,
        title: 'Publish ${col.key} v${col.version}?',
        intro:
            'Tasks that use "${col.key}" show these exact files from the next '
            'run. The version published now is retired; past runs keep the '
            'version they used.',
        confirm: 'Publish',
        body: const SizedBox.shrink(),
        onConfirm: () => api.publishCollection(col.id),
      );
      if (ok) {
        ref.invalidate(adminCollectionsProvider);
        if (context.mounted) showMfToast(context, 'Collection published');
      }
    }

    return AdminTabBody(
      actions: [
        MfButton.secondary(
          label: 'New collection',
          icon: Symbols.add,
          size: MfButtonSize.dense,
          onPressed: () => _createCollection(context, ref),
        ),
        MfButton.secondary(
          label: 'Refresh',
          icon: Symbols.refresh,
          size: MfButtonSize.dense,
          onPressed: () => ref.invalidate(adminCollectionsProvider),
        ),
      ],
      children: [
        AdminAsync<List<MediaCollection>>(
          value: value,
          onRetry: () => ref.invalidate(adminCollectionsProvider),
          data: (_) => AdminTable<MediaCollection>(
            semanticLabel: 'Stimulus collections',
            rows: rows,
            idOf: (c) => c.id,
            minWidth: 680,
            rowLabel: (c) => '${c.key} version ${c.version}, ${c.status}',
            emptyTitle: 'No collections yet',
            emptyBody:
                'Group approved assets into a collection, then publish it.',
            footer: 'Showing ${rows.length} collection versions',
            columns: [
              AdminColumn(
                'Collection',
                flex: 2,
                cell: (_, c) => AdminCellStack(c.name, c.key),
              ),
              AdminColumn(
                'Version',
                flex: .7,
                cell: (_, c) => AdminCellText('${c.version}', tabular: true),
              ),
              AdminColumn(
                'Purpose',
                flex: 1.4,
                cell: (_, c) =>
                    AdminCellText(humaniseKey(c.purpose), muted: true),
              ),
              AdminColumn(
                'Items',
                flex: .6,
                cell: (_, c) => AdminCellText('${c.items}', tabular: true),
              ),
              AdminColumn(
                'Status',
                flex: 1,
                cell: (_, c) => AdminBadge(
                  humaniseKey(c.status),
                  tone: assessmentStatusTone(c.status),
                ),
              ),
              AdminColumn(
                '',
                flex: 1,
                cell: (_, c) => c.status == 'draft'
                    ? MfLink('Publish', onTap: () => publish(c))
                    : AdminCellText(shortDate(c.publishedAt), muted: true),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

typedef _Pick = ({MediaAsset asset, MediaVersion version});

Future<List<_Pick>> _approvedVersions(AssessmentAdminApi api) async {
  final list = await api.media(status: 'approved');
  final out = <_Pick>[];
  for (final a in list.items) {
    final full = await api.asset(a.id);
    final latest = full.versions?.lastOrNull;
    if (latest != null) out.add((asset: full, version: latest));
  }
  return out;
}

Future<void> _createCollection(BuildContext context, WidgetRef ref) async {
  final api = ref.read(assessmentAdminApiProvider);
  final key = TextEditingController();
  final name = TextEditingController();
  var purpose = 'auditory_attention';
  final chosen = <String, TextEditingController>{}; // version id → role
  final picks = _approvedVersions(api);
  final ok = await showAdminForm(
    context,
    title: 'New collection version',
    intro:
        'Pick approved files (their newest version) and give each a role if '
        'the task needs one, such as "target" and "standard" for the '
        'listening task. The collection is saved as a draft.',
    maxWidth: 640,
    confirm: 'Save draft',
    body: StatefulBuilder(
      builder: (context, set) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MfTextField(
            label: 'Key',
            hint: 'auditory-tones, faces-core',
            controller: key,
          ),
          const SizedBox(height: 12),
          MfTextField(label: 'Name', controller: name),
          const SizedBox(height: 12),
          const AdminLabel('Purpose'),
          const SizedBox(height: 4),
          AdminSelect<String>(
            label: 'Purpose',
            value: purpose,
            width: 260,
            options: const [
              'auditory_attention',
              'emotion_recognition',
              'picture_description',
              'other',
            ],
            labelOf: humaniseKey,
            onChanged: (v) => set(() => purpose = v),
          ),
          const SizedBox(height: 16),
          const AdminLabel('Approved files'),
          const SizedBox(height: 8),
          FutureBuilder<List<_Pick>>(
            future: picks,
            builder: (context, snap) {
              if (snap.hasError) {
                return Text(
                  apiMessage(snap.error!),
                  style: context.type.bodySmall,
                );
              }
              if (!snap.hasData) return const AdminSkeleton(rows: 2);
              final items = snap.data!;
              if (items.isEmpty) {
                return Text(
                  'No approved assets with a file yet.',
                  style: context.type.bodySmall.copyWith(color: context.mf.tx2),
                );
              }
              return Column(
                children: [
                  for (final p in items)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          MfCheckbox(
                            value: chosen.containsKey(p.version.id),
                            onChanged: (v) => set(() {
                              if (v) {
                                chosen[p.version.id] = TextEditingController(
                                  text: '${p.asset.meta['role'] ?? ''}',
                                );
                              } else {
                                chosen.remove(p.version.id)?.dispose();
                              }
                            }),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: AdminCellStack(
                              p.asset.name,
                              '${p.asset.key} · v${p.version.version}',
                            ),
                          ),
                          if (chosen[p.version.id] case final role?)
                            SizedBox(
                              width: 140,
                              child: MfTextField(
                                hint: 'Role',
                                dense: true,
                                controller: role,
                              ),
                            ),
                        ],
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    ),
    onConfirm: () async {
      if (chosen.isEmpty) {
        throw const FormatException('Pick at least one file.');
      }
      await api.createCollection(
        key: key.text.trim(),
        name: name.text.trim(),
        purpose: purpose,
        items: [
          for (final e in chosen.entries)
            (versionId: e.key, role: e.value.text.trim()),
        ],
      );
    },
  );
  key.dispose();
  name.dispose();
  for (final c in chosen.values) {
    c.dispose();
  }
  if (ok) {
    ref.invalidate(adminCollectionsProvider);
    if (context.mounted) showMfToast(context, 'Draft collection saved');
  }
}
