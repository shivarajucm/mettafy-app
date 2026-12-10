import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:record/record.dart';

import '../../../../../core/design_system/design_system.dart';
import '../../../../../core/i18n/i18n.dart';
import '../../../../../shared/widgets/widgets.dart';
import '../../../data/engine_api.dart';
import 'engine_labels.dart';
import 'run_actions.dart';

/// Uploads one recording; the server stores it privately, measures it in
/// the background and deletes it unless the person chose to keep it.
typedef SubmitRecording =
    Future<void> Function(Uint8List bytes, String filename, double seconds);

const _rate = 16000;

/// 16-bit mono PCM → WAV (the server measures WAV only).
Uint8List pcmToWav(List<int> pcm, {int rate = _rate}) {
  final data = pcm.length - pcm.length % 2;
  final b = BytesBuilder();
  void s(String x) => b.add(x.codeUnits);
  void u32(int v) =>
      b.add(Uint8List(4)..buffer.asByteData().setUint32(0, v, Endian.little));
  void u16(int v) =>
      b.add(Uint8List(2)..buffer.asByteData().setUint16(0, v, Endian.little));
  s('RIFF');
  u32(36 + data);
  s('WAVE');
  s('fmt ');
  u32(16);
  u16(1); // PCM
  u16(1); // mono
  u32(rate);
  u32(rate * 2);
  u16(2);
  u16(16);
  s('data');
  u32(data);
  b.add(pcm.sublist(0, data));
  return b.toBytes();
}

/// Asks for the microphone; "available", "denied" or "unsupported".
Future<String> microphoneState() async {
  final r = AudioRecorder();
  try {
    if (!await r.isEncoderSupported(AudioEncoder.pcm16bits)) {
      return 'unsupported';
    }
    return await r.hasPermission() ? 'available' : 'denied';
  } catch (_) {
    return 'unsupported';
  } finally {
    await r.dispose();
  }
}

/// Asks for the camera; "available", "denied" or "unsupported".
Future<String> cameraState() async {
  try {
    final cams = await availableCameras();
    if (cams.isEmpty) return 'unsupported';
    final c = CameraController(
      _front(cams),
      ResolutionPreset.low,
      enableAudio: false,
    );
    try {
      await c.initialize();
      return 'available';
    } on CameraException catch (e) {
      return e.code.toLowerCase().contains('denied') ? 'denied' : 'unsupported';
    } finally {
      await c.dispose();
    }
  } catch (_) {
    return 'unsupported';
  }
}

CameraDescription _front(List<CameraDescription> cams) => cams.firstWhere(
  (c) => c.lensDirection == CameraLensDirection.front,
  orElse: () => cams.first,
);

