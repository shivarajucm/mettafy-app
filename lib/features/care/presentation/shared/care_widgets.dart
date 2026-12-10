import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/care_repository.dart';
import '../../../billing/data/billing_models.dart';
import '../../../safety/data/crisis_line.dart';

/// Pieces used by both the phone and the wide layouts of the care feature.
/// Coral marks everything human.

IconData modeIcon(CareMode m) => switch (m) {
  CareMode.video => Symbols.videocam,
  CareMode.audio => Symbols.call,
  CareMode.inPerson => Symbols.location_on,
  CareMode.chat => Symbols.chat,
};

/// Heading text marked as a header for screen readers.
class CareHeading extends StatelessWidget {
  const CareHeading(this.text, {super.key, this.style, this.textAlign});
  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) => Semantics(
    header: true,
    child: Text(
      text,
      style: style ?? context.type.section,
      textAlign: textAlign,
    ),
  );
}

/// Verified tick with an accessible label.
class VerifiedMark extends StatelessWidget {
  const VerifiedMark({super.key, this.size = 20});
  final double size;

  @override
  Widget build(BuildContext context) => MfIcon(
    Symbols.verified,
    size: size,
    color: context.mf.pri,
    fill: true,
    label: context.l10n.careCredentialsVerified,
  );
}

// ── Result card ────────────────────────────────────────────────────────────

class ProfessionalCard extends ConsumerWidget {
  const ProfessionalCard({
    super.key,
    required this.pro,
    required this.onTap,
    this.selected = false,
  });

  final Professional pro;
  final VoidCallback onTap;
  final bool selected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final l = context.l10n;
    return MfCard(
      onTap: onTap,
      selected: selected,
      semanticLabel: l.careProCardSemantics(
        pro.name,
        pro.kind.label,
        pro.kind.cardScope,
        pro.nextSlot,
        pro.languageList,
        formatInr(pro.feeInr),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              MfAvatar(pro.initials, coral: true),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(pro.name, style: t.cardTitle),
                    Text(
                      l.careKindQualification(
                        pro.kind.label,
                        pro.qualification,
                      ),
                      style: t.caption.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
              if (pro.verified) const VerifiedMark(),
            ],
          ),
          const SizedBox(height: 12),
          Text(pro.kind.cardScope, style: t.bodySmall.copyWith(color: c.tx2)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              MfBadge(l.careNextSlot(pro.nextSlot), tone: MfTone.coral),
              MfBadge(pro.languageList),
              MfBadge(formatInr(pro.feeInr)),
            ],
          ),
        ],
      ),
    );
  }
}

// ── "Which professional is right for me" ───────────────────────────────────

class KindGuideCard extends StatelessWidget {
  const KindGuideCard({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    return MfCard(
      variant: MfCardVariant.soft,
      onTap: () => showKindGuide(context),
      semanticLabel: l.careKindGuideCardSemantics,
      child: Row(
        children: [
          MfIcon(Symbols.help, color: c.pri),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.careNotSureWhoToSee, style: context.type.cardTitle),
                Text(
                  l.careKindGuideCardBody,
                  style: context.type.caption.copyWith(color: c.tx2),
                ),
              ],
            ),
          ),
          MfIcon(Symbols.chevron_right, size: 20, color: c.tx2),
        ],
      ),
    );
  }
}

Future<void> showKindGuide(BuildContext context) => showMfSheet<void>(
  context,
  title: context.l10n.careKindGuideTitle,
  scrollable: true,
  builder: (ctx) => const KindGuide(),
);

class KindGuide extends StatelessWidget {
  const KindGuide({super.key, this.onPick});

