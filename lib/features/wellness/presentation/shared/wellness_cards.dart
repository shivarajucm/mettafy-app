import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/i18n/i18n.dart';
import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/wellness_catalog.dart';
import '../../data/wellness_state.dart';
import '../../../billing/presentation/pro_benefits.dart';
import 'wellness_states.dart';

/// Opens the right immersive room for an activity: guided breathing gets the
/// breathing circle, the wind-down checklist lives on Sleep, everything else
/// opens the player.
///
/// A Pro session a free member can't open explains what Pro adds instead.
void startActivity(BuildContext context, Activity a) {
  if (a.locked) {
    showProSheet(context, ProFeature.library);
    return;
  }
  if (a.id == windDownChecklistId) {
    context.go(Routes.sleep);
  } else if (a.category == ActivityCategory.breathing &&
      a.formats.contains(ActivityFormat.guided)) {
    context.push(Routes.breathingSession(a.id));
  } else {
    context.push(Routes.player(a.id));
  }
}

/// "Yoga · 15 min · Beginner · chair option" (Explore list meta).
String wellnessMeta(Activity a) {
  final audioOnly =
      a.formats.length == 1 && a.formats.first == ActivityFormat.audio;
  return [
    a.category.label,
    l10n.wellMinutesShort(a.minutes),
    if (audioOnly) l10n.wellMetaAudioTranscript else a.level,
    if (a.chairFriendly)
      l10n.wellMetaChairOption
    else if (a.eyesOpen)
      l10n.wellMetaEyesOpen,
  ].join(' · ');
}

String formatLabel(Activity a) {
  if (a.formats.contains(ActivityFormat.video)) return l10n.wellFormatVideo;
  if (a.formats.contains(ActivityFormat.audio)) return l10n.wellFormatAudio;
  if (a.formats.contains(ActivityFormat.guided)) return l10n.wellFormatGuided;
  return l10n.wellFormatReadShort;
}

/// Square gradient cover used in lists (no motion: lists stay quiet).
class ActivityThumb extends StatelessWidget {
  const ActivityThumb(
    this.activity, {
    super.key,
    this.size = 72,
    this.radius = 16,
  });
  final Activity activity;
  final double size;
  final double radius;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SizedBox.square(
      dimension: size,
      child: MfArtPanel(
        art: activity.art,
        image: activity.cover,
        imageShade: 0,
        imageScrim: MfImageScrim.none,
        legibility: activity.cover == null,
        radius: radius,
        height: size,
        animate: false,
        padding: EdgeInsets.zero,
        child: activity.cover != null
            ? null
            : Center(
                child: MfIcon(
                  activity.icon,
                  size: size * .36,
                  color: Colors.white.withValues(alpha: .9),
                ),
              ),
      ),
    ),
  );
}

/// Explore list row (.card.hov.row): cover, title, meta, chevron.
class ActivityRowCard extends StatelessWidget {
  const ActivityRowCard(this.activity, {super.key, this.meta, this.onTap});
  final Activity activity;
  final String? meta;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final m = meta ?? wellnessMeta(activity);
    return MfCard(
      onTap: onTap ?? () => context.push(Routes.activity(activity.id)),
      semanticLabel: context.l10n.wellItemSemantic(activity.title, m),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          ActivityThumb(activity),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        activity.title,
                        style: context.type.cardTitle,
                      ),
                    ),
                    if (activity.pro) ...[
                      const SizedBox(width: 8),
                      const ProBadge(),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Text(m, style: context.type.caption.copyWith(color: c.tx2)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          MfIcon(Symbols.chevron_right, color: c.tx2),
        ],
      ),
    );
  }
}

