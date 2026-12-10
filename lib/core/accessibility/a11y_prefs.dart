import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Stored preferences. `MettafyApp` applies text scale and
/// reduced motion app-wide through a MediaQuery override.
@immutable
class A11yPrefs {
  const A11yPrefs({
    this.textScale = 1.0,
    this.reduceMotion = false,
    this.captions = true,
    this.transcripts = true,
    this.highContrast = false,
    this.haptics = true,
    this.breathCount = true,
  });

  final double textScale;
  final bool reduceMotion;
  final bool captions;
  final bool transcripts;
  final bool highContrast;
  final bool haptics;

  /// Visual count during breathing exercises.
  final bool breathCount;

  A11yPrefs copyWith({
    double? textScale,
    bool? reduceMotion,
    bool? captions,
    bool? transcripts,
    bool? highContrast,
    bool? haptics,
    bool? breathCount,
  }) => A11yPrefs(
    textScale: textScale ?? this.textScale,
    reduceMotion: reduceMotion ?? this.reduceMotion,
    captions: captions ?? this.captions,
    transcripts: transcripts ?? this.transcripts,
    highContrast: highContrast ?? this.highContrast,
    haptics: haptics ?? this.haptics,
    breathCount: breathCount ?? this.breathCount,
  );
}

class A11yPrefsNotifier extends Notifier<A11yPrefs> {
  @override
  A11yPrefs build() => const A11yPrefs();
  void update(A11yPrefs Function(A11yPrefs) f) => state = f(state);
}

final a11yPrefsProvider = NotifierProvider<A11yPrefsNotifier, A11yPrefs>(
  A11yPrefsNotifier.new,
);
