import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../app/router/routes.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/i18n/i18n.dart';
import '../../../core/responsive/breakpoints.dart';
import '../../../core/responsive/responsive_layout.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/care_repository.dart';
import 'shared/care_widgets.dart';

/// Route `/care-plan` · clinician-authored plan, read-only for the person.
/// Ticking one of your own tasks tracks progress; it never changes the plan
/// (blueprint §10.3 step 7).
class CarePlanScreen extends ConsumerWidget {
  const CarePlanScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plan = ref.watch(carePlanProvider);
    final wide = context.isWide;
    final l = context.l10n;

    if (plan == null) {
      final empty = MfEmptyState(
        icon: Symbols.fact_check,
        tone: MfTone.coral,
        title: l.careNoPlanTitle,
        body: l.careNoPlanBody,
        action: l.careFindAProfessional,
        onAction: () => context.go(Routes.care),
      );
      return wide
          ? Padding(
              padding: EdgeInsets.all(MfBreakpoints.margin(context.mfSize)),
              child: MfContentWidth(max: 640, child: empty),
            )
          : MfPhonePage(
              topBar: MfTopBar(title: l.careCarePlan),
              children: [empty],
            );
    }

    final author = _AuthorCard(plan: plan);
    final summary = _SummaryCard(plan: plan);
    final goals = _GoalsCard(plan: plan);
    const tasks = _TasksCard();
    final review = _ReviewCard(plan: plan);
    final between = _BetweenCard(plan: plan);

    if (!wide) {
      final items = [author, summary, goals, tasks, review, between];
      return MfPhonePage(
        topBar: MfTopBar(
          title: l.careCarePlan,
          onBack: () => context.canPop()
              ? context.pop()
              : context.go(Routes.appointments),
        ),
        children: [
          for (var i = 0; i < items.length; i++)
            MfRise(index: i, child: items[i]),
        ],
      );
    }

    final pad = MfBreakpoints.margin(context.mfSize);
    return SingleChildScrollView(
      padding: EdgeInsets.all(pad),
      child: MfContentWidth(
        max: 1120,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MfRise(
              child: MfPageHeader(
                title: l.careYourCarePlan,
                subtitle: l.carePlanWebSubtitle(plan.author.name),
                breadcrumbs: [l.careAppointmentsTitle, l.careCarePlan],
              ),
            ),
            const SizedBox(height: 24),
            LayoutBuilder(
              builder: (context, box) {
                if (box.maxWidth < 820) {
                  final items = [
                    author,
                    summary,
                    goals,
                    tasks,
                    review,
                    between,
                  ];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var i = 0; i < items.length; i++) ...[
                        if (i > 0) const SizedBox(height: 16),
                        MfRise(index: i + 1, child: items[i]),
                      ],
                    ],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          MfRise(index: 1, child: summary),
                          const SizedBox(height: 16),
                          MfRise(index: 2, child: goals),
                          const SizedBox(height: 16),
                          const MfRise(index: 3, child: tasks),
                        ],
                      ),
                    ),
                    const SizedBox(width: 24),
                    SizedBox(
                      width: 360,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          MfRise(index: 1, child: author),
                          const SizedBox(height: 16),
                          MfRise(index: 2, child: review),
                          const SizedBox(height: 16),
                          MfRise(index: 3, child: between),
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
    );
  }
}

class _AuthorCard extends StatelessWidget {
  const _AuthorCard({required this.plan});
  final CarePlan plan;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final p = plan.author;
    final l = context.l10n;
    return MfCard(
      padding: const EdgeInsets.all(20),
      borderColor: c.coral,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              MfBadge(
                l.careWrittenByClinician,
                tone: MfTone.coral,
                icon: Symbols.clinical_notes,
              ),
              MfBadge(l.careReadOnly, icon: Symbols.lock),
            ],
          ),
          const SizedBox(height: 16),
          MergeSemantics(
            child: Row(
              children: [
                MfAvatar(p.initials, coral: true),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(p.name, style: t.cardTitle),
                      Text(
                        l.careKindUpdated(p.kind.label, plan.updated),
                        style: t.caption.copyWith(color: c.tx2),
                      ),
                    ],
                  ),
                ),
                if (p.verified) const VerifiedMark(),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            l.careOnlyAuthorCanChange(p.shortName),
            style: t.bodySmall.copyWith(color: c.tx2),
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.plan});
  final CarePlan plan;

  @override
  Widget build(BuildContext context) {
    final t = context.type;
    return MfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CareHeading(context.l10n.careThePlan),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final f in plan.focus) MfBadge(f, tone: MfTone.primary),
            ],
          ),
          const SizedBox(height: 12),
          Text(plan.summary, style: t.body),
          const SizedBox(height: 8),
          Text(
            context.l10n.careInAuthorsWords(plan.author.shortName),
            style: t.caption.copyWith(color: context.mf.tx2),
          ),
        ],
      ),
    );
  }
}

