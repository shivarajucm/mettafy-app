import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/utils/dialer.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/home_repository.dart';
import '../../../../core/i18n/i18n.dart';

/// The person's answers on the daily check-in before they save.
@immutable
class CheckInDraft {
  const CheckInDraft({
    this.mood,
    this.energy,
    this.sleep,
    this.stress,
    this.note = '',
  });

  final Mood? mood;
  final int? energy;
  final int? sleep;
  final int? stress;
  final String note;

  bool get canSave => mood != null;

  CheckInDraft copyWith({
    Mood? mood,
    int? energy,
    int? sleep,
    int? stress,
    String? note,
  }) => CheckInDraft(
    mood: mood ?? this.mood,
    energy: energy ?? this.energy,
    sleep: sleep ?? this.sleep,
    stress: stress ?? this.stress,
    note: note ?? this.note,
  );
}

/// The three optional scales of the check-in.
enum CheckInScale {
  energy(Symbols.bolt),
  sleep(Symbols.bedtime),
  stress(Symbols.spa);

  const CheckInScale(this.icon);
  final IconData icon;

  String get question => switch (this) {
    CheckInScale.energy => l10n.homeScaleEnergyQuestion,
    CheckInScale.sleep => l10n.homeScaleSleepQuestion,
    CheckInScale.stress => l10n.homeScaleStressQuestion,
  };

  /// Option labels; the saved value is the index.
  List<String> get options => switch (this) {
    CheckInScale.energy => [
      l10n.homeEnergyLow,
      l10n.homeEnergySteady,
      l10n.homeEnergyHigh,
    ],
    CheckInScale.sleep => [
      l10n.homeSleepPoorly,
      l10n.homeSleepLightly,
      l10n.homeSleepOkay,
      l10n.homeSleepWell,
    ],
    CheckInScale.stress => [
      l10n.homeStressVeryLittle,
      l10n.homeStressSome,
      l10n.homeStressQuiteALot,
    ],
  };
}

/// Callbacks shared by the phone and web layouts.
class CheckInActions {
  const CheckInActions({
    required this.onMood,
    required this.onScale,
    required this.onNote,
    required this.onSave,
    required this.onCancel,
    this.saving = false,
  });

  final ValueChanged<Mood> onMood;
  final void Function(CheckInScale scale, int value) onScale;
  final ValueChanged<String> onNote;
  final VoidCallback onSave;
  final VoidCallback onCancel;

  /// Save is in flight: the button shows its spinner.
  final bool saving;
}

int? checkInValue(CheckInDraft d, CheckInScale s) => switch (s) {
  CheckInScale.energy => d.energy,
  CheckInScale.sleep => d.sleep,
  CheckInScale.stress => d.stress,
};

/// Mood card (.card · "How are you right now?" + five mood buttons).
class CheckInMoodCard extends StatelessWidget {
  const CheckInMoodCard({
    super.key,
    required this.draft,
    required this.actions,
  });
  final CheckInDraft draft;
  final CheckInActions actions;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    context.l10n.homeMoodQuestion,
                    style: context.type.section,
                  ),
                ),
              ),
              AnimatedSwitcher(
                duration: context.motion(MfMotion.component),
                child: Text(
                  draft.mood?.label ?? context.l10n.homeChooseOne,
                  key: ValueKey(draft.mood),
                  style: context.type.bodySmall.copyWith(
                    color: draft.mood == null ? c.tx2 : c.pri,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          MfMoodPicker(value: draft.mood, onChanged: actions.onMood),
        ],
      ),
    );
  }
}

/// One optional scale as a row of chips. Nothing is pre-selected.
class CheckInScaleSection extends StatelessWidget {
  const CheckInScaleSection({
    super.key,
    required this.scale,
    required this.value,
    required this.onChanged,
  });

