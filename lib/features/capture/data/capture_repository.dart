import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/i18n/i18n.dart';
import 'capture_api.dart';

// ── Consent (blueprint §7, §14: separate audio and video consent) ──────────

class CaptureConsent {
  const CaptureConsent({
    this.voice = false,
    this.video = false,
    this.keep = false,
    this.share = false,
    this.loaded = false,
    this.error,
  });

  /// Record my voice for this check-in — needed to continue (`audio`).
  final bool voice;

  /// Record video as well — optional, never analysed for emotion (`video`).
  final bool video;

  /// Keep the recording afterwards — off: deleted once processed. A choice
  /// for this check-in, not a standing consent.
  final bool keep;

  /// Share the summary with the person's professional (`clinical_sharing`).
  final bool share;

  /// The saved consents have been read from the API.
  final bool loaded;

  /// The last change could not be saved (shown under the toggles).
  final String? error;

  CaptureConsent copyWith({
    bool? voice,
    bool? video,
    bool? keep,
    bool? share,
    bool? loaded,
    String? error,
  }) => CaptureConsent(
    voice: voice ?? this.voice,
    video: video ?? this.video,
    keep: keep ?? this.keep,
    share: share ?? this.share,
    loaded: loaded ?? this.loaded,
    error: error,
  );
}

/// Separate, revocable consents saved to `/consents` (audio, video,
/// clinical_sharing). Writes are optimistic and roll back on failure.
class CaptureConsentNotifier extends Notifier<CaptureConsent> {
  CaptureApi get _api => ref.read(captureApiProvider);

  @override
  CaptureConsent build() {
    Future.microtask(_load);
    return const CaptureConsent();
  }

  Future<void> _load() async {
    try {
      final c = await _api.consents();
      if (!ref.mounted) return;
      state = state.copyWith(
        voice: c['audio'] ?? false,
        video: c['video'] ?? false,
        share: c['clinical_sharing'] ?? false,
        loaded: true,
      );
    } on ApiException catch (e) {
      if (ref.mounted) state = state.copyWith(error: e.message);
    }
  }

  Future<void> _save(
    String purpose,
    bool v,
    CaptureConsent Function(CaptureConsent s, bool v) apply,
  ) async {
    final before = state;
    state = apply(state, v);
    try {
      await _api.setConsent(purpose, v);
    } on ApiException catch (e) {
      if (ref.mounted) state = before.copyWith(error: e.message);
    }
  }

  Future<void> setVoice(bool v) =>
      _save('audio', v, (s, v) => s.copyWith(voice: v));
  Future<void> setVideo(bool v) =>
      _save('video', v, (s, v) => s.copyWith(video: v));
  void setKeep(bool v) => state = state.copyWith(keep: v);
  Future<void> setShare(bool v) =>
      _save('clinical_sharing', v, (s, v) => s.copyWith(share: v));
}

final captureConsentProvider =
    NotifierProvider<CaptureConsentNotifier, CaptureConsent>(
      CaptureConsentNotifier.new,
    );

/// `/capture` shows the explanation first, then consent.
enum CaptureIntroStep { explain, consent }

class CaptureIntroNotifier extends Notifier<CaptureIntroStep> {
  @override
  CaptureIntroStep build() => CaptureIntroStep.explain;
  void go(CaptureIntroStep s) => state = s;
}

final captureIntroProvider =
    NotifierProvider.autoDispose<CaptureIntroNotifier, CaptureIntroStep>(
      CaptureIntroNotifier.new,
    );

// ── Guided task ────────────────────────────────────────────────────────────

enum CapturePhase { check, record, processing, done }

enum RecordState { recording, paused }

/// Quality of one input, from the live checks. "Check" never blocks.
enum Quality { checking, good, check }

class QualityReading {
  const QualityReading(this.quality, this.label, this.hint);
  final Quality quality;
  final String label;
  final String hint;
}

/// The guided questions, in the app language (read when shown).
List<String> get captureQuestions => [
  l10n.capQuestionToday,
  l10n.capQuestionLookingForward,
];

class CaptureRunState {
  const CaptureRunState({
    this.phase = CapturePhase.check,
    this.rec = RecordState.recording,
    this.question = 0,
    this.seconds = 0,
    this.video = false,
    this.mic = Quality.checking,
    this.camera = Quality.checking,
    this.light = Quality.checking,
    this.noise = Quality.checking,
    this.framing = Quality.checking,
    this.noiseDismissed = false,
    this.progress = 0,
    this.hadNoise = false,
    this.totalSeconds = 0,
    this.error,
  });

  final CapturePhase phase;
  final RecordState rec;
  final int question;
  final int seconds;

  /// Camera in use for the current recording.
  final bool video;

  final Quality mic, camera, light, noise, framing;

  /// The person closed the "a little noisy" hint.
  final bool noiseDismissed;

  /// Processing progress 0–1.
  final double progress;

  /// Background noise was flagged at some point (adds uncertainty).
  final bool hadNoise;

  /// Seconds recorded across all questions.
  final int totalSeconds;

