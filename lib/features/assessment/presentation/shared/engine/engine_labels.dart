import 'package:flutter/widgets.dart';

import '../../../../../shared/widgets/widgets.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../../l10n/gen/l10n.dart';

/// Icons and plain labels for engine task kinds, layers and modes.
IconData kindIcon(String kind) => switch (kind) {
  'questionnaire' => Symbols.checklist,
  'self_report' => Symbols.tune,
  'visual_attention' => Symbols.visibility,
  'visual_memory' => Symbols.grid_view,
  'pattern_recognition' => Symbols.extension,
  'task_switching' => Symbols.swap_horiz,
  'emotion_recognition' => Symbols.sentiment_satisfied,
  'auditory_attention' => Symbols.hearing,
  'speech_fluency' || 'speech_semantic' => Symbols.mic,
  'video_interview' => Symbols.videocam,
  _ => Symbols.circle,
};

String layerLabel(L10n l, String layer) => switch (layer) {
  'validated' || 'screening' => l.engLayerValidated,
  'cognitive' => l.engLayerCognitive,
  'self_report' => l.engLayerSelfReport,
  _ => l.engLayerExploratory,
};

String modeLabel(L10n l, String mode) => switch (mode) {
  'quick' => l.engModeQuick,
  'comprehensive' => l.engModeComprehensive,
  _ => l.engModeStandard,
};

String modalityLabel(L10n l, String m) => switch (m) {
  'visual' => l.engModalityVisual,
  'audio' => l.engModalityAudio,
  'audiovisual' => l.engModalityVideo,
  'self_report' => l.engLayerSelfReport,
  _ => l.engModalityQuestions,
};

/// "82%", "5 of 6", "640 ms" from a server headline value.
String? headlineValue(Map<String, dynamic>? h) {
  if (h == null) return null;
  final v = h['value'];
  if (v is! num) return null;
  final of = h['of'];
  return switch (h['unit']) {
    'share' => '${(v * 100).round()}%',
    'count' => of is num ? '${v.round()} / ${of.round()}' : '${v.round()}',
    'ms' => '${v.round()} ms',
    's' => '${v.round()} s',
    'wpm' => '${v.round()}',
    _ => '$v',
  };
}

/// [MfProgressBar] sized to its parent's full width (it shrinks to its fill
/// inside a centred column otherwise).
class FullWidthProgress extends StatelessWidget {
  const FullWidthProgress({
    super.key,
    required this.value,
    this.animate = true,
    this.color,
    this.label,
  });
  final double value;
  final bool animate;
  final Color? color;
  final String? label;
  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    child: MfProgressBar(
      value: value,
      animate: animate,
      color: color,
      label: label,
    ),
  );
}
