import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/preferences_repository.dart';
import 'settings_widgets.dart';

/// Settings → Accessibility: text size with a live preview, motion,
/// captions and transcripts, contrast and haptics.
class AccessibilityPanel extends ConsumerWidget {
  const AccessibilityPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final a = ref.watch(a11yPrefsProvider);
    // Applies app-wide at once and saves to the account.
    void upd(A11yPrefs Function(A11yPrefs) f) =>
        ref.read(accessibilitySaverProvider.notifier).update(f);
    final systemReduce = context.reduceMotion;
    final idx = textScaleSteps
        .indexOf(a.textScale)
        .clamp(0, textScaleSteps.length - 1);

    return PanelColumn(
      children: [
        SettingsGroup(
          title: l.profA11yTextSize,
          padding: const EdgeInsets.all(16),
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _TextPreview(scale: a.textScale),
                const SizedBox(height: 16),
                Row(
                  children: [
                    MfIcon(Symbols.text_decrease, size: 20, color: c.tx2),
                    Expanded(
                      child: SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          activeTrackColor: c.pri,
                          inactiveTrackColor: c.sf2,
                          thumbColor: c.pri,
                          overlayColor: c.pri.withValues(alpha: .12),
                          activeTickMarkColor: c.onpri,
                          inactiveTickMarkColor: c.bd2,
                        ),
                        child: Slider(
                          value: idx.toDouble(),
                          min: 0,
                          max: (textScaleSteps.length - 1).toDouble(),
                          divisions: textScaleSteps.length - 1,
                          label: l.profPercent((a.textScale * 100).round()),
                          semanticFormatterCallback: (v) => l.profPercentSpoken(
                            (textScaleSteps[v.round()] * 100).round(),
                          ),
                          onChanged: (v) => upd(
                            (p) => p.copyWith(
                              textScale: textScaleSteps[v.round()],
                            ),
                          ),
                        ),
                      ),
                    ),
                    MfIcon(Symbols.text_increase, size: 20, color: c.tx2),
                  ],
                ),
                Text(
                  a.textScale == 1.0
                      ? l.profA11yScaleNoteDefault((a.textScale * 100).round())
                      : l.profA11yScaleNote((a.textScale * 100).round()),
                  style: context.type.caption.copyWith(color: c.tx2),
                ),
              ],
            ),
          ],
        ),
        SettingsGroup(
          title: l.profA11yMotion,
          children: [
            MfToggleRow(
              title: l.profA11yReduceMotion,
              description: systemReduce
                  ? l.profA11yReduceMotionSystem
                  : l.profA11yReduceMotionBody,
              icon: Symbols.animation,
              value: a.reduceMotion || systemReduce,
              onChanged: (v) => upd((p) => p.copyWith(reduceMotion: v)),
            ),
            MfToggleRow(
              title: l.profA11yBreathCount,
              description: l.profA11yBreathCountBody,
              icon: Symbols.air,
              value: a.breathCount,
              onChanged: (v) => upd((p) => p.copyWith(breathCount: v)),
            ),
          ],
        ),
        SettingsGroup(
          title: l.profA11yHearing,
          children: [
            MfToggleRow(
              title: l.profA11yCaptions,
              description: l.profA11yCaptionsBody,
              icon: Symbols.closed_caption,
              value: a.captions,
              onChanged: (v) => upd((p) => p.copyWith(captions: v)),
            ),
            MfToggleRow(
              title: l.profA11yTranscripts,
              description: l.profA11yTranscriptsBody,
              icon: Symbols.subtitles,
              value: a.transcripts,
              onChanged: (v) => upd((p) => p.copyWith(transcripts: v)),
            ),
          ],
        ),
        SettingsGroup(
          title: l.profA11ySeeing,
          children: [
            MfToggleRow(
              title: l.profA11yContrast,
              description: l.profA11yContrastBody,
              icon: Symbols.contrast,
              value: a.highContrast,
              onChanged: (v) => upd((p) => p.copyWith(highContrast: v)),
            ),
            MfToggleRow(
              title: l.profA11yHaptics,
              description: l.profA11yHapticsBody,
              icon: Symbols.vibration,
              value: a.haptics,
              onChanged: (v) => upd((p) => p.copyWith(haptics: v)),
            ),
          ],
        ),
        PrefsSaveNote(ref.watch(accessibilitySaveProvider)),
        Text(
          l.profA11yScreenReaders,
          style: context.type.caption.copyWith(color: c.tx2),
        ),
      ],
    );
  }
}

/// A sample card rendered at the chosen scale, so the change is visible
/// before leaving the page.
class _TextPreview extends StatelessWidget {
  const _TextPreview({required this.scale});
  final double scale;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final mq = MediaQuery.of(context);
    final base = mq.textScaler.scale(1);
    return Semantics(
      label: l.profA11yPreviewLabel((scale * 100).round()),
      container: true,
      child: MediaQuery(
        data: mq.copyWith(textScaler: TextScaler.linear(base * scale)),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: c.sf2,
            borderRadius: BorderRadius.circular(MfRadius.option),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l.profA11yPreview,
                style: context.type.eyebrow.copyWith(color: c.tx2),
              ),
              const SizedBox(height: 6),
              Text(l.profA11yPreviewTitle, style: context.type.h3),
              const SizedBox(height: 4),
              Text(
                l.profA11yPreviewBody,
                style: context.type.body.copyWith(color: c.tx2),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