  /// When set, each kind gets a "See …" button that applies the type filter.
  final ValueChanged<ProfessionalKind>? onPick;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.careKindGuideIntro, style: t.bodySmall.copyWith(color: c.tx2)),
        const SizedBox(height: 16),
        for (final k in ProfessionalKind.values) ...[
          MfCard(
            variant: MfCardVariant.outline,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: CareHeading(k.label, style: t.cardTitle)),
                    MfBadge(
                      k.isClinician ? l.careClinician : l.careNotAClinician,
                      tone: k.isClinician ? MfTone.coral : MfTone.neutral,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                _GuideLine(icon: Symbols.check, text: k.canDo, color: c.okt),
                _GuideLine(icon: Symbols.block, text: k.cannotDo, color: c.tx2),
                _GuideLine(
                  icon: Symbols.lightbulb,
                  text: k.goodWhen,
                  color: c.pri,
                ),
                if (onPick != null) ...[
                  const SizedBox(height: 4),
                  MfButton.ghost(
                    label: l.careSeeKind(k.plural.toLowerCase()),

                    onPressed: () => onPick!(k),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: l.careNeedHelpNowLead,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              TextSpan(
                text: l.careNeedHelpNowBody(crisisLine),
                style: TextStyle(color: c.tx2),
              ),
            ],
          ),
          style: t.bodySmall,
        ),
      ],
    );
  }
}

class _GuideLine extends StatelessWidget {
  const _GuideLine({
    required this.icon,
    required this.text,
    required this.color,
  });
  final IconData icon;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 3),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(top: 1),
          child: MfIcon(icon, size: 18, color: color),
        ),
        const SizedBox(width: 8),
        Expanded(child: Text(text, style: context.type.bodySmall)),
      ],
    ),
  );
}

// ── Filters (sheet on phone, side panel on wide) ───────────────────────────

class CareFiltersPanel extends ConsumerWidget {
  const CareFiltersPanel({super.key, this.showType = false});

  /// The wide layout has no type chip row above results, so it lists type here.
  final bool showType;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final f = ref.watch(careFiltersProvider);
    final n = ref.read(careFiltersProvider.notifier);
    final langs = ref.watch(careLanguagesProvider);
    final l10n = context.l10n;

    Widget group(String label, List<Widget> chips) => Semantics(
      container: true,
      label: label,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CareHeading(label, style: context.type.label),
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 8, children: chips),
        ],
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (showType) ...[
          group(l10n.careFilterProfessional, [
            MfChip(
              label: l10n.careKindAll,
              selected: f.kind == null,
              onTap: () => n.setKind(null),
            ),
            for (final k in ProfessionalKind.values)
              MfChip(
                label: k.label,
                selected: f.kind == k,
                onTap: () => n.setKind(f.kind == k ? null : k),
              ),
          ]),
          const SizedBox(height: 16),
        ],
        group(l10n.careFilterConsultationType, [
          for (final m in [
            CareMode.video,
            CareMode.audio,
            CareMode.inPerson,
            CareMode.chat,
          ])
            MfChip(
              label: m.label,
              selected: f.modes.contains(m),
              onTap: () => n.toggleMode(m),
            ),
        ]),
        const SizedBox(height: 16),
        group(l10n.careFilterLanguage, [
          for (final l in langs)
            MfChip(
              label: l,
              selected: f.languages.contains(l),
              onTap: () => n.toggleLanguage(l),
            ),
        ]),
        const SizedBox(height: 16),
        group(l10n.careFilterWhen, [
          for (final w in CareWhen.values)
            MfChip(
              label: w.label,
              selected: f.when.contains(w),
              onTap: () => n.toggleWhen(w),
            ),
        ]),
        const SizedBox(height: 16),
        group(l10n.careFilterFee, [
          for (final fee in CareFee.values)
            MfChip(
              label: fee.label,
              selected: f.fee == fee,
              onTap: () => n.setFee(fee),
            ),
        ]),
        const SizedBox(height: 16),
        group(l10n.careFilterPreferToSee, [
          MfChip(
            label: l10n.careNoPreference,
            selected: f.gender == null,
            onTap: () => n.setGender(null),
          ),
          MfChip(
            label: l10n.careGenderWoman,
            selected: f.gender == CareGender.woman,
            onTap: () => n.setGender(CareGender.woman),
          ),
          MfChip(
            label: l10n.careGenderMan,
            selected: f.gender == CareGender.man,
            onTap: () => n.setGender(CareGender.man),
          ),
        ]),
      ],
    );
  }
}

