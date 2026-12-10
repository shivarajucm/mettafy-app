import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/utils/dialer.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/resources_repository.dart';

/// ── Crisis resources ───────────────────────────────────────────────────────
class CrisisResourcesCard extends ConsumerWidget {
  const CrisisResourcesCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final lines = ref.watch(crisisResourcesProvider);
    return MfCard(
      padding: const EdgeInsets.all(20),
      borderColor: c.coral,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const MfIconTile(Symbols.emergency, tone: MfTone.coral),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(
                        l.profNeedHelpNow,
                        style: context.type.section,
                      ),
                    ),
                    Text(
                      l.profFreeOnEveryPlan,
                      style: context.type.bodySmall.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (final line in lines)
            MfListRow(
              title: l.profCrisisLine(line.name, line.number),
              subtitle: line.detail,
              chevron: false,
              trailing: MfIconButton(
                icon: Symbols.call,
                label: l.profCallLine(line.name, line.number),
                onPressed: () =>
                    dialNumber(context, line.number, name: line.name),
              ),
            ),
          const SizedBox(height: 8),
          MfButton(
            label: l.profOpenHelpNow,
            icon: Symbols.favorite,
            expand: true,
            onPressed: () => context.push(Routes.crisis),
          ),
        ],
      ),
    );
  }
}

/// ── Topic chips ────────────────────────────────────────────────────────────
class ResourceTopicChips extends ConsumerWidget {
  const ResourceTopicChips({super.key, this.wrap = false});

  /// Wrap on wide screens; scroll sideways on phones.
  final bool wrap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final f = ref.watch(resourceFilterProvider);
    final chips = [
      for (final t in ResourceTopic.values)
        MfChip(
          label: t.label,
          selected: f.topic == t,
          onTap: () => ref.read(resourceFilterProvider.notifier).setTopic(t),
        ),
    ];
    if (wrap) return Wrap(spacing: 8, runSpacing: 8, children: chips);
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: chips.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (_, i) => chips[i],
      ),
    );
  }
}

/// ── Guide card ─────────────────────────────────────────────────────────────
class GuideCard extends StatelessWidget {
  const GuideCard({super.key, required this.guide});
  final Guide guide;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final g = guide;
    return MfCard(
      padding: EdgeInsets.zero,
      clip: true,
      onTap: () => showGuide(context, g),
      semanticLabel: l.profGuideLabel(g.title, g.minutes),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MfArtPanel(
            art: g.art,
            height: 88,
            animate: false,
            padding: const EdgeInsets.all(16),
            child: Align(
              alignment: AlignmentDirectional.topStart,
              child: Row(
                children: [
                  MfIcon(g.icon, color: Colors.white),
                  const Spacer(),
                  MfBadge(g.topic.label, onImage: true),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(g.title, style: context.type.cardTitle),
                const SizedBox(height: 4),
                Text(
                  g.summary,
                  style: context.type.bodySmall.copyWith(color: c.tx2),
                ),
                const SizedBox(height: 8),
                Text(
                  _readLine(g),
                  style: context.type.caption.copyWith(color: c.tx2),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// "5 min read"
String _readLine(Guide g) => l10n.profMinRead(g.minutes);

/// Opens a guide in a sheet (a centred panel on wide screens).
void showGuide(BuildContext context, Guide g) {
  showMfSheet<void>(
    context,
    title: g.title,
    scrollable: true,
    builder: (ctx) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(_readLine(g), style: ctx.type.caption.copyWith(color: ctx.mf.tx2)),
        const SizedBox(height: 12),
        for (final p in g.body) ...[
          Text(p, style: ctx.type.body),
          const SizedBox(height: 12),
        ],
        Text(
          ctx.l10n.profNotMedicalAdvice,
          style: ctx.type.caption.copyWith(color: ctx.mf.tx2),
        ),
        const SizedBox(height: 16),
        MfButton.secondary(
          label: ctx.l10n.profClose,
          expand: true,
          onPressed: () => Navigator.pop(ctx),
        ),
      ],
    ),
  );
}

/// ── FAQs ────────────────────────────────────────────────────────────────────
class FaqList extends ConsumerWidget {
  const FaqList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final faqs = ref.watch(faqsProvider);
    return MfCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Column(
        children: [
          for (var i = 0; i < faqs.length; i++) ...[
            if (i > 0) const MfDivider(),
            _FaqTile(faq: faqs[i]),
          ],
        ],
      ),
    );
  }
}

class _FaqTile extends StatefulWidget {
  const _FaqTile({required this.faq});
  final Faq faq;

  @override
  State<_FaqTile> createState() => _FaqTileState();
}

class _FaqTileState extends State<_FaqTile> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          expanded: _open,
          child: MfPressable(
            onTap: () => setState(() => _open = !_open),
            semanticLabel: widget.faq.q,
            pressScale: 1,
            borderRadius: BorderRadius.circular(MfRadius.dense),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 52),
              child: Row(
                children: [
                  Expanded(
                    child: Text(widget.faq.q, style: context.type.cardTitle),
                  ),
                  const SizedBox(width: 8),
                  AnimatedRotation(
                    turns: _open ? .5 : 0,
                    duration: context.motion(MfMotion.component),
                    child: MfIcon(Symbols.expand_more, size: 20, color: c.tx2),
                  ),
                ],
              ),
            ),
          ),
        ),
        AnimatedSize(
          duration: context.motion(MfMotion.component),
          curve: MfMotion.standard,
          alignment: Alignment.topCenter,
          child: _open
              ? Padding(
                  padding: const EdgeInsetsDirectional.only(bottom: 16),
                  child: Text(
                    widget.faq.a,
                    style: context.type.bodySmall.copyWith(color: c.tx2),
                  ),
                )
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }
}

/// Empty search result.
class NoGuidesFound extends ConsumerWidget {
  const NoGuidesFound({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => MfEmptyState(
    icon: Symbols.search_off,
    title: context.l10n.profNoGuidesTitle,
    body: context.l10n.profNoGuidesBody,
    action: context.l10n.profClearSearch,
    onAction: () => ref.read(resourceFilterProvider.notifier).clear(),
  );
}