/// Always visible while the microphone or camera is on.
class LiveIndicator extends StatelessWidget {
  const LiveIndicator({super.key, required this.camera});
  final bool camera;
  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    return Semantics(
      liveRegion: true,
      label: camera ? l.engCameraAndMicOn : l.engMicOn,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: c.errs,
          borderRadius: BorderRadius.circular(99),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              camera ? Symbols.videocam : Symbols.mic,
              size: 16,
              color: c.errt,
            ),
            const SizedBox(width: 6),
            Text(
              camera ? l.engCameraAndMicOn : l.engMicOn,
              style: context.type.label.copyWith(color: c.errt),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Talk about a familiar topic / Retell a short story ─────────────────────
class SpeechTask extends StatefulWidget {
  const SpeechTask({super.key, required this.task, required this.onSubmit});
  final RunTask task;
  final SubmitRecording onSubmit;
  @override
  State<SpeechTask> createState() => _SpeechTaskState();
}

class _SpeechTaskState extends State<SpeechTask> {
  late final s = widget.task.stimulus;
  late final int seconds = (s['seconds'] as num?)?.toInt() ?? 60;
  late final int minSeconds = (s['min_seconds'] as num?)?.toInt() ?? 20;
  final _rec = AudioRecorder();
  final _pcm = <int>[];
  final _clock = Stopwatch();
  StreamSubscription<Uint8List>? _sub;
  Timer? _tick;
  String _phase = 'intro'; // intro, read, recording, review, sending, error
  double _level = 0;

  @override
  void dispose() {
    _tick?.cancel();
    _sub?.cancel();
    _rec.dispose();
    super.dispose();
  }

  Future<void> _start() async {
    try {
      if (!await _rec.hasPermission()) {
        setState(() => _phase = 'error');
        return;
      }
      _pcm.clear();
      final stream = await _rec.startStream(
        const RecordConfig(
          encoder: AudioEncoder.pcm16bits,
          sampleRate: _rate,
          numChannels: 1,
        ),
      );
      _sub = stream.listen((chunk) {
        _pcm.addAll(chunk);
        // A simple level meter so people can see they are heard.
        final bd = chunk.buffer.asByteData(
          chunk.offsetInBytes,
          chunk.lengthInBytes - chunk.lengthInBytes % 2,
        );
        var sum = 0.0;
        final n = bd.lengthInBytes ~/ 2;
        for (var i = 0; i < n; i += 4) {
          final v = bd.getInt16(i * 2, Endian.little) / 32768.0;
          sum += v * v;
        }
        if (mounted && n > 0) {
          setState(() => _level = math.min(1, math.sqrt(sum / (n / 4)) * 6));
        }
      });
      _clock
        ..reset()
        ..start();
      setState(() => _phase = 'recording');
      _tick = Timer.periodic(const Duration(milliseconds: 250), (_) {
        if (_clock.elapsed.inSeconds >= seconds) _stop();
        if (mounted) setState(() {});
      });
    } catch (_) {
      setState(() => _phase = 'error');
    }
  }

  Future<void> _stop() async {
    _tick?.cancel();
    _clock.stop();
    await _rec.stop();
    await _sub?.cancel();
    if (mounted) setState(() => _phase = 'review');
  }

  Future<void> _send() async {
    setState(() => _phase = 'sending');
    final wav = pcmToWav(_pcm);
    _pcm.clear();
    await widget.onSubmit(wav, 'speech.wav', _clock.elapsedMilliseconds / 1000);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.mf;
    final story = s['story'] as String?;
    final prompt = s['prompt'] as String?;
    final elapsed = _clock.elapsed.inSeconds;
    switch (_phase) {
      case 'intro':
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MfBanner(
              icon: Symbols.lock,
              title: l.engVoicePrivacyTitle,
              body: l.engVoicePrivacyBody,
            ),
            const SizedBox(height: 16),
            if (story != null)
              Text(
                l.engStoryFirst,
                style: context.type.body.copyWith(color: c.tx2),
              )
            else if (prompt != null)
              MfCard(child: Text(prompt, style: context.type.bodyLarge)),
            const SizedBox(height: 8),
            Text(
              l.engSpeakFor(seconds, minSeconds),
              style: context.type.body.copyWith(color: c.tx2),
            ),
            const SizedBox(height: 20),
            RunActions([
              RunAction(
                story != null ? l.engReadStory : l.engStartRecording,
                () =>
                    story != null ? setState(() => _phase = 'read') : _start(),
                icon: story != null ? Symbols.menu_book : Symbols.mic,
              ),
            ]),
          ],
        );
      case 'read':
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MfCard(child: Text(story!, style: context.type.bodyLarge)),
            const SizedBox(height: 12),
            Text(
              l.engStoryThen,
              style: context.type.body.copyWith(color: c.tx2),
            ),
            const SizedBox(height: 16),
            RunActions([
              RunAction(l.engStartRecording, _start, icon: Symbols.mic),
            ]),
          ],
        );
      case 'recording':
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Align(
              alignment: AlignmentDirectional.centerStart,
              child: LiveIndicator(camera: false),
            ),
            const SizedBox(height: 16),
            if (prompt != null && story == null)
              Text(prompt, style: context.type.bodyLarge),
            if (story != null)
              Text(l.engRetellNow, style: context.type.bodyLarge),
            const SizedBox(height: 16),
            FullWidthProgress(value: _level, color: c.pri, animate: false),
            const SizedBox(height: 8),
            Text(
              l.engRecordingTime(elapsed, seconds),
              style: context.type.label.tabular.copyWith(color: c.tx2),
            ),
            const SizedBox(height: 16),
            RunActions([
              RunAction(
                l.engStopRecording,
                elapsed >= math.min(minSeconds, 5) ? _stop : null,
                icon: Symbols.stop_circle,
              ),
            ]),
          ],
        );
      case 'review':
        final short = _clock.elapsed.inSeconds < minSeconds;
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l.engRecordedSeconds(_clock.elapsed.inSeconds),
              style: context.type.cardTitle,
            ),
            if (short)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  l.engRecordingShort,
                  style: context.type.body.copyWith(color: c.tx2),
                ),
              ),
            const SizedBox(height: 16),
            RunActions([
              RunAction(l.engSendRecording, _send),
              RunAction(
                l.engRecordAgain,
                _start,
                variant: MfButtonVariant.ghost,
              ),
            ]),
          ],
        );
      case 'sending':
        return SizedBox(
          height: 160,
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircularProgressIndicator(),
                const SizedBox(height: 12),
                Text(
                  l.engUploading,
                  style: context.type.body.copyWith(color: c.tx2),
                ),
              ],
            ),
          ),
        );
    }
    return MfBanner(
      icon: Symbols.mic_off,
      title: l.engMicUnavailable,
      body: l.engMicUnavailableBody,
      tone: MfTone.warn,
    );
  }
}

// ── A short video conversation ─────────────────────────────────────────────
class VideoInterviewTask extends StatefulWidget {
  const VideoInterviewTask({
    super.key,
    required this.task,
    required this.onSubmit,
  });
  final RunTask task;
  final SubmitRecording onSubmit;
  @override
  State<VideoInterviewTask> createState() => _VideoInterviewTaskState();
}

