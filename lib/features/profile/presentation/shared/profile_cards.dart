import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/session/app_session.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../care/data/care_repository.dart'
    show
        careAppointmentsProvider,
        careNowProvider,
        carePlanProvider,
        relativeDay;
import '../../data/preferences_repository.dart' show profilePrefsSyncProvider;
import '../../../billing/presentation/billing_widgets.dart';
import '../../data/profile_repository.dart';
import 'general_panels.dart';
import 'settings_sections.dart';
import 'settings_widgets.dart';

/// ── Person summary ──────────────────────────────────────────────────────────
class PersonSummaryCard extends ConsumerWidget {
  const PersonSummaryCard({super.key, this.wide = false});
  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final s = ref.watch(sessionProvider);
    final p = ref.watch(profileProvider);
    // Restores accessibility choices from the account (see the provider).
    ref.watch(profilePrefsSyncProvider);
    final plan = ref.watch(planProvider);
    return MfCard(
      padding: EdgeInsets.all(wide ? 24 : 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              MfAvatar(s.initials, size: 72),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(s.fullName, style: context.type.h3),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      p.email,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.type.bodySmall.copyWith(color: c.tx2),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        if (plan == Plan.premium)
                          const ProBadge()
                        else
                          MfBadge(l.profFreePlan),
                        if (p.memberSince != null)
                          MfBadge(l.profSince(formatDate(p.memberSince!))),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: MfButton.secondary(
                  label: l.profEditProfile,
                  icon: Symbols.edit,
                  onPressed: () {
                    ref
                        .read(settingsSectionProvider.notifier)
                        .set(SettingsSection.account);
                    context.go(Routes.settings);
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: MfButton.secondary(
                  label: l.profPrivacyButton,
                  icon: Symbols.shield_person,
                  onPressed: () => context.go(Routes.privacy),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// ── Goals ──────────────────────────────────────────────────────────────────
class GoalsCard extends ConsumerWidget {
  const GoalsCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final goals = ref.watch(goalsProvider);
    return MfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MfSectionHeader(
            l.profYourGoals,
            action: l.profEdit,
            onAction: () => _edit(context, ref),
          ),
          const SizedBox(height: 4),
          Text(
            l.profGoalsBody,
            style: context.type.bodySmall.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 12),
          if (goals.isEmpty)
            Text(l.profGoalsEmpty, style: context.type.bodySmall)
          else
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final g in WellbeingGoal.values)
                  if (goals.contains(g))
                    MfChip(
                      label: g.label,
                      icon: g.icon,
                      small: true,
                      onTap: () => _edit(context, ref),
                    ),
              ],
            ),
        ],
      ),
    );
  }

  static void _edit(BuildContext context, WidgetRef ref) {
    showMfSheet<void>(
      context,
      title: context.l10n.profGoalsSheetTitle,
      scrollable: true,
      builder: (ctx) => Consumer(
        builder: (ctx, ref, _) {
          final goals = ref.watch(goalsProvider);
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                ctx.l10n.profGoalsSheetBody,
                style: ctx.type.bodySmall.copyWith(color: ctx.mf.tx2),
              ),
              const SizedBox(height: 12),
              for (final g in WellbeingGoal.values) ...[
                MfOption(
                  label: g.label,
                  icon: g.icon,
                  selected: goals.contains(g),
                  onTap: () async {
                    try {
                      await ref.read(goalsProvider.notifier).toggle(g);
                    } on ApiException catch (e) {
                      if (ctx.mounted) showMfToast(ctx, e.message);
                    }
                  },
                ),
                const SizedBox(height: 8),
              ],
              const SizedBox(height: 8),
              MfButton(
                label: ctx.l10n.profDone,
                expand: true,
                onPressed: () => Navigator.pop(ctx),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// ── Quick links ────────────────────────────────────────────────────────────
class CareLinksCard extends ConsumerWidget {
  const CareLinksCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final now = ref.watch(careNowProvider);
    final next =
        ref
            .watch(careAppointmentsProvider)
            .where(
              (a) =>
                  a.status != AppointmentStatus.cancelled &&
                  a.status != AppointmentStatus.completed &&
                  a.start.add(Duration(minutes: a.minutes)).isAfter(now),
            )
            .toList()
          ..sort((a, b) => a.start.compareTo(b.start));
    final plan = ref.watch(carePlanProvider);
    final appt = next.firstOrNull;
    return SettingsGroup(
      title: l.profYourCare,
      children: [
        MfListRow(
          title: l.profAppointments,
          subtitle: appt == null
              ? l.profNothingBooked
              : l.profNextAppointment(
                  relativeDay(appt.start, now),
                  localDate('h:mm a').format(appt.start).toLowerCase(),
                  appt.professional.name,
                ),
          icon: Symbols.calendar_month,
          iconTone: MfTone.coral,
          onTap: () => context.go(Routes.appointments),
        ),
        MfListRow(
          title: l.profCarePlan,
          subtitle: plan == null
              ? l.profCarePlanNone
              : l.profSharedBy(plan.author.name),
          icon: Symbols.fact_check,
          iconTone: MfTone.coral,
          onTap: () => context.go(Routes.carePlan),
        ),
        MfListRow(
          title: l.profFindProfessional,
          subtitle: l.profFindProfessionalSub,
          icon: Symbols.person_search,
          iconTone: MfTone.coral,
          onTap: () => context.go(Routes.care),
        ),
      ],
    );
  }
}

class MoreLinksCard extends StatelessWidget {
  const MoreLinksCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return SettingsGroup(
      title: l.profMore,
      children: [
        MfListRow(
          title: l.profResourcesTitle,
          subtitle: l.profResourcesLinkSub,
          icon: Symbols.menu_book,
          onTap: () => context.go(Routes.resources),
        ),
        MfListRow(
          title: l.profSettingsTitle,
          subtitle: l.profSettingsLinkSub,
          icon: Symbols.settings,
          onTap: () => context.go(Routes.settings),
        ),
        MfListRow(
          title: l.profHelpNow,
          subtitle: l.profHelpNowSubtitle,
          icon: Symbols.emergency,
          iconTone: MfTone.coral,
          onTap: () => context.push(Routes.crisis),
        ),
      ],
    );
  }
}

/// ── Appearance ─────────────────────────────────────────────────────────────
class AppearanceCard extends StatelessWidget {
  const AppearanceCard({super.key});

  @override
  Widget build(BuildContext context) => MfCard(
    padding: const EdgeInsets.all(20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MfSectionHeader(context.l10n.profAppearance),
        const SizedBox(height: 12),
        const ThemeModeSwitch(),
      ],
    ),
  );
}

/// ── Sign out ───────────────────────────────────────────────────────────────
class SignOutButton extends ConsumerWidget {
  const SignOutButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => MfButton.secondary(
    label: context.l10n.profSignOut,
    icon: Symbols.logout,
    expand: true,
    onPressed: () async {
      final ok = await showMfConfirm(
        context,
        title: context.l10n.profSignOutTitle,
        body: context.l10n.profSignOutBody,
        confirm: context.l10n.profSignOut,
      );
      if (ok == true && context.mounted) {
        ref.read(sessionProvider.notifier).signOut();
        context.go(Routes.welcome);
      }
    },
  );
}