  /// Saving the check-in failed (shown on the processing screen).
  final String? error;

  static const limit = 60;

  bool get paused => rec == RecordState.paused;

  CaptureRunState copyWith({
    CapturePhase? phase,
    RecordState? rec,
    int? question,
    int? seconds,
    bool? video,
    Quality? mic,
    Quality? camera,
    Quality? light,
    Quality? noise,
    Quality? framing,
    bool? noiseDismissed,
    double? progress,
    bool? hadNoise,
    int? totalSeconds,
    String? error,
  }) => CaptureRunState(
    phase: phase ?? this.phase,
    rec: rec ?? this.rec,
    question: question ?? this.question,
    seconds: seconds ?? this.seconds,
    video: video ?? this.video,
    mic: mic ?? this.mic,
    camera: camera ?? this.camera,
    light: light ?? this.light,
    noise: noise ?? this.noise,
    framing: framing ?? this.framing,
    noiseDismissed: noiseDismissed ?? this.noiseDismissed,
    progress: progress ?? this.progress,
    hadNoise: hadNoise ?? this.hadNoise,
    totalSeconds: totalSeconds ?? this.totalSeconds,
    error: error,
  );
}

/// Device check → guided recording (voice, optionally video) with live
/// quality checks → processing. There is no real camera or microphone yet:
/// the recording is simulated and the check-in is saved without a file
/// (`POST /capture/check-ins`), so the review says nothing was analysed.
class CaptureRunNotifier extends Notifier<CaptureRunState> {
  Timer? _tick;
  Timer? _check;

  @override
  CaptureRunState build() {
    ref.onDispose(_cancel);
    // Nothing is recorded during the device check.
    _check = Timer(const Duration(milliseconds: 900), () {
      state = state.copyWith(
        mic: Quality.good,
        camera: Quality.good,
        light: Quality.check,
        noise: Quality.good,
        framing: Quality.good,
      );
    });
    return const CaptureRunState();
  }

  void _cancel() {
    _tick?.cancel();
    _check?.cancel();
  }

  /// Re-run the device check (e.g. after turning on a lamp).
  void recheck() {
    _check?.cancel();
    state = state.copyWith(
      mic: Quality.checking,
      camera: Quality.checking,
      light: Quality.checking,
      noise: Quality.checking,
      framing: Quality.checking,
    );
    _check = Timer(const Duration(milliseconds: 900), () {
      state = state.copyWith(
        mic: Quality.good,
        camera: Quality.good,
        light: Quality.good,
        noise: Quality.good,
        framing: Quality.good,
      );
    });
  }

  void start({required bool video}) {
    state = state.copyWith(
      phase: CapturePhase.record,
      rec: RecordState.recording,
      question: 0,
      seconds: 0,
      video: video,
      noiseDismissed: false,
    );
    _run();
  }

  void _run() {
    _tick?.cancel();
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      if (state.paused) return;
      final s = state.seconds + 1;
      // Simulated live quality: a burst of background noise, and a moment
      // where the face drifts out of the outline on video.
      final noise = s >= 9 && s < 30 ? Quality.check : Quality.good;
      final framing = state.video && s >= 4 && s < 9
          ? Quality.check
          : Quality.good;
      state = state.copyWith(
        seconds: s,
        totalSeconds: state.totalSeconds + 1,
        noise: noise,
        framing: framing,
        hadNoise: state.hadNoise || noise == Quality.check,
      );
      if (s >= CaptureRunState.limit) next();
    });
  }

  void togglePause() => state = state.copyWith(
    rec: state.paused ? RecordState.recording : RecordState.paused,
  );

  void restart() =>
      state = state.copyWith(seconds: 0, rec: RecordState.recording);

  void dismissNoise() => state = state.copyWith(noiseDismissed: true);

  /// Turn the camera off and carry on with voice only.
  void cameraOff() =>
      state = state.copyWith(video: false, framing: Quality.good);

  /// Finish the current question; after the last one, process.
  void next() {
    if (state.question < captureQuestions.length - 1) {
      state = state.copyWith(
        question: state.question + 1,
        seconds: 0,
        rec: RecordState.recording,
        noiseDismissed: false,
      );
      return;
    }
    finish();
  }

  Future<void> finish() async {
    _tick?.cancel();
    state = state.copyWith(phase: CapturePhase.processing, progress: .05);
    _tick = Timer.periodic(const Duration(milliseconds: 250), (t) {
      final p = (state.progress + .05).clamp(0.0, .9);
      state = state.copyWith(progress: p);
    });
    final consent = ref.read(captureConsentProvider);
    try {
      final j = await ref
          .read(captureApiProvider)
          .createSimulated(
            video: state.video,
            keep: consent.keep,
            share: consent.share,
            hadNoise: state.hadNoise,
            seconds: state.totalSeconds,
            questions: captureQuestions.length,
          );
      if (!ref.mounted) return;
      _tick?.cancel();
      ref.read(lastCheckInIdProvider.notifier).set(j['id'] as String);
      state = state.copyWith(progress: 1, phase: CapturePhase.done);
    } on ApiException catch (e) {
      if (!ref.mounted) return;
      _tick?.cancel();
      state = state.copyWith(error: e.message);
    }
  }

  void discard() => _cancel();
}