Future<void> showCareFilters(BuildContext context) => showMfSheet<void>(
  context,
  scrollable: true,
  builder: (ctx) => Consumer(
    builder: (ctx, ref, _) {
      final count = ref.watch(filteredProfessionalsProvider).length;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: CareHeading(ctx.l10n.careFilters, style: ctx.type.h3),
              ),
              MfButton.ghost(
                label: ctx.l10n.careClearAll,
                onPressed: () =>
                    ref.read(careFiltersProvider.notifier).clearSheet(),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const CareFiltersPanel(),
          const SizedBox(height: 20),
          MfButton(
            label: count == 0
                ? ctx.l10n.careNoMatchesYet
                : ctx.l10n.careShowProfessionals(count),
            size: MfButtonSize.large,
            expand: true,
            onPressed: () => Navigator.of(ctx).pop(),
          ),
        ],
      );
    },
  ),
);

/// "No one matches all of these filters" with one clear way forward.
class NoProfessionalsState extends ConsumerWidget {
  const NoProfessionalsState({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final f = ref.watch(careFiltersProvider);
    final n = ref.read(careFiltersProvider.notifier);
    final active = f.describe;
    final remove = active.isNotEmpty ? active.last : null;
    final l = context.l10n;
    final desc = active.isEmpty
        ? l.careNoResultsQuery(f.query)
        : l.careNoResultsFilters(_joinAnd(active));
    return CareStatePanel(
      icon: Symbols.person_search,
      tone: MfTone.neutral,
      title: l.careNoResultsTitle,
      body: desc,
      primary: remove == null ? l.careClearSearch : l.careRemoveFilter(remove),
      onPrimary: remove == null ? n.clearAll : () => n.removeOne(remove),
      secondary: l.careClearAllFilters,
      onSecondary: n.clearAll,
      compact: true,
    );
  }

  static String _joinAnd(List<String> l) => l.length == 1
      ? l.first
      : l10n.careListAnd(
          l.sublist(0, l.length - 1).join(l10n.careListSeparator),
          l.last,
        );
}

// ── Plain-words state: what happened, what is safe, one way forward ────────

class CareStatePanel extends StatelessWidget {
  const CareStatePanel({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.tone = MfTone.primary,
    this.primary,
    this.onPrimary,
    this.secondary,
    this.onSecondary,
    this.compact = false,
    this.busy = false,
    this.extra,
  });

