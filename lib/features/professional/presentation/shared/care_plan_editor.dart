import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/pro_providers.dart';
import '../../domain/pro_models.dart';
import 'pro_format.dart';
import 'pro_ui.dart';

/// Care plan authoring for one client: goals, follow-up tasks and whether
/// the plan is visible in the client's app. Shrink-wraps, so it can sit in
/// any scrolling column (Care Plans screen, client profile tab).
class CarePlanEditor extends ConsumerWidget {
  const CarePlanEditor({super.key, required this.clientId});

  final String clientId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final plan = ref.watch(carePlansProvider)[clientId];
    final client = ref.watch(proClientProvider(clientId));
    final n = ref.read(carePlansProvider.notifier);
    final first = client?.firstName ?? 'the client';

    if (plan == null) {
      return MfEmptyState(
        icon: Symbols.fact_check,
        title: 'No care plan yet',
        body:
            'Write goals and follow-up tasks with $first. Nothing is visible to them until you choose to share the plan.',
        action: 'Create care plan',
        onAction: () => n.create(clientId),
      );
    }

    final consentPaused = client != null && !client.consent.canSee;

    final header = MfCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const SourceBadge(
                DataSource.clinicianDiagnosis,
                text: 'Written by clinician',
              ),
              MfBadge(
                plan.shared ? 'Shared with client' : 'Draft · not shared',
                tone: plan.shared ? MfTone.coral : MfTone.neutral,
                icon: plan.shared ? Symbols.visibility : Symbols.visibility_off,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Semantics(header: true, child: Text(plan.title, style: t.h3)),
          const SizedBox(height: 4),
          Text(
            'Updated ${ProFormat.date(plan.updated)}'
            '${plan.reviewOn == null ? '' : ' · Review on ${ProFormat.date(plan.reviewOn!)}'}',
            style: t.caption.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: c.sf2,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Shared with client', style: t.cardTitle),
                      const SizedBox(height: 2),
                      Text(
                        'Visible in $first’s app. The AI companion can read a shared plan and can never change it.',
                        style: t.bodySmall.copyWith(color: c.tx2),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                MfToggle(
                  value: plan.shared,
                  label: 'Share care plan with $first',
                  onChanged: (v) {
                    n.setShared(clientId, v);
                    showMfToast(
                      context,
                      v
                          ? 'Care plan shared with $first'
                          : 'Care plan hidden from $first',
                    );
                  },
                ),
              ],
            ),
          ),
          if (consentPaused) ...[
            const SizedBox(height: 12),
            PrivacyNote(
              '$first has paused sharing data with you. The plan is yours to write and stays editable; $first sees it only in their own app, and you will not see their progress until sharing resumes.',
              icon: Symbols.pause_circle,
            ),
          ],
        ],
      ),
    );

    final goals = ProSection(
      title: 'Goals',
      trailing: MfButton.ghost(
        label: 'Add goal',
        icon: Symbols.add,
        size: MfButtonSize.dense,
        onPressed: () async {
          final g = await showMfModal<CareGoal>(
            context,
            title: 'Add goal',
            builder: (_) => const _GoalForm(),
          );
          if (g != null) n.addGoal(clientId, g);
        },
      ),
      child: plan.goals.isEmpty
          ? Text(
              'No goals yet. Agree one or two with $first.',
              style: t.bodySmall.copyWith(color: c.tx2),
            )
          : Column(
              children: [
                for (var i = 0; i < plan.goals.length; i++)
                  ProListLine(
                    first: i == 0,
                    child: _GoalRow(
                      goal: plan.goals[i],
                      onRemove: () => n.removeGoal(clientId, plan.goals[i].id),
                    ),
                  ),
              ],
            ),
    );

    final tasks = ProSection(
      title: 'Follow-up tasks',
      trailing: MfButton.ghost(
        label: 'Add task',
        icon: Symbols.add,
        size: MfButtonSize.dense,
        onPressed: () async {
          final task = await showMfModal<CareTask>(
            context,
            title: 'Add task',
            builder: (_) => const _TaskForm(),
          );
          if (task != null) n.addTask(clientId, task);
        },
      ),
      gap: 4,
      child: plan.tasks.isEmpty
          ? Text('No tasks yet.', style: t.bodySmall.copyWith(color: c.tx2))
          : Column(
              children: [
                for (var i = 0; i < plan.tasks.length; i++)
                  ProListLine(
                    first: i == 0,
                    child: _TaskRow(
                      task: plan.tasks[i],
                      shared: plan.shared,
                      onToggle: () => n.toggleTask(clientId, plan.tasks[i].id),
                      onVisible: () =>
                          n.toggleTaskVisible(clientId, plan.tasks[i].id),
                      onRemove: () => n.removeTask(clientId, plan.tasks[i].id),
                    ),
                  ),
              ],
            ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        header,
        const SizedBox(height: 24),
        goals,
        const SizedBox(height: 24),
        tasks,
        const SizedBox(height: 12),
        const PrivacyNote(
          'Changes are saved as you go and written to the audit trail with your name.',
          icon: Symbols.history,
        ),
      ],
    );
  }
}