class _GoalsCard extends StatelessWidget {
  const _GoalsCard({required this.plan});
  final CarePlan plan;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CareHeading(context.l10n.careGoalsFourWeeks),
          const SizedBox(height: 8),
          for (final g in plan.goals)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MfIcon(Symbols.flag, size: 20, color: c.coralt),
                  const SizedBox(width: 12),
                  Expanded(child: Text(g, style: context.type.body)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _TasksCard extends ConsumerWidget {
  const _TasksCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final tasks = ref.watch(carePlanTasksProvider);
    final n = ref.read(carePlanTasksProvider.notifier);
    final plan = ref.watch(carePlanProvider)!;
    final done = tasks.where((x) => x.forYou && x.done).length;
    final mine = tasks.where((x) => x.forYou).length;
    final l = context.l10n;

    return MfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: CareHeading(l.careFollowUpTasks)),
              Text(
                l.careTasksDoneOf(done, mine),
                style: t.caption.copyWith(color: c.tx2),
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (final task in tasks)
            DecoratedBox(
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: c.bd)),
              ),
              child: task.forYou
                  ? MfPressable(
                      onTap: () => n.toggle(task.id),
                      selected: task.done,
                      pressScale: .99,
                      semanticLabel: l.careTaskMineSemantics(
                        task.title,
                        task.due,
                        task.done ? 'true' : 'false',
                      ),
                      borderRadius: BorderRadius.circular(12),
                      child: _TaskRow(
                        lead: MfCheckbox(value: task.done),
                        title: task.title,
                        sub: l.careTaskYouDue(task.due),
                        done: task.done,
                        trailing: task.route == null
                            ? null
                            : MfIconButton(
                                icon: Symbols.arrow_forward,
                                label: l.careOpenTask(task.title),
                                onPressed: () => context.go(task.route!),
                              ),
                      ),
                    )
                  : Semantics(
                      label: l.careTaskTheirsSemantics(
                        task.title,
                        plan.author.shortName,
                        task.due,
                      ),
                      child: ExcludeSemantics(
                        child: _TaskRow(
                          lead: MfIcon(Symbols.stethoscope, color: c.coralt),
                          title: task.title,
                          sub: l.careTaskNameDue(
                            plan.author.shortName,
                            task.due,
                          ),
                        ),
                      ),
                    ),
            ),
          const SizedBox(height: 8),
          Text(l.careTickingNote, style: t.caption.copyWith(color: c.tx2)),
        ],
      ),
    );
  }
}

class _TaskRow extends StatelessWidget {
  const _TaskRow({
    required this.lead,
    required this.title,
    required this.sub,
    this.done = false,
    this.trailing,
  });
  final Widget lead;
  final String title, sub;
  final bool done;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 56),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            SizedBox(width: 24, child: Center(child: lead)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: context.type.bodySmall.w5.copyWith(
                      color: done ? c.tx2 : c.tx,
                      decoration: done ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  Text(sub, style: context.type.caption.copyWith(color: c.tx2)),
                ],
              ),
            ),
            ?trailing,
          ],
        ),
      ),
    );
  }
}

class _ReviewCard extends ConsumerWidget {
  const _ReviewCard({required this.plan});
  final CarePlan plan;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final now = ref.watch(careNowProvider);
    final p = plan.author;
    final l = context.l10n;
    // An upcoming booking with the author on or after the review week.
    final booked = ref
        .watch(appointmentsByTabProvider(AppointmentTab.upcoming))
        .where(
          (a) =>
              a.professional.id == p.id &&
              !a.start.isBefore(
                plan.nextReview.subtract(const Duration(days: 3)),
              ),
        )
        .firstOrNull;
    return MfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const MfIconTile(Symbols.event_repeat, tone: MfTone.coral),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.careNextReview.toUpperCase(),
                      style: t.eyebrow.copyWith(color: c.coralt),
                    ),
                    Text(plan.nextReviewLabel, style: t.cardTitle),
                    Text(
                      booked == null
                          ? l.careReviewNotBooked(
                              relativeDay(plan.nextReview, now),
                            )
                          : l.careBookedFor(formatShort(booked.start)),
                      style: t.caption.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          booked == null
              ? MfButton(
                  label: l.careFindATime,
                  expand: true,
                  onPressed: () => context.go(Routes.book(p.id)),
                )
              : MfButton.secondary(
                  label: l.careViewAppointment,
                  expand: true,
                  onPressed: () => context.go(Routes.appointment(booked.id)),
                ),
        ],
      ),
    );
  }
}

class _BetweenCard extends StatelessWidget {
  const _BetweenCard({required this.plan});
  final CarePlan plan;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final l = context.l10n;
    return MfCard(
      variant: MfCardVariant.soft,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CareHeading(l.careBetweenSessions),
          const SizedBox(height: 8),
          for (final s in plan.betweenSessions)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text(s, style: t.bodySmall),
            ),
          const SizedBox(height: 8),
          MfButton.secondary(
            label: l.careHelpNow,
            icon: Symbols.support,
            expand: true,
            onPressed: () => context.go(Routes.crisis),
          ),
          const SizedBox(height: 8),
          Text(
            l.careQuestionsAboutPlan,
            style: t.caption.copyWith(color: c.tx2),
          ),
        ],
      ),
    );
  }
}