  final IconData icon;
  final MfTone tone;
  final String title;
  final String body;
  final String? primary;
  final VoidCallback? onPrimary;
  final String? secondary;
  final VoidCallback? onSecondary;
  final bool compact;
  final bool busy;
  final Widget? extra;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Semantics(
      liveRegion: true,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: compact ? 24 : 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MfRise(
              child: MfIconTile(icon, size: MfTileSize.large, tone: tone),
            ),
            const SizedBox(height: 20),
            MfRise(
              index: 1,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 360),
                child: Column(
                  children: [
                    CareHeading(
                      title,
                      style: compact ? context.type.h3 : context.type.h2,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      body,
                      textAlign: TextAlign.center,
                      style: context.type.body.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
            ),
            if (extra != null) ...[
              const SizedBox(height: 20),
              MfRise(index: 2, child: extra!),
            ],
            if (primary != null || secondary != null) ...[
              const SizedBox(height: 24),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 360),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (primary != null)
                      MfButton(
                        label: primary!,
                        size: MfButtonSize.large,
                        loading: busy,
                        onPressed: busy ? null : onPrimary,
                      ),
                    if (secondary != null) ...[
                      const SizedBox(height: 8),
                      MfButton.ghost(label: secondary!, onPressed: onSecondary),
                    ],
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ── Profile sections ───────────────────────────────────────────────────────

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key, required this.pro, this.large = false});
  final Professional pro;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    return Row(
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: c.scoral, width: 4),
          ),
          child: MfAvatar(pro.initials, size: large ? 88 : 72, coral: true),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CareHeading(pro.name, style: large ? t.h1 : t.h2),
              const SizedBox(height: 2),
              Text(pro.kind.label, style: t.body.copyWith(color: c.tx2)),
              const SizedBox(height: 4),
              if (pro.verified)
                Row(
                  children: [
                    MfIcon(
                      Symbols.verified,
                      size: 18,
                      color: c.pri,
                      fill: true,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      context.l10n.careCredentialsVerified,
                      style: t.bodySmall.copyWith(color: c.pri).w6,
                    ),
                  ],
                ),
              if (pro.rating != null) ...[
                const SizedBox(height: 4),
                Text(
                  context.l10n.careRatingSummary(
                    pro.rating!.toStringAsFixed(1),
                    pro.reviews,
                    pro.experienceYears,
                  ),
                  style: t.caption.copyWith(color: c.tx2),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class ScopeCard extends StatelessWidget {
  const ScopeCard({super.key, required this.pro});
  final Professional pro;

  @override
  Widget build(BuildContext context) {
    final k = pro.kind;
    return MfCard(
      variant: MfCardVariant.soft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CareHeading(
            context.l10n.careWhatKindDoes(k.label.toLowerCase()),
            style: context.type.cardTitle,
          ),
          const SizedBox(height: 4),
          Text(k.explainer, style: context.type.bodySmall),
          const SizedBox(height: 8),
          MfLink(
            context.l10n.careCompareKinds,
            onTap: () => showKindGuide(context),
          ),
        ],
      ),
    );
  }
}

class _KV extends StatelessWidget {
  const _KV(this.k, this.v);
  final String k, v;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            k,
            style: context.type.bodySmall.copyWith(color: context.mf.tx2),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              v,
              textAlign: TextAlign.end,
              style: context.type.bodySmall.w5,
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _sepList(List<Widget> items) => Column(
  crossAxisAlignment: CrossAxisAlignment.stretch,
  children: [
    for (var i = 0; i < items.length; i++) ...[
      if (i > 0)
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 5),
          child: MfDivider(),
        ),
      items[i],
    ],
  ],
);

class CredentialsCard extends StatelessWidget {
  const CredentialsCard({super.key, required this.pro});
  final Professional pro;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return MfCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CareHeading(l.careCredentials),
          const SizedBox(height: 10),
          _sepList([
            _KV(l.careQualification, pro.qualification),
            _KV(l.careRegistration, pro.registration),
            _KV(l.careVerifiedByMettafy, pro.verifiedOn),
            _KV(l.careExperience, l.careYears(pro.experienceYears)),
            _KV(l.careLanguages, pro.languageList),
            _KV(l.careBasedIn, l.careBasedInValue(pro.city)),
          ]),
        ],
      ),
    );
  }
}

class ConsultationsCard extends StatelessWidget {
  const ConsultationsCard({super.key, required this.pro});
  final Professional pro;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    return MfCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CareHeading(l.careConsultations),
          const SizedBox(height: 10),
          _sepList([
            for (final m in pro.modes)
              MergeSemantics(
                child: Row(
                  children: [
                    MfIcon(modeIcon(m), color: c.pri),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        l.careModeMinutes(m.label, modeMinutes(pro, m)),
                        style: context.type.body,
                      ),
                    ),
                    Text(
                      formatInr(pro.feeInr),
                      style: context.type.body.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
          ]),
          const SizedBox(height: 10),
          Text(
            l.careFreeCancelBefore(CarePolicy.freeWindowLabel),
            style: context.type.caption.copyWith(color: c.tx2),
          ),
        ],
      ),
    );
  }
}

class AboutCard extends StatelessWidget {
  const AboutCard({super.key, required this.pro});
  final Professional pro;

