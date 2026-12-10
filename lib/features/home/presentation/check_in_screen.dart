import '../../engage/data/engage_api.dart';
import '../../engage/presentation/shared/reflection_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../app/router/routes.dart';
import '../../../core/api/api_client.dart';
import '../../../core/responsive/responsive_layout.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/home_repository.dart';
import 'mobile/check_in_mobile.dart';
import 'shared/check_in_parts.dart';
import 'web/check_in_web.dart';
import '../../../core/i18n/i18n.dart';

/// Route `/check-in` · daily wellbeing check-in: mood (needed), energy,
/// sleep and stress (optional) and a private note. Save → toast → Home;
/// when the note asks for urgent support, crisis contacts come first.
class CheckInScreen extends ConsumerStatefulWidget {
  const CheckInScreen({super.key});

  @override
  ConsumerState<CheckInScreen> createState() => _CheckInScreenState();
}

class _CheckInScreenState extends ConsumerState<CheckInScreen> {
  // Reopening today's check-in shows what was saved, ready to adjust.
  late CheckInDraft _draft = _fromSaved(ref.read(todayCheckInProvider).value);
  bool _touched = false;
  bool _saving = false;

  CheckInDraft _fromSaved(CheckInEntry? saved) => saved == null
      ? CheckInDraft(mood: ref.read(todayMoodProvider))
      : CheckInDraft(
          mood: saved.mood,
          energy: saved.energy,
          sleep: saved.sleep,
          stress: saved.stress,
          note: saved.note,
        );

  @override
  void initState() {
    super.initState();
    // Opened before today's check-in arrived: fill it in if untouched.
    ref.listenManual(todayCheckInProvider, (_, next) {
      if (!_touched && next.hasValue && mounted) {
        setState(() => _draft = _fromSaved(next.value));
      }
    });
  }

  void _set(CheckInDraft d) => setState(() {
    _touched = true;
    _draft = d;
  });

  Future<void> _save() async {
    final mood = _draft.mood;
    if (mood == null || _saving) return;
    setState(() => _saving = true);
    try {
      final saved = await ref
          .read(todayCheckInProvider.notifier)
          .save(
            CheckInEntry(
              at: DateTime.now(),
              mood: mood,
              energy: _draft.energy,
              sleep: _draft.sleep,
              stress: _draft.stress,
              note: _draft.note.trim(),
            ),
          );
      if (!mounted) return;
      setState(() => _saving = false);
      if (saved.needsSupport) {
        // Support comes first; the check-in is already saved.
        await showCheckInSupport(context, saved.resources);
        return;
      }
      final saidMood = context.l10n.homeCheckInSavedMood(mood.label);
      ref.invalidate(engageHomeProvider);
      await reflectThenLeave(
        context,
        ref.read(engageApiProvider).reflection(),
        fallback: () {
          showMfToast(context, saidMood);
          context.go(Routes.home);
        },
      );
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      showMfToast(context, e.message, icon: Symbols.error);
    }
  }

  void _cancel() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(Routes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final actions = CheckInActions(
      onMood: (m) => _set(_draft.copyWith(mood: m)),
      onScale: (s, v) => _set(switch (s) {
        CheckInScale.energy => _draft.copyWith(energy: v),
        CheckInScale.sleep => _draft.copyWith(sleep: v),
        CheckInScale.stress => _draft.copyWith(stress: v),
      }),
      onNote: (v) {
        _touched = true;
        _draft = _draft.copyWith(note: v);
      },
      onSave: _save,
      onCancel: _cancel,
      saving: _saving,
    );
    return ResponsiveLayout(
      mobile: (_) => CheckInMobile(draft: _draft, actions: actions),
      web: (_) => CheckInWeb(draft: _draft, actions: actions),
    );
  }
}
