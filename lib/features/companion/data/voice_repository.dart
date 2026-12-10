import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../core/i18n/i18n.dart';
import '../../../shared/widgets/mf_orb.dart';
import 'companion_repository.dart';

/// The seven voice modes (MOB / Voice / …). Each carries a text label so the
/// state is never shown by colour or movement alone.
enum VoiceMode {
  idle(orb: MfOrbState.idle, mic: Symbols.mic),
  listening(orb: MfOrbState.listening, mic: Symbols.mic, wave: true),
  processing(orb: MfOrbState.thinking, mic: Symbols.mic),
  speaking(orb: MfOrbState.speaking, mic: Symbols.mic, wave: true),
  muted(orb: MfOrbState.muted, mic: Symbols.mic_off),
  error(orb: MfOrbState.error, mic: Symbols.mic),
  disconnected(orb: MfOrbState.off, mic: Symbols.mic_off);

  const VoiceMode({required this.orb, required this.mic, this.wave = false});

  final MfOrbState orb;
  final IconData mic;
  final bool wave;

  String get title => switch (this) {
    VoiceMode.idle => l10n.compVoiceIdleTitle,
    VoiceMode.listening => l10n.compVoiceListeningTitle,
    VoiceMode.processing => l10n.compVoiceProcessingTitle,
    VoiceMode.speaking => l10n.compVoiceSpeakingTitle,
    VoiceMode.muted => l10n.compVoiceMutedTitle,
    VoiceMode.error => l10n.compVoiceErrorTitle,
    VoiceMode.disconnected => l10n.compVoiceDisconnectedTitle,
  };

  String get caption => switch (this) {
    VoiceMode.idle => l10n.compVoiceIdleCaption,
    VoiceMode.listening => l10n.compVoiceListeningCaption,
    VoiceMode.processing => l10n.compVoiceProcessingCaption,
    VoiceMode.speaking => l10n.compVoiceSpeakingCaption,
    VoiceMode.muted => l10n.compVoiceMutedCaption,
    VoiceMode.error => l10n.compVoiceErrorCaption,
    VoiceMode.disconnected => l10n.compVoiceDisconnectedCaption,
  };

  String get micLabel => switch (this) {
    VoiceMode.idle => l10n.compVoiceMicUnavailable,
    VoiceMode.listening || VoiceMode.processing => l10n.compVoiceMute,
    VoiceMode.speaking => l10n.compVoiceInterrupt,
    VoiceMode.muted => l10n.compVoiceUnmute,
    VoiceMode.error => l10n.compVoiceTryAgain,
    VoiceMode.disconnected => l10n.compVoiceReconnect,
  };

  /// Retry button label, for the modes that offer one.
  String? get retry => switch (this) {
    VoiceMode.error => l10n.compVoiceTryAgain,
    VoiceMode.disconnected => l10n.compVoiceReconnect,
    _ => null,
  };

  String get label => switch (this) {
    VoiceMode.idle => l10n.compVoiceModeIdle,
    VoiceMode.listening => l10n.compVoiceModeListening,
    VoiceMode.processing => l10n.compVoiceModeProcessing,
    VoiceMode.speaking => l10n.compVoiceModeSpeaking,
    VoiceMode.muted => l10n.compVoiceModeMuted,
    VoiceMode.error => l10n.compVoiceModeError,
    VoiceMode.disconnected => l10n.compVoiceModeDisconnected,
  };
}

class VoiceLine {
  const VoiceLine(this.fromMe, this.text);
  final bool fromMe;
  final String text;
}

/// No speech engine runs in the app yet: people type what they would say,
/// the turn goes to the companion as a voice transcript turn
/// (`mode: voice`), and the reply is shown as captions, not spoken.
String get voiceTextOnlyNotice => l10n.compVoiceTextOnlyNotice;

class VoiceState {
  const VoiceState({
    this.mode = VoiceMode.idle,
    this.captions = true,
    this.transcript = const [],
    this.live = '',
    this.seconds = 0,
    String? notice = _textOnly,
    this.safety = false,
  }) : _notice = notice;

  final VoiceMode mode;
  final bool captions;
  final List<VoiceLine> transcript;

  /// Live caption for the current turn.
  final String live;
  final int seconds;

  final String? _notice;

  /// Replaces the mode's caption when set (e.g. "speech is not on yet").
  String? get notice => _notice == _textOnly ? voiceTextOnlyNotice : _notice;

  /// The last turn raised a safety concern: show Help now.
  final bool safety;