  @override
  Widget build(BuildContext context) => MfCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CareHeading(context.l10n.careAbout),
        const SizedBox(height: 8),
        Text(pro.bio, style: context.type.body),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final f in pro.focus) MfBadge(f, tone: MfTone.primary),
          ],
        ),
      ],
    ),
  );
}

class NextAvailable extends ConsumerWidget {
  const NextAvailable({super.key, required this.pro, required this.onPick});
  final Professional pro;
  final ValueChanged<DateTime> onPick;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = ref.watch(careNowProvider);
    final next = ref.watch(availabilityProvider).nextDays(pro, now);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CareHeading(context.l10n.careNextAvailable),
        const SizedBox(height: 8),
        if (next.isEmpty)
          Text(
            context.l10n.careNoOpenTimesThreeWeeks,
            style: context.type.bodySmall.copyWith(color: context.mf.tx2),
          )
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final d in next)
                MfChip(label: formatChip(d, now), onTap: () => onPick(d)),
            ],
          ),
      ],
    );
  }
}

class ReviewsSection extends ConsumerWidget {
  const ReviewsSection({super.key, required this.pro});
  final Professional pro;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final reviews = ref.watch(reviewsProvider(pro.id));
    final l = context.l10n;
    return MfCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: CareHeading(l.careWhatPeopleSay)),
              if (pro.rating != null)
                Semantics(
                  label: l.careRatedSemantics('${pro.rating}', pro.reviews),
                  child: ExcludeSemantics(
                    child: Row(
                      children: [
                        MfIcon(
                          Symbols.star,
                          size: 18,
                          color: c.coralt,
                          fill: true,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          l.careRatingShort(
                            pro.rating!.toStringAsFixed(1),
                            pro.reviews,
                          ),
                          style: t.bodySmall.w6,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          Text(l.careReviewsNote, style: t.caption.copyWith(color: c.tx2)),
          const SizedBox(height: 8),
          _sepList([
            for (final r in reviews)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.careQuoted(r.text), style: t.bodySmall),
                    const SizedBox(height: 4),
                    Text(r.when, style: t.caption.copyWith(color: c.tx2)),
                  ],
                ),
              ),
          ]),
        ],
      ),
    );
  }
}

// ── Booking pieces ─────────────────────────────────────────────────────────

/// Step header used in the booking flow ("Booking · step 1 of 3").
class BookingProgress extends StatelessWidget {
  const BookingProgress({super.key, required this.step, required this.total});
  final int step, total;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(
        context.l10n.careBookingStepOf(step, total),
        style: context.type.caption.copyWith(color: context.mf.tx2),
      ),
      const SizedBox(height: 6),
      MfProgressBar(
        value: step / total,
        label: context.l10n.careStepOf(step, total),
      ),
    ],
  );
}