final captureRunProvider =
    NotifierProvider.autoDispose<CaptureRunNotifier, CaptureRunState>(
      CaptureRunNotifier.new,
    );

// ── Review ─────────────────────────────────────────────────────────────────

/// The check-in just saved (the review screen shows this one).
class LastCheckInIdNotifier extends Notifier<String?> {
  @override
  String? build() => null;
  void set(String? id) => state = id;
}

final lastCheckInIdProvider = NotifierProvider<LastCheckInIdNotifier, String?>(
  LastCheckInIdNotifier.new,
);

class CaptureFeature {
  const CaptureFeature(this.label, this.value, this.explain);
  final String label;
  final String value;
  final String explain;
}

/// `GET /capture/check-ins/{id}`: cautious observations, uncertainty,
/// limits and "not a diagnosis". No score, no emotion label.
class CaptureReview {
  const CaptureReview({
    required this.id,
    required this.title,
    required this.createdAt,
    required this.noticed,
    required this.meaning,
    required this.certainty,
    this.features = const [],
    this.notADiagnosis = '',
    this.summaryDeleted = false,
    this.recordingKept = false,
    this.recordingNote = '',
    this.expiresAt,
    this.shared = false,
    this.hadNoise = false,
    this.simulated = true,
  });

  factory CaptureReview.fromJson(Map<String, dynamic> j) {
    final o = j['observations'] as Map<String, dynamic>;
    final rec = j['recording'] as Map<String, dynamic>? ?? const {};
    return CaptureReview(
      id: j['id'] as String,
      title: j['title'] as String? ?? l10n.capVoiceCheckInTitle,
      createdAt:
          DateTime.tryParse(j['created_at'] as String? ?? '')?.toLocal() ??
          DateTime.now(),
      noticed: o['noticed'] as String? ?? '',
      meaning: o['meaning'] as String? ?? '',
      certainty: o['certainty'] as String? ?? '',
      features: [
        for (final f in (j['features'] as List? ?? const []))
          CaptureFeature(
            (f as Map)['label'] as String,
            f['value'] as String,
            f['explain'] as String? ?? '',
          ),
      ],
      notADiagnosis: j['not_a_diagnosis'] as String? ?? '',
      recordingKept: rec['kept'] as bool? ?? false,
      recordingNote: rec['note'] as String? ?? '',
      expiresAt: DateTime.tryParse(
        rec['expires_at'] as String? ?? '',
      )?.toLocal(),
      shared: j['shared'] as bool? ?? false,
      hadNoise: j['had_noise'] as bool? ?? false,
      simulated: j['simulated'] as bool? ?? true,
    );
  }

  final String id;
  final String title;
  final DateTime createdAt;
  final String noticed;
  final String meaning;
  final String certainty;
  final List<CaptureFeature> features;
  final String notADiagnosis;
  final bool summaryDeleted;

  /// True only with the "keep the recording" choice (7 days).
  final bool recordingKept;
  final String recordingNote;
  final DateTime? expiresAt;
  final bool shared;

  /// Quality note carried from the run (adds uncertainty).
  final bool hadNoise;
  final bool simulated;

  CaptureReview deleted() => CaptureReview(
    id: id,
    title: title,
    createdAt: createdAt,
    noticed: '',
    meaning: '',
    certainty: '',
    summaryDeleted: true,
  );
}

/// The latest check-in's review (null when there is none yet).
class CaptureReviewNotifier extends AsyncNotifier<CaptureReview?> {
  CaptureApi get _api => ref.read(captureApiProvider);

  @override
  Future<CaptureReview?> build() async {
    var id = ref.watch(lastCheckInIdProvider);
    if (id == null) {
      final list = await _api.list();
      if (list.isEmpty) return null;
      id = list.first['id'] as String;
    }
    return CaptureReview.fromJson(await _api.review(id));
  }

  /// Permanent. Throws [ApiException] on failure.
  Future<void> deleteSummary() async {
    final r = state.value;
    if (r == null) return;
    await _api.delete(r.id);
    ref.read(lastCheckInIdProvider.notifier).set(null);
    state = AsyncData(r.deleted());
  }

  Future<void> deleteRecording() async {
    final r = state.value;
    if (r == null) return;
    state = AsyncData(CaptureReview.fromJson(await _api.deleteRecording(r.id)));
  }

  /// Needs `clinical_sharing` consent; the API answers 403 otherwise.
  Future<void> toggleShare() async {
    final r = state.value;
    if (r == null) return;
    state = AsyncData(
      CaptureReview.fromJson(await _api.setShared(r.id, !r.shared)),
    );
  }

  void reset() => ref.invalidateSelf();
}

final captureReviewProvider =
    AsyncNotifierProvider<CaptureReviewNotifier, CaptureReview?>(
      CaptureReviewNotifier.new,
    );