  final CheckInScale scale;
  final int? value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            MfIcon(scale.icon, size: 20, color: c.pri),
            const SizedBox(width: 8),
            Expanded(
              child: Semantics(
                header: true,
                child: Text(scale.question, style: context.type.cardTitle),
              ),
            ),
            Text(
              context.l10n.homeOptional,
              style: context.type.caption.copyWith(color: c.tx3),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final (i, label) in scale.options.indexed)
              MfChip(
                label: label,
                selected: value == i,
                onTap: () => onChanged(i),
              ),
          ],
        ),
      ],
    );
  }
}

/// Energy, sleep and stress in one card, separated by hairlines.
class CheckInScalesCard extends StatelessWidget {
  const CheckInScalesCard({
    super.key,
    required this.draft,
    required this.actions,
  });
  final CheckInDraft draft;
  final CheckInActions actions;

  @override
  Widget build(BuildContext context) {
    return MfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final s in CheckInScale.values) ...[
            if (s.index > 0) ...[
              const SizedBox(height: 16),
              const MfDivider(),
              const SizedBox(height: 16),
            ],
            CheckInScaleSection(
              scale: s,
              value: checkInValue(draft, s),
              onChanged: (v) => actions.onScale(s, v),
            ),
          ],
        ],
      ),
    );
  }
}

/// Optional private note.
class CheckInNoteCard extends StatelessWidget {
  const CheckInNoteCard({
    super.key,
    required this.draft,
    required this.actions,
  });
  final CheckInDraft draft;
  final CheckInActions actions;

  @override
  Widget build(BuildContext context) {
    return MfCard(
      padding: const EdgeInsets.all(20),
      child: MfTextField(
        label: context.l10n.homeNoteLabel,
        hint: context.l10n.homeNoteHint,
        helper: context.l10n.homeNoteHelper,
        initialValue: draft.note,
        onChanged: actions.onNote,
        maxLines: 5,
        minLines: 3,
        keyboardType: TextInputType.multiline,
      ),
    );
  }
}

/// Reassurance line under the form.
class CheckInPrivacyNote extends StatelessWidget {
  const CheckInPrivacyNote({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MfCard(
      variant: MfCardVariant.soft,
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MfIcon(Symbols.lock, size: 20, color: c.pri),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              context.l10n.homeCheckInPrivacy,
              style: context.type.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}

/// Shown after saving when the note asks for urgent support (safety tier 1):
/// crisis contacts to call now, the full crisis page, then Home.
Future<void> showCheckInSupport(
  BuildContext context,
  List<SupportContact> contacts,
) => showMfSheet<void>(
  context,
  title: context.l10n.homeSupportSheetTitle,
  scrollable: true,
  builder: (ctx) => CheckInSupport(contacts: contacts),
);

class CheckInSupport extends StatelessWidget {
  const CheckInSupport({super.key, required this.contacts});
  final List<SupportContact> contacts;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    return Semantics(
      liveRegion: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l.homeSupportSheetBody, style: context.type.body),
          const SizedBox(height: 16),
          for (final r in contacts) ...[
            MfCard(
              variant: MfCardVariant.soft,
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  MfIcon(Symbols.call, size: 20, color: c.coral),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${r.name} · ${r.number}',
                          style: context.type.cardTitle,
                        ),
                        if (r.detail.isNotEmpty)
                          Text(
                            r.detail,
                            style: context.type.caption.copyWith(color: c.tx2),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  MfButton(
                    label: l.homeCall,
                    size: MfButtonSize.dense,
                    onPressed: () =>
                        dialNumber(context, r.number, name: r.name),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],
          const SizedBox(height: 8),
          MfButton.secondary(
            label: l.homeMoreHelp,
            icon: Symbols.support,
            expand: true,
            onPressed: () {
              Navigator.of(context).pop();
              context.go(Routes.crisis);
            },
          ),
          const SizedBox(height: 8),
          MfButton.ghost(
            label: l.homeBackToHome,
            expand: true,
            onPressed: () {
              Navigator.of(context).pop();
              context.go(Routes.home);
            },
          ),
          const SizedBox(height: 8),
          Text(
            l.homeNotEmergency,
            textAlign: TextAlign.center,
            style: context.type.caption.copyWith(color: c.tx3),
          ),
        ],
      ),
    );
  }
}