/// Mode tabs, week pills and grouped slots.
class SlotPicker extends ConsumerWidget {
  const SlotPicker({super.key, required this.bkey, this.showModes = true});
  final BookingKey bkey;
  final bool showModes;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final d = ref.watch(bookingProvider(bkey));
    final n = ref.read(bookingProvider(bkey).notifier);
    final pro = n.pro;
    final now = ref.watch(careNowProvider);
    final av = ref.watch(availabilityProvider);
    final today = CareDates.dateOnly(now);
    final days = [
      for (var i = 0; i < 7; i++) d.weekStart.add(Duration(days: i)),
    ];
    final slots = n.slotsFor(d.day);
    final l = context.l10n;
    final groups = <String, List<Slot>>{
      l.careMorning: [
        for (final s in slots)
          if (s.start.hour < 12) s,
      ],
      l.careAfternoon: [
        for (final s in slots)
          if (s.start.hour >= 12 && s.start.hour < 17) s,
      ],
      l.careEvening: [
        for (final s in slots)
          if (s.start.hour >= 17) s,
      ],
    };
    final anyOpen = slots.any((s) => s.open);
    final canPrev = d.weekStart.isAfter(mondayOf(now));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (showModes && pro.modes.length > 1) ...[
          Semantics(
            label: l.careFilterConsultationType,
            container: true,
            child: MfSegmented<CareMode>(
              items: pro.modes,
              value: d.mode,
              labelOf: (m) => m.label,
              onChanged: n.setMode,
            ),
          ),
          const SizedBox(height: 20),
        ],
        Row(
          children: [
            Expanded(
              child: CareHeading(
                localDate('MMMM y').format(d.day),
                style: t.cardTitle,
              ),
            ),
            MfIconButton(
              icon: Symbols.chevron_left,
              label: l.carePreviousWeek,
              onPressed: canPrev ? () => n.shiftWeek(-1) : null,
              color: canPrev ? null : c.tx3,
            ),
            MfIconButton(
              icon: Symbols.chevron_right,
              label: l.careNextWeek,
              onPressed: d.weekStart.difference(today).inDays < 21
                  ? () => n.shiftWeek(1)
                  : null,
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (final day in days)
              Builder(
                builder: (context) {
                  final enabled = !day.isBefore(today) && av.worksOn(pro, day);
                  final open = enabled && n.slotsFor(day).any((s) => s.open);
                  return MfDayPill(
                    weekday: DateFormat('EEE').format(day),
                    day: '${day.day}',
                    enabled: enabled,
                    selected: CareDates.sameDay(day, d.day),
                    dot: open,
                    onTap: () => n.pickDay(day),
                  );
                },
              ),
          ],
        ),
        const SizedBox(height: 4),
        Text(l.careDotMeansOpen, style: t.caption.copyWith(color: c.tx3)),
        const SizedBox(height: 16),
        if (d.takenNotice != null) ...[
          MfBanner(
            icon: Symbols.event_busy,
            tone: MfTone.warn,
            title: l.careSlotJustBooked(formatTime(d.takenNotice!)),
            body: l.careSlotJustBookedBody,
            action: MfIconButton(
              icon: Symbols.close,
              label: l.careDismiss,
              onPressed: n.dismissNotice,
            ),
          ),
          const SizedBox(height: 16),
        ],
        if (d.error != null && d.payment == PaymentStatus.idle) ...[
          MfBanner(
            icon: Symbols.info,
            tone: MfTone.warn,
            title: l.careThatDidntWork,
            body: d.error!,
          ),
          const SizedBox(height: 16),
        ],
        AnimatedSwitcher(
          duration: context.motion(MfMotion.component),
          child: KeyedSubtree(
            key: ValueKey(d.day),
            child: !anyOpen
                ? Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: MfBanner(
                      icon: Symbols.event_busy,
                      tone: MfTone.neutral,
                      title: l.careNoTimesLeftOn(
                        DateFormat('EEEE').format(d.day),
                      ),
                      body: l.carePickDayWithDot,
                    ),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final g in groups.entries)
                        if (g.value.isNotEmpty) ...[
                          Text(
                            g.key.toUpperCase(),
                            style: t.eyebrow.copyWith(color: c.tx2),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              for (final s in g.value)
                                SlotChip(
                                  slot: s,
                                  selected: d.slot == s.start,
                                  onTap: () => n.pickSlot(s.start),
                                ),
                            ],
                          ),
                          const SizedBox(height: 16),
                        ],
                    ],
                  ),
          ),
        ),
        Text(l.careTimesInIst, style: t.caption.copyWith(color: c.tx2)),
      ],
    );
  }
}