class _VideoInterviewTaskState extends State<VideoInterviewTask> {
  late final s = widget.task.stimulus;
  late final prompts = [
    for (final p in (s['prompts'] as List?) ?? const []) '$p',
  ];
  late final int perPrompt = (s['seconds_per_prompt'] as num?)?.toInt() ?? 45;
  CameraController? _cam;
  final _clock = Stopwatch();
  final _promptClock = Stopwatch();
  Timer? _tick;
  String _phase = 'intro'; // intro, preview, recording, sending, error
  int _p = 0;

  @override
  void dispose() {
    _tick?.cancel();
    _cam?.dispose();
    super.dispose();
  }

  Future<void> _open() async {
    try {
      final cams = await availableCameras();
      if (cams.isEmpty) throw CameraException('none', 'no camera');
      final c = CameraController(
        _front(cams),
        ResolutionPreset.medium,
        enableAudio: true,
      );
      await c.initialize();
      _cam = c;
      setState(() => _phase = 'preview');
    } catch (_) {
      setState(() => _phase = 'error');
    }
  }

  Future<void> _record() async {
    try {
      await _cam!.startVideoRecording();
    } catch (_) {
      setState(() => _phase = 'error');
      return;
    }
    _clock
      ..reset()
      ..start();
    _promptClock
      ..reset()
      ..start();
    setState(() {
      _phase = 'recording';
      _p = 0;
    });
    _tick = Timer.periodic(const Duration(milliseconds: 500), (_) {
      if (_promptClock.elapsed.inSeconds >= perPrompt) _nextPrompt();
      if (mounted) setState(() {});
    });
  }

  void _nextPrompt() {
    if (_p >= prompts.length - 1) {
      _finish();
    } else {
      _promptClock
        ..reset()
        ..start();
      setState(() => _p++);
    }
  }

  Future<void> _finish() async {
    _tick?.cancel();
    _clock.stop();
    setState(() => _phase = 'sending');
    try {
      final file = await _cam!.stopVideoRecording();
      final bytes = await file.readAsBytes();
      await _cam?.dispose();
      _cam = null;
      final name = kIsWeb || file.name.endsWith('.webm')
          ? 'interview.webm'
          : 'interview.mp4';
      await widget.onSubmit(bytes, name, _clock.elapsedMilliseconds / 1000);
    } catch (_) {
      if (mounted) setState(() => _phase = 'error');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.mf;
    switch (_phase) {
      case 'intro':
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MfBanner(
              icon: Symbols.lock,
              title: l.engVideoPrivacyTitle,
              body: l.engVideoPrivacyBody,
            ),
            const SizedBox(height: 12),
            Text(
              l.engVideoHow(prompts.length, perPrompt),
              style: context.type.body.copyWith(color: c.tx2),
            ),
            const SizedBox(height: 20),
            RunActions([
              RunAction(l.engTurnOnCamera, _open, icon: Symbols.videocam),
            ]),
          ],
        );
      case 'sending':
        return SizedBox(
          height: 160,
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircularProgressIndicator(),
                const SizedBox(height: 12),
                Text(
                  l.engUploading,
                  style: context.type.body.copyWith(color: c.tx2),
                ),
              ],
            ),
          ),
        );
      case 'error':
        return MfBanner(
          icon: Symbols.videocam_off,
          title: l.engCameraUnavailable,
          body: l.engCameraUnavailableBody,
          tone: MfTone.warn,
        );
    }
    final cam = _cam;
    final recording = _phase == 'recording';
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: recording
              ? const LiveIndicator(camera: true)
              : MfBadge(l.engPreviewNotRecording),
        ),
        const SizedBox(height: 12),
        Center(
          child: ConstrainedBox(
            // Keep the controls on screen on wide, short windows.
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(context).height * 0.45,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: AspectRatio(
                aspectRatio: 3 / 4,
                child: cam != null && cam.value.isInitialized
                    ? FittedBox(
                        fit: BoxFit.cover,
                        child: SizedBox(
                          width: cam.value.previewSize?.height ?? 300,
                          height: cam.value.previewSize?.width ?? 400,
                          child: CameraPreview(cam),
                        ),
                      )
                    : ColoredBox(color: c.sf2),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        if (recording) ...[
          Text(
            l.engQuestionOf(_p + 1, prompts.length),
            style: context.type.label.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 4),
          Semantics(
            liveRegion: true,
            child: Text(prompts[_p], style: context.type.h3),
          ),
          const SizedBox(height: 8),
          FullWidthProgress(
            value: _promptClock.elapsed.inSeconds / perPrompt,
            animate: false,
          ),
          const SizedBox(height: 16),
          RunActions([
            RunAction(
              _p >= prompts.length - 1 ? l.engFinishVideo : l.engNextQuestion,
              _nextPrompt,
            ),
          ]),
        ] else ...[
          Text(
            l.engCheckFraming,
            style: context.type.body.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 16),
          RunActions([
            RunAction(
              l.engStartVideo,
              _record,
              icon: Symbols.fiber_manual_record,
            ),
          ]),
        ],
      ],
    );
  }
}