/// Web grid card: cover on top, title, meta and option badges below.
class ActivityCoverCard extends ConsumerWidget {
  const ActivityCoverCard(this.activity, {super.key});
  final Activity activity;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final saved = ref.watch(savedActivitiesProvider).contains(activity.id);
    return MfCard(
      onTap: () => context.push(Routes.activity(activity.id)),
      semanticLabel: context.l10n.wellItemSemantic(
        activity.title,
        wellnessMeta(activity),
      ),
      padding: EdgeInsets.zero,
      clip: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ExcludeSemantics(
            child: MfArtPanel(
              art: activity.art,
              image: activity.cover,
              height: 128,
              animate: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      MfBadge(activity.category.label, onImage: true),
                      if (activity.pro) ...[
                        const SizedBox(width: 6),
                        MfBadge(
                          context.l10n.billProBadge,
                          onImage: true,
                          icon: Symbols.workspace_premium,
                        ),
                      ],
                      const Spacer(),
                      if (saved)
                        const MfIcon(
                          Symbols.bookmark,
                          size: 20,
                          color: Colors.white,
                          fill: true,
                        ),
                    ],
                  ),
                  if (activity.cover == null)
                    MfIcon(activity.icon, size: 28, color: Colors.white),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity.title,
                  style: context.type.cardTitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  [
                    l10n.wellMinutesShort(activity.minutes),
                    formatLabel(activity),
                    activity.level,
                  ].join(' · '),
                  style: context.type.caption.copyWith(color: c.tx2),
                ),
                if (activity.chairFriendly || activity.eyesOpen) ...[
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      if (activity.chairFriendly)
                        MfBadge(
                          context.l10n.wellBadgeChairOption,
                          tone: MfTone.primary,
                        ),
                      if (activity.eyesOpen)
                        MfBadge(
                          context.l10n.wellBadgeEyesOpen,
                          tone: MfTone.primary,
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Category tile on Explore (.art 112 px, radius 20).
class CategoryTile extends StatelessWidget {
  const CategoryTile({
    super.key,
    required this.label,
    required this.icon,
    required this.art,
    required this.onTap,
    this.height = 112,
    this.caption,
    this.image,
  });

  final String label;
  final IconData icon;
  final MfArt art;

  /// Picture for the tile (a representative session's cover); null = gradient.
  final String? image;
  final VoidCallback onTap;
  final double height;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    final br = BorderRadius.circular(MfRadius.card);
    return MfPressable(
      onTap: onTap,
      semanticLabel: caption == null
          ? label
          : context.l10n.wellTileSemantic(label, caption!),
      borderRadius: br,
      child: ExcludeSemantics(
        child: MfArtPanel(
          art: art,
          image: image,
          imageShade: .22,
          radius: MfRadius.card,
          height: height,
          animate: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MfIcon(icon, color: Colors.white),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: context.type.cardTitle.copyWith(color: Colors.white),
                  ),
                  if (caption != null)
                    Text(
                      caption!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.type.caption.copyWith(
                        color: Colors.white.withValues(alpha: .85),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Explore's four doors, in the canvas order. Each shows the cover of a
/// representative session (picked for a darker image, so white text reads).
class CategoryGrid extends ConsumerWidget {
  const CategoryGrid({super.key, this.wide = false});
  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    String? cover(String id) => ref.watch(catalogActivityProvider(id))?.cover;
    final l = context.l10n;
    final tiles = [
      CategoryTile(
        label: l.wellCatYoga,
        image: cover('gentle-evening-flow'),
        icon: Symbols.sports_gymnastics,
        art: MfArt.brand,
        caption: wide ? l.wellTileYogaCaption : null,
        height: wide ? 140 : 112,
        onTap: () => context.go('${Routes.library}?cat=yoga'),
      ),
      CategoryTile(
        label: l.wellCatMeditation,
        image: cover('loving-kindness-hard-days'),
        icon: Symbols.self_improvement,
        art: MfArt.meditation,
        caption: wide ? l.wellTileMeditationCaption : null,
        height: wide ? 140 : 112,
        onTap: () => context.go('${Routes.library}?cat=meditation'),
      ),
      CategoryTile(
        label: l.wellCatBreathing,
        image: cover('one-minute-reset'),
        icon: Symbols.air,
        art: MfArt.breath,
        caption: wide ? l.wellTileBreathingCaption : null,
        height: wide ? 140 : 112,
        onTap: () => context.go(Routes.breathing),
      ),
      CategoryTile(
        label: l.wellSleepStressTitle,
        image: cover('sleep-story'),
        icon: Symbols.bedtime,
        art: MfArt.sleep,
        caption: wide ? l.wellTileSleepCaption : null,
        height: wide ? 140 : 112,
        onTap: () => context.go(Routes.sleep),
      ),
    ];
    return LayoutBuilder(
      builder: (context, box) {
        final cols = box.maxWidth >= 720 ? 4 : 2;
        final gap = wide ? 16.0 : 12.0;
        final w = (box.maxWidth - gap * (cols - 1)) / cols;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [for (final t in tiles) SizedBox(width: w, child: t)],
        );
      },
    );
  }
}

/// Duration, level and option badges on a session detail.
class ActivityBadges extends StatelessWidget {
  const ActivityBadges(this.activity, {super.key});
  final Activity activity;

  @override
  Widget build(BuildContext context) {
    final a = activity;
    final l = context.l10n;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        if (a.pro) const ProBadge(),
        MfBadge(l.wellMinutesShort(a.minutes)),
        MfBadge(a.level),
        if (a.chairFriendly)
          MfBadge(l.wellBadgeChairOption, tone: MfTone.primary),
        if (a.eyesOpen)
          MfBadge(l.wellBadgeEyesOpenOption, tone: MfTone.primary),
        if (a.formats.contains(ActivityFormat.video))
          MfBadge(l.wellBadgeCaptions)
        else if (a.formats.contains(ActivityFormat.audio))
          MfBadge(l.wellBadgeTranscript),
      ],
    );
  }
}

/// "Suggested because…" — every recommendation explains itself.
class SuggestedBecause extends StatelessWidget {
  const SuggestedBecause(this.reason, {super.key});
  final String reason;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MfCard(
      variant: MfCardVariant.soft,
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MfIcon(Symbols.auto_awesome, size: 20, color: c.pri),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              reason.startsWith('Suggested')
                  ? reason
                  : context.l10n.wellSuggestedBecause(
                      '${reason[0].toLowerCase()}${reason.substring(1)}',
                    ),
              style: context.type.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}

/// Section with a 17 px title and a muted paragraph (.col.g8 > .st + .bs.t2).
class DetailSection extends StatelessWidget {
  const DetailSection({super.key, required this.title, this.body, this.child});
  final String title;
  final String? body;
  final Widget? child;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Semantics(header: true, child: Text(title, style: context.type.section)),
      const SizedBox(height: 8),
      if (body != null)
        Text(
          body!,
          style: context.type.bodySmall.copyWith(color: context.mf.tx2),
        ),
      ?child,
    ],
  );
}

/// Numbered steps or poses.
class StepsList extends StatelessWidget {
  const StepsList(this.steps, {super.key});
  final List<String> steps;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Column(
      children: [
        for (var i = 0; i < steps.length; i++)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: c.soft,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Text(
                    '${i + 1}',
                    style: context.type.caption.copyWith(
                      color: c.pri,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(child: Text(steps[i], style: context.type.bodySmall)),
              ],
            ),
          ),
      ],
    );
  }
}

/// Alternatives offered on detail: eyes-open, chair-based or shorter.
class AlternativesList extends ConsumerWidget {
  const AlternativesList(this.activity, {super.key});
  final Activity activity;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final alts = ref.watch(alternativesProvider(activity.id));
    if (alts.isEmpty) return const SizedBox.shrink();
    return Column(
      children: [
        for (var i = 0; i < alts.length; i++) ...[
          if (i > 0) const MfDivider(),
          MfListRow(
            title: alts[i].title,
            subtitle: wellnessMeta(alts[i]),
            leading: ActivityThumb(alts[i], size: 40, radius: 12),
            onTap: () => context.pushReplacement(Routes.activity(alts[i].id)),
          ),
        ],
      ],
    );
  }
}