/// Time slot chip; taken slots are struck through and announced as booked.
class SlotChip extends StatelessWidget {
  const SlotChip({
    super.key,
    required this.slot,
    required this.selected,
    this.onTap,
  });
  final Slot slot;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final label = formatTime(slot.start);
    if (slot.taken) {
      return Semantics(
        label: context.l10n.careSlotBookedSemantics(label),
        child: ExcludeSemantics(
          child: Container(
            height: 44,
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 16),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: c.sf2,
              borderRadius: BorderRadius.circular(MfRadius.pill),
            ),
            child: Text(
              label,
              style: context.type.body.copyWith(
                fontSize: 14,
                color: c.tx3,
                decoration: TextDecoration.lineThrough,
              ),
            ),
          ),
        ),
      );
    }
    return MfChip(label: label, selected: selected, onTap: onTap);
  }
}

/// Per-item consent: the person chooses what the professional can see.
class ShareConsentCard extends StatelessWidget {
  const ShareConsentCard({
    super.key,
    required this.pro,
    required this.settings,
    required this.onToggle,
    this.title,
  });

  final Professional pro;
  final ShareSettings settings;
  final ValueChanged<ShareItem> onToggle;

  /// Defaults to "Share before the session".
  final String? title;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MfCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CareHeading(title ?? context.l10n.careShareBeforeSession),
          const SizedBox(height: 4),
          for (final i in ShareItem.values)
            ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: MfToggleRow(
                title: i.label,
                description: i.description,
                value: settings.has(i),
                onChanged: (_) => onToggle(i),
              ),
            ),
          const SizedBox(height: 4),
          Text(
            context.l10n.careShareConsentNote(pro.shortName),
            style: context.type.caption.copyWith(color: c.tx2),
          ),
        ],
      ),
    );
  }
}

/// Avatar + "Dr. [Name] · Psychiatrist" + a detail line.
class ProSummaryCard extends StatelessWidget {
  const ProSummaryCard({super.key, required this.pro, required this.detail});
  final Professional pro;
  final String detail;

  @override
  Widget build(BuildContext context) => MfCard(
    child: MergeSemantics(
      child: Row(
        children: [
          MfAvatar(pro.initials, coral: true),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.careNameKind(pro.name, pro.kind.label),
                  style: context.type.cardTitle,
                ),
                Text(
                  detail,
                  style: context.type.bodySmall.copyWith(color: context.mf.tx2),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class FeeBreakdown extends StatelessWidget {
  const FeeBreakdown({super.key, required this.fee, this.quote});
  final int fee;

  /// With Mettafy Pro: the saving and what the member pays.
  final ConsultQuote? quote;

  @override
  Widget build(BuildContext context) {
    final t = context.type;
    final l = context.l10n;
    Widget row(String k, String v, {bool strong = false}) => MergeSemantics(
      child: Row(
        children: [
          Expanded(
            child: Text(
              k,
              style: strong
                  ? t.body.w6
                  : t.body.copyWith(color: context.mf.tx2),
            ),
          ),
          Text(v, style: strong ? t.body.w6 : t.body),
        ],
      ),
    );
    return MfCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          row(l.careConsultationFee, formatInr(fee)),
          if ((quote?.proSavingInr ?? 0) > 0) ...[
            const SizedBox(height: 10),
            row(
              l.careProSaving,
              l.careMinusAmount(formatInr(quote!.proSavingInr)),
            ),
          ],
          const SizedBox(height: 10),
          row(l.careTaxesAndCharges, l.careIncluded),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: MfDivider(),
          ),
          row(l.careYouPay, formatInr(quote?.youPayInr ?? fee), strong: true),
          if ((quote?.proSavingInr ?? 0) > 0) ...[
            const SizedBox(height: 6),
            Text(
              l.careProSavingNote,
              style: t.caption.copyWith(color: context.mf.tx2),
            ),
          ],
        ],
      ),
    );
  }
}

// ── Appointment card (Components page) ─────────────────────────────────────

class AppointmentCard extends ConsumerWidget {
  const AppointmentCard({
    super.key,
    required this.appointment,
    this.onTap,
    this.selected = false,
  });

  final Appointment appointment;
  final VoidCallback? onTap;
  final bool selected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final a = appointment;
    final p = a.professional;
    final now = ref.watch(careNowProvider);
    final tab = tabOf(a, now);
    final open = joinOpen(a, now);
    final details = onTap ?? () => context.go(Routes.appointment(a.id));
    final feedbackGiven = ref.watch(feedbackProvider).containsKey(a.id);
    final l = context.l10n;