  VoiceState copyWith({
    VoiceMode? mode,
    bool? captions,
    List<VoiceLine>? transcript,
    String? live,
    int? seconds,
    Object? notice = _keepNotice,
    bool? safety,
  }) => VoiceState(
    mode: mode ?? this.mode,
    captions: captions ?? this.captions,
    transcript: transcript ?? this.transcript,
    live: live ?? this.live,
    seconds: seconds ?? this.seconds,
    notice: identical(notice, _keepNotice) ? _notice : notice as String?,
    safety: safety ?? this.safety,
  );
}

const _keepNotice = Object();

/// Stands for [voiceTextOnlyNotice], read in the current language when shown.
const _textOnly = '<voice-text-only>';

/// Voice turn-taking over the companion API: typed transcript → thinking →
/// reply shown as captions (word by word, or at once under reduced motion).
class VoiceNotifier extends Notifier<VoiceState> {
  Timer? _clock;
  Timer? _words;

  /// Set by the UI from `context.reduceMotion`.
  bool reduceMotion = false;

  @override
  VoiceState build() {
    ref.onDispose(_stopAll);
    // The greeting follows the app language (a new language starts afresh).
    final l = lookupL10n(ref.watch(languageProvider).locale);
    return VoiceState(transcript: [VoiceLine(false, l.compVoiceGreeting)]);
  }

  void _stopAll() {
    _clock?.cancel();
    _words?.cancel();
  }

  void _tickClock() {
    _clock ??= Timer.periodic(
      const Duration(seconds: 1),
      (_) => state = state.copyWith(seconds: state.seconds + 1),
    );
  }

  void _showReply(String text) {
    _words?.cancel();
    if (reduceMotion) {
      state = state.copyWith(mode: VoiceMode.speaking, live: text);
      _words = Timer(const Duration(seconds: 2), _doneSpeaking);
      return;
    }
    final words = text.split(' ');
    var n = 0;
    state = state.copyWith(mode: VoiceMode.speaking, live: '');
    _words = Timer.periodic(const Duration(milliseconds: 180), (t) {
      n++;
      state = state.copyWith(live: words.take(n).join(' '));
      if (n >= words.length) {
        t.cancel();
        _words = Timer(const Duration(milliseconds: 1200), _doneSpeaking);
      }
    });
  }

  void _doneSpeaking() =>
      state = state.copyWith(mode: VoiceMode.idle, live: '', notice: null);

  /// One voice turn, typed. Same companion pipeline as the chat (safety
  /// screen first, sources, suggestion), sent with `mode: voice`.
  Future<void> sendTyped(String raw) async {
    final text = raw.trim();
    if (text.isEmpty || state.mode == VoiceMode.processing) return;
    _tickClock();
    _words?.cancel();
    state = state.copyWith(
      mode: VoiceMode.processing,
      live: '',
      notice: null,
      transcript: [...state.transcript, VoiceLine(true, text)],
    );
    final chat = ref.read(companionChatProvider.notifier)
      ..reduceMotion = reduceMotion;
    final turn = await chat.send(text, mode: 'voice');
    if (turn == null) {
      final c = ref.read(companionChatProvider);
      state = state.copyWith(
        mode: VoiceMode.error,
        notice: c.needsConsent
            ? l10n.compVoiceNeedsConsent
            : (c.errorMessage ?? l10n.compVoiceNothingLost),
      );
      return;
    }
    state = state.copyWith(
      transcript: [...state.transcript, VoiceLine(false, turn.reply)],
      safety: state.safety || turn.safetyTier == 1,
    );
    _showReply(turn.reply);
  }

  /// The large microphone button. There is no speech engine yet, so it
  /// explains that and points to the text field.
  void primary() {
    switch (state.mode) {
      case VoiceMode.speaking:
        _words?.cancel();
        _doneSpeaking();
      case VoiceMode.processing:
        break;
      default:
        state = state.copyWith(
          mode: VoiceMode.idle,
          live: '',
          notice: _textOnly,
        );
    }
  }

  void mute() {
    _words?.cancel();
    state = state.copyWith(mode: VoiceMode.muted, live: '', notice: null);
  }

  void toggleCaptions() => state = state.copyWith(captions: !state.captions);

  /// Design review: jump straight to a mode.
  void preview(VoiceMode m) {
    _words?.cancel();
    state = state.copyWith(mode: m, live: '', notice: null);
  }

  void end() {
    _stopAll();
    _clock = null;
  }
}

/// Auto-disposed: leaving the voice screen stops every timer.
final voiceProvider = NotifierProvider.autoDispose<VoiceNotifier, VoiceState>(
  VoiceNotifier.new,
);