class _GoalRow extends StatelessWidget {
  const _GoalRow({required this.goal, required this.onRemove});
  final CareGoal goal;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final pct = (goal.progress * 100).round();
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(goal.title, style: t.bodySmall.w6),
              Text(goal.measure, style: t.caption.copyWith(color: c.tx2)),
              const SizedBox(height: 8),
              MfProgressBar(
                value: goal.progress,
                label: 'Client-reported progress, $pct percent',
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  const SourceBadge(
                    DataSource.userReported,
                    text: 'Client-reported progress',
                  ),
                  const Spacer(),
                  Text(
                    '$pct%',
                    style: t.caption.copyWith(color: c.tx2).tabular,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        MfIconButton(
          icon: Symbols.delete,
          label: 'Remove goal ${goal.title}',
          size: 36,
          iconSize: 20,
          color: c.tx2,
          onPressed: onRemove,
        ),
      ],
    );
  }
}

class _TaskRow extends StatelessWidget {
  const _TaskRow({
    required this.task,
    required this.shared,
    required this.onToggle,
    required this.onVisible,
    required this.onRemove,
  });
  final CareTask task;
  final bool shared;
  final VoidCallback onToggle;
  final VoidCallback onVisible;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final visible = task.visibleToClient;
    return Row(
      children: [
        Semantics(
          label: task.title,
          child: MfCheckbox(value: task.done, onChanged: (_) => onToggle()),
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                task.title,
                style: t.bodySmall.w5.copyWith(
                  color: task.done ? c.tx2 : c.tx,
                  decoration: task.done ? TextDecoration.lineThrough : null,
                ),
              ),
              Text(
                '${task.owner.label} · ${task.due}'
                '${visible ? (shared ? ' · Client can see' : ' · Visible once shared') : ' · Only you'}',
                style: t.caption.copyWith(color: c.tx2),
              ),
            ],
          ),
        ),
        MfIconButton(
          icon: visible ? Symbols.visibility : Symbols.visibility_off,
          label: visible
              ? 'Hide ${task.title} from client'
              : 'Show ${task.title} to client',
          size: 36,
          iconSize: 20,
          color: visible ? c.pri : c.tx3,
          onPressed: onVisible,
        ),
        MfIconButton(
          icon: Symbols.delete,
          label: 'Remove task ${task.title}',
          size: 36,
          iconSize: 20,
          color: c.tx2,
          onPressed: onRemove,
        ),
      ],
    );
  }
}

class _GoalForm extends StatefulWidget {
  const _GoalForm();
  @override
  State<_GoalForm> createState() => _GoalFormState();
}

class _GoalFormState extends State<_GoalForm> {
  final _title = TextEditingController();
  final _measure = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _title.dispose();
    _measure.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MfTextField(
          label: 'Goal',
          hint: 'For example, wind down within 30 minutes',
          controller: _title,
          error: _error,
          autofocus: true,
        ),
        const SizedBox(height: 12),
        MfTextField(
          label: 'How you will both know',
          hint: 'For example, on 5 of 7 nights, self-reported',
          controller: _measure,
        ),
        const SizedBox(height: 20),
        MfButton(
          label: 'Add goal',
          onPressed: () {
            if (_title.text.trim().isEmpty) {
              setState(() => _error = 'Give the goal a short name');
              return;
            }
            Navigator.pop(
              context,
              CareGoal(
                id: 'g${DateTime.now().microsecondsSinceEpoch}',
                title: _title.text.trim(),
                measure: _measure.text.trim().isEmpty
                    ? 'Agreed with the client'
                    : _measure.text.trim(),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _TaskForm extends StatefulWidget {
  const _TaskForm();
  @override
  State<_TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends State<_TaskForm> {
  final _title = TextEditingController();
  final _due = TextEditingController();
  TaskOwner _owner = TaskOwner.client;
  bool _visible = true;
  String? _error;

  @override
  void dispose() {
    _title.dispose();
    _due.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.type;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MfTextField(
          label: 'Task',
          hint: 'For example, repeat mood check',
          controller: _title,
          error: _error,
          autofocus: true,
        ),
        const SizedBox(height: 12),
        Text('Who does it', style: t.label),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          children: [
            for (final o in TaskOwner.values)
              MfChip(
                label: o.label,
                small: true,
                selected: _owner == o,
                onTap: () => setState(() => _owner = o),
              ),
          ],
        ),
        const SizedBox(height: 12),
        MfTextField(
          label: 'When',
          hint: 'Daily, Due 20 Dec…',
          controller: _due,
        ),
        const SizedBox(height: 12),
        MfToggleRow(
          title: 'Visible to client',
          description: 'Shown in their app when the plan is shared.',
          value: _visible,
          onChanged: (v) => setState(() => _visible = v),
        ),
        const SizedBox(height: 20),
        MfButton(
          label: 'Add task',
          onPressed: () {
            if (_title.text.trim().isEmpty) {
              setState(() => _error = 'Describe the task');
              return;
            }
            Navigator.pop(
              context,
              CareTask(
                id: 't${DateTime.now().microsecondsSinceEpoch}',
                title: _title.text.trim(),
                owner: _owner,
                due: _due.text.trim().isEmpty ? 'No date' : _due.text.trim(),
                visibleToClient: _visible,
              ),
            );
          },
        ),
      ],
    );
  }
}