    final badge = switch ((a.status, tab)) {
      (AppointmentStatus.pendingPayment, _) => MfBadge(
        l.carePaymentPending,
        tone: MfTone.warn,
      ),
      (AppointmentStatus.cancelled, _) => MfBadge(l.careStatusCancelled),
      (_, AppointmentTab.past) => MfBadge(
        l.careStatusCompleted,
        tone: MfTone.ok,
      ),
      _ => null,
    };

    return MfCard(
      selected: selected,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MergeSemantics(
            child: Row(
              children: [
                MfIconTile(
                  modeIcon(a.mode),
                  tone: tab == AppointmentTab.cancelled
                      ? MfTone.neutral
                      : MfTone.coral,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(formatShort(a.start), style: t.cardTitle),
                      Text(
                        l.careModeMinutesName(a.mode.label, a.minutes, p.name),
                        style: t.caption.copyWith(color: c.tx2),
                      ),
                    ],
                  ),
                ),
                ?badge,
              ],
            ),
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, box) {
              final (Widget main, Widget side) = switch (tab) {
                AppointmentTab.upcoming => (
                  a.status == AppointmentStatus.pendingPayment
                      ? MfButton(label: l.careCheckPayment, onPressed: details)
                      : MfButton(
                          label: open
                              ? l.careJoinNow
                              : l.careJoinOpensBefore(
                                  CarePolicy.joinEarly.inMinutes,
                                ),
                          icon: open ? Symbols.videocam : null,
                          onPressed: open
                              ? () => context.go(Routes.consultation(a.id))
                              : null,
                        ),
                  MfButton.secondary(label: l.careDetails, onPressed: details),
                ),
                AppointmentTab.past => (
                  feedbackGiven
                      ? MfButton.secondary(
                          label: l.careBookAgain,
                          onPressed: () => context.go(Routes.book(p.id)),
                        )
                      : MfButton.secondary(
                          label: l.careGiveFeedback,
                          onPressed: () => context.go(Routes.feedback(a.id)),
                        ),
                  MfButton.ghost(label: l.careDetails, onPressed: details),
                ),
                AppointmentTab.cancelled => (
                  MfButton.secondary(
                    label: l.careBookAnotherTime,
                    onPressed: () => context.go(Routes.book(p.id)),
                  ),
                  MfButton.ghost(label: l.careDetails, onPressed: details),
                ),
              };
              // Narrow cards stack the actions so labels never truncate.
              if (box.maxWidth < 340) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [main, const SizedBox(height: 8), side],
                );
              }
              return Row(
                children: [
                  Expanded(child: main),
                  const SizedBox(width: 8),
                  side,
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

/// Empty list per tab.
class AppointmentsEmpty extends StatelessWidget {
  const AppointmentsEmpty({super.key, required this.tab});
  final AppointmentTab tab;

  @override
  Widget build(BuildContext context) => switch (tab) {
    AppointmentTab.upcoming => MfEmptyState(
      icon: Symbols.calendar_month,
      tone: MfTone.coral,
      title: context.l10n.careEmptyUpcomingTitle,
      body: context.l10n.careEmptyUpcomingBody,
      action: context.l10n.careFindAProfessional,
      onAction: () => context.go(Routes.care),
    ),
    AppointmentTab.past => MfEmptyState(
      icon: Symbols.history,
      tone: MfTone.neutral,
      title: context.l10n.careEmptyPastTitle,
      body: context.l10n.careEmptyPastBody,
    ),
    AppointmentTab.cancelled => MfEmptyState(
      icon: Symbols.event_busy,
      tone: MfTone.neutral,
      title: context.l10n.careEmptyCancelledTitle,
      body: context.l10n.careEmptyCancelledBody,
    ),
  };
}