/// Reviewer and instructor line (blueprint §5.5).
class ReviewedBy extends StatelessWidget {
  const ReviewedBy(this.activity, {super.key});
  final Activity activity;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const MfIconTile(Symbols.verified, size: MfTileSize.small),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(activity.instructor, style: context.type.cardTitle),
              if (activity.reviewedBy.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(
                  activity.reviewedBy,
                  style: context.type.caption.copyWith(color: c.tx2),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// Footnote on every planning screen.
class WellnessFootnote extends StatelessWidget {
  const WellnessFootnote({super.key});

  @override
  Widget build(BuildContext context) => Text(
    context.l10n.wellFootnote,
    textAlign: TextAlign.center,
    style: context.type.caption.copyWith(color: context.mf.tx3),
  );
}

/// Horizontally scrolling chip row that bleeds to the page edge on phones.
class ChipRow extends StatelessWidget {
  const ChipRow({super.key, required this.children, this.bleed = 0});
  final List<Widget> children;
  final double bleed;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    clipBehavior: Clip.none,
    padding: EdgeInsets.symmetric(horizontal: bleed),
    child: Row(
      children: [
        for (var i = 0; i < children.length; i++) ...[
          if (i > 0) const SizedBox(width: 8),
          children[i],
        ],
      ],
    ),
  );
}

/// Opens the saved sessions sheet (Explore · bookmark).
Future<void> showSavedSheet(BuildContext context) => showMfSheet<void>(
  context,
  title: context.l10n.wellSavedSessions,
  scrollable: true,
  builder: (ctx) => Consumer(
    builder: (ctx, ref, _) {
      final saved = ref.watch(savedActivitiesProvider);
      final all = ref.watch(wellnessCatalogProvider);
      final items = all.where((a) => saved.contains(a.id)).toList();
      if (all.isEmpty) return const CatalogLoadState();
      if (items.isEmpty) {
        return MfEmptyState(
          icon: Symbols.bookmark,
          title: ctx.l10n.wellNothingSaved,
          body: ctx.l10n.wellNothingSavedBody,
        );
      }
      return Column(
        children: [
          for (final a in items)
            MfListRow(
              title: a.title,
              subtitle: wellnessMeta(a),
              leading: ActivityThumb(a, size: 40, radius: 12),
              onTap: () {
                Navigator.pop(ctx);
                context.push(Routes.activity(a.id));
              },
            ),
        ],
      );
    },
  ),
);
