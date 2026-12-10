import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../app/router/routes.dart';
import '../../../core/api/api_client.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/i18n/i18n.dart';
import '../../../core/responsive/breakpoints.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/engine_api.dart';
import 'shared/engine/engine_labels.dart';
import 'shared/engine/run_actions.dart';
import 'shared/engine/task_games.dart';
import 'shared/engine/task_recorders.dart';
import 'shared/questionnaire_parts.dart';

/// Route `/assess/runs/:id` · one guided assessment: consent, a device check,
/// then each step the server hands out, chapter by chapter, then processing.
/// A guided flow: one responsive layout. Phones use the whole screen; tablet
/// and desktop centre each step on a card (720 px) with end-aligned buttons. Questionnaire steps open the questionnaire
/// screen and come back here.
class RunScreen extends ConsumerStatefulWidget {
  const RunScreen({super.key, required this.id});
  final String id;

  @override
  ConsumerState<RunScreen> createState() => _RunScreenState();
}

class _RunScreenState extends ConsumerState<RunScreen> {
  AssessRun? _run;
  ApiException? _error;
  bool _busy = false;
  bool _taskOpen = false; // intro card passed for the current step
  String? _introShownForStage;
  List<Map<String, dynamic>>? _safety;
  Timer? _poll;
  String? _retryOffer; // key of a just-finished step that could be repeated

  EngineApi get _api => ref.read(engineApiProvider);

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _poll?.cancel();
    super.dispose();
  }

  Future<void> _guard(Future<void> Function() f) async {
    setState(() => _busy = true);
    try {
      await f();
      _error = null;
    } on ApiException catch (e) {
      if (mounted) showMfToast(context, e.message);
      _error = e;
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _load() => _guard(() async {
    var run = await _api.run(widget.id);
    if (run.state == 'in_progress') {
      run = (await _api.next(widget.id)).run;
    }
    _set(run);
  });

  void _set(AssessRun run, {List<Map<String, dynamic>>? safety}) {
    final prevKey = _run?.next?.key;
    _run = run;
    if (safety != null) _safety = safety;
    if (run.next?.key != prevKey) _taskOpen = false;
    _poll?.cancel();
    if (run.state == 'processing') {
      _poll = Timer.periodic(const Duration(seconds: 4), (_) async {
        try {
          final r = await _api.run(widget.id);
          if (!mounted) return;
          if (r.state != 'processing') {
            _poll?.cancel();
            setState(() => _set(r));
          }
        } on ApiException {
          // keep polling quietly
        }
      });
    }
    if (run.finished) {
      ref.invalidate(runsProvider);
    }
    if (mounted) setState(() {});
  }

  void _step(RunStep s, {String? finishedKey}) {
    _set(s.run, safety: s.safety);
    if (finishedKey != null) {
      final t = s.run.tasks.where((t) => t.key == finishedKey).firstOrNull;
      _retryOffer = t != null && t.retryAvailable ? finishedKey : null;
    }
  }

  // ── Actions ────────────────────────────────────────────────────────────
  Future<void> _consent({
    required bool audio,
    required bool video,
    required bool keep,
  }) => _guard(() async {
    if (audio) await _api.grantConsent('audio');
    if (video) await _api.grantConsent('video');
    _set(await _api.consent(widget.id, audio: audio, video: video, keep: keep));
  });

  Future<void> _ready(Map<String, String> modalities) => _guard(() async {
    final size = MediaQuery.sizeOf(context);
    final device = <String, Object>{
      'platform': kIsWeb ? 'web' : defaultTargetPlatform.name,
      'input':
          kIsWeb ||
              defaultTargetPlatform == TargetPlatform.windows ||
              defaultTargetPlatform == TargetPlatform.macOS
          ? (size.shortestSide < 600 ? 'touch' : 'mouse')
          : 'touch',
      'screen_w': size.width.round(),
      'screen_h': size.height.round(),
      'pixel_ratio': MediaQuery.devicePixelRatioOf(context),
    };
    await _api.readiness(widget.id, modalities, device);
    _step(await _api.start(widget.id));
  });

  Future<void> _events(RunTask t, List<Map<String, Object?>> events) => _guard(
    () async => _step(
      await _api.events(widget.id, t.key, events, attempt: t.attempts),
      finishedKey: t.key,
    ),
  );

  Future<void> _recording(
    RunTask t,
    Uint8List bytes,
    String name,
    double seconds,
  ) => _guard(
    () async => _step(
      await _api.recording(
        widget.id,
        t.key,
        bytes,
        filename: name,
        seconds: seconds,
      ),
    ),
  );

  Future<void> _skip(RunTask t, String reason) =>
      _guard(() async => _step(await _api.skip(widget.id, t.key, reason)));

  Future<void> _retry(String key) => _guard(() async {
    _retryOffer = null;
    _step(await _api.retry(widget.id, key));
  });

  Future<void> _pause() => _guard(() async {
    await _api.pause(widget.id);
    if (mounted) {
      showMfToast(context, context.l10n.engPausedToast);
      ref.invalidate(runsProvider);
      context.go(Routes.assess);
    }
  });

  Future<void> _resume() =>
      _guard(() async => _step(await _api.start(widget.id)));

  Future<void> _leave() async {
    final l = context.l10n;
    final ok = await showMfConfirm(
      context,
      title: l.engLeaveTitle,
      body: l.engLeaveBody,
      cancel: l.engKeepGoing,
      confirm: l.engLeaveAndDelete,
      destructive: true,
    );
    if (ok != true || !mounted) return;
    await _guard(() async {
      await _api.cancel(widget.id);
      ref.invalidate(runsProvider);
      if (mounted) context.go(Routes.assess);
    });
  }

  void _openQuestionnaire(RunTask t) {
    context.go(
      '${Routes.questionnaire(t.instrumentId!)}?run=${widget.id}&task=${t.key}',
    );
  }

  // ── Build ──────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final run = _run;
    Widget body;
    if (run == null) {
      body = _error != null && !_busy
          ? _Problem(message: _error!.message, onRetry: _load)
          : const Center(child: CircularProgressIndicator());
    } else if (_safety != null) {
      body = SafetyInterstitial(
        onContinue: () => setState(() => _safety = null),
      );
    } else {
      body = RunPanel(child: _content(run));
    }
    return Material(
      color: c.bg,
      child: SafeArea(
        child: Column(
          children: [
            _TopBar(
              title: run?.pathwayName ?? l.engTitle,
              progress: run == null || run.total == 0
                  ? 0
                  : run.done / run.total,
              stage: run?.next?.stageTitle,
              onPause: run?.state == 'in_progress' ? _pause : null,
              onClose: () => run != null && run.open
                  ? _leave()
                  : context.go(Routes.assess),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 720),
                    child: AnimatedSwitcher(
                      duration: context.motion(MfMotion.screen),
                      child: KeyedSubtree(
                        key: ValueKey(
                          '${run?.state}-${run?.next?.key}-${run?.next?.attempts}-$_taskOpen',
                        ),
                        child: body,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _content(AssessRun run) {
    final l = context.l10n;
    switch (run.state) {
      case 'consent_pending':
        return _ConsentStep(run: run, busy: _busy, onAgree: _consent);
      case 'ready':
        return _ReadinessStep(run: run, busy: _busy, onReady: _ready);
      case 'paused':
        return _Info(
          icon: Symbols.pause_circle,
          title: l.engPausedTitle,
          body: l.engPausedBody(run.done, run.total),
          action: RunActions([RunAction(l.engResume, _busy ? null : _resume)]),
        );
      case 'processing':
        return _Info(
          icon: Symbols.hourglass_top,
          title: l.engProcessingTitle,
          body: l.engProcessingBody,
          action: const Padding(
            padding: EdgeInsets.only(top: 8),
            child: Center(child: CircularProgressIndicator()),
          ),
        );
      case 'completed' || 'requires_clinical_review' || 'quality_review':
        return _Info(
          icon: Symbols.task_alt,
          title: l.engDoneTitle,
          body: run.state == 'requires_clinical_review'
              ? l.engDoneReview
              : l.engDoneBody,
          action: RunActions([
            RunAction(
              l.engSeeReport,
              () => context.go(Routes.runReport(run.id)),
            ),
          ]),
        );
      case 'cancelled' || 'failed':
        return _Info(
          icon: Symbols.cancel,
          title: l.engEndedTitle,
          body: l.engEndedBody,
          action: RunActions([
            RunAction(
              l.engBackToAssess,
              () => context.go(Routes.assess),
              variant: MfButtonVariant.secondary,
            ),
          ]),
        );
    }
    final t = run.next;
    if (t == null) {
      return const Center(child: CircularProgressIndicator());
    }
    final children = <Widget>[];
    if (_retryOffer != null) {
      final done = run.tasks.where((x) => x.key == _retryOffer).firstOrNull;
      if (done != null) {
        children.add(
          MfBanner(
            icon: Symbols.replay,
            title: l.engRetryTitle(done.title),
            body: l.engRetryBody,
            tone: MfTone.info,
            action: Wrap(
              spacing: 8,
              children: [
                MfButton.soft(
                  label: l.engTryAgain,
                  size: MfButtonSize.dense,
                  onPressed: () => _retry(done.key),
                ),
                MfButton.ghost(
                  label: l.engCarryOn,
                  size: MfButtonSize.dense,
                  onPressed: () => setState(() => _retryOffer = null),
                ),
              ],
            ),
          ),
        );
        children.add(const SizedBox(height: 16));
      }
    }
    final firstOfStage =
        _introShownForStage != t.stage &&
        run.tasks
            .where((x) => x.stage == t.stage)
            .every(
              (x) => x.key == t.key || !x.done || x.reason == 'not_triggered',
            );
    if (firstOfStage && !_taskOpen) {
      final st = run.stages.where((s) => s.key == t.stage).firstOrNull;
      if (st != null && run.stages.length > 1) {
        children.add(
          _StageCard(
            title: st.title,
            intro: st.intro,
            onGo: () => setState(() => _introShownForStage = t.stage),
          ),
        );
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: children,
        );
      }
    }
    if (!_taskOpen) {
      children.add(
        _TaskIntroCard(
          task: t,
          busy: _busy,
          onBegin: () => t.kind == 'questionnaire'
              ? _openQuestionnaire(t)
              : setState(() => _taskOpen = true),
          onSkip: () => _skip(t, 'not_now'),
        ),
      );
    } else {
      children.add(Text(t.title, style: context.type.h3));
      children.add(const SizedBox(height: 16));
      children.add(_taskWidget(t));
      children.add(const SizedBox(height: 12));
      children.add(
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: MfLink(
            l.engSkipThisStep,
            onTap: _busy ? null : () => _skip(t, 'could_not_do'),
          ),
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    );
  }

  Widget _taskWidget(RunTask t) {
    final key = ValueKey('${t.key}-${t.attempts}');
    switch (t.kind) {
      case 'self_report':
        return SelfReportTask(
          key: key,
          task: t,
          onSubmit: (e) => _events(t, e),
        );
      case 'visual_attention' || 'auditory_attention':
        return GoNoGoTask(key: key, task: t, onSubmit: (e) => _events(t, e));
      case 'visual_memory':
        return MemoryTask(key: key, task: t, onSubmit: (e) => _events(t, e));
      case 'pattern_recognition':
        return PatternTask(key: key, task: t, onSubmit: (e) => _events(t, e));
      case 'task_switching':
        return SwitchingTask(key: key, task: t, onSubmit: (e) => _events(t, e));
      case 'emotion_recognition':
        return EmotionTask(key: key, task: t, onSubmit: (e) => _events(t, e));
      case 'speech_fluency' || 'speech_semantic':
        return SpeechTask(
          key: key,
          task: t,
          onSubmit: (b, n, s) => _recording(t, b, n, s),
        );
      case 'video_interview':
        return VideoInterviewTask(
          key: key,
          task: t,
          onSubmit: (b, n, s) => _recording(t, b, n, s),
        );
    }
    return MfBanner(
      icon: Symbols.info,
      title: context.l10n.engStepNotSupported,
    );
  }
}

// ── Pieces ──────────────────────────────────────────────────────────────────
class _TopBar extends StatelessWidget {
  const _TopBar({
    required this.title,
    required this.progress,
    required this.onClose,
    this.stage,
    this.onPause,
  });
  final String title;
  final double progress;
  final String? stage;
  final VoidCallback? onPause;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
      child: Column(
        children: [
          Row(
            children: [
              MfIconButton(
                icon: Symbols.close,
                label: l.engClose,
                onPressed: onClose,
              ),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      title,
                      style: context.type.cardTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (stage != null)
                      Text(
                        stage!,
                        style: context.type.caption.copyWith(color: c.tx2),
                        maxLines: 1,
                      ),
                  ],
                ),
              ),
              if (onPause != null)
                MfIconButton(
                  icon: Symbols.pause,
                  label: l.engPause,
                  onPressed: onPause,
                )
              else
                const SizedBox(width: 48),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: FullWidthProgress(
              value: progress,
              label: l.engProgressLabel((progress * 100).round()),
            ),
          ),
        ],
      ),
    );
  }
}

class _ConsentStep extends StatefulWidget {
  const _ConsentStep({
    required this.run,
    required this.busy,
    required this.onAgree,
  });
  final AssessRun run;
  final bool busy;
  final Future<void> Function({
    required bool audio,
    required bool video,
    required bool keep,
  })
  onAgree;
  @override
  State<_ConsentStep> createState() => _ConsentStepState();
}

class _ConsentStepState extends State<_ConsentStep> {
  bool ack = false,
      processing = false,
      audio = false,
      video = false,
      keep = false;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.mf;
    final kinds = widget.run.tasks
        .where((t) => t.reason != 'not_triggered')
        .map((t) => t.modality)
        .toSet();
    final hasAudio =
        kinds.contains('audio') &&
        widget.run.tasks.any(
          (t) => t.kind.startsWith('speech') || t.kind == 'video_interview',
        );
    final hasVideo = kinds.contains('audiovisual');
    Widget tick(bool v, ValueChanged<bool> on, String title, [String? body]) =>
        MfCard(
          padding: const EdgeInsets.all(12),
          onTap: () => on(!v),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MfCheckbox(value: v, onChanged: on),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: context.type.body),
                    if (body != null)
                      Text(
                        body,
                        style: context.type.caption.copyWith(color: c.tx2),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.engConsentTitle, style: context.type.h2),
        const SizedBox(height: 8),
        Text(
          l.engConsentIntro,
          style: context.type.body.copyWith(color: c.tx2),
        ),
        const SizedBox(height: 16),
        tick(ack, (v) => setState(() => ack = v), l.engConsentAck),
        const SizedBox(height: 8),
        tick(
          processing,
          (v) => setState(() => processing = v),
          l.engConsentProcessing,
        ),
        if (hasAudio || hasVideo) ...[
          const SizedBox(height: 20),
          Text(
            l.engConsentOptional,
            style: context.type.eyebrow.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 8),
          if (hasAudio)
            tick(
              audio,
              (v) => setState(() => audio = v),
              l.engConsentAudio,
              l.engConsentAudioBody,
            ),
          if (hasVideo) ...[
            const SizedBox(height: 8),
            tick(
              video,
              (v) => setState(() {
                video = v;
                if (v) audio = true;
              }),
              l.engConsentVideo,
              l.engConsentVideoBody,
            ),
          ],
          if (audio || video) ...[
            const SizedBox(height: 8),
            tick(
              keep,
              (v) => setState(() => keep = v),
              l.engConsentKeep,
              l.engConsentKeepBody,
            ),
          ],
          const SizedBox(height: 8),
          Text(
            l.engConsentRevocable,
            style: context.type.caption.copyWith(color: c.tx2),
          ),
        ],
        const SizedBox(height: 20),
        RunActions([
          RunAction(
            l.engAgreeContinue,
            ack && processing && !widget.busy
                ? () => widget.onAgree(audio: audio, video: video, keep: keep)
                : null,
            loading: widget.busy,
          ),
        ]),
      ],
    );
  }
}

class _ReadinessStep extends StatefulWidget {
  const _ReadinessStep({
    required this.run,
    required this.busy,
    required this.onReady,
  });
  final AssessRun run;
  final bool busy;
  final Future<void> Function(Map<String, String> modalities) onReady;
  @override
  State<_ReadinessStep> createState() => _ReadinessStepState();
}

class _ReadinessStepState extends State<_ReadinessStep> {
  String mic = 'unknown', camera = 'unknown';
  bool? sound;
  bool checking = false;

  bool get needsMic => widget.run.consents['audio'] == true;
  bool get needsCamera => widget.run.consents['video'] == true;
  bool get needsSound =>
      widget.run.tasks.any((t) => t.kind == 'auditory_attention');

  Future<void> _check() async {
    setState(() => checking = true);
    if (needsMic) mic = await microphoneState();
    if (needsCamera) camera = await cameraState();
    if (mounted) setState(() => checking = false);
  }

  @override
  void initState() {
    super.initState();
    if (needsMic || needsCamera) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _check());
    }
  }

  String _label(BuildContext context, String s) {
    final l = context.l10n;
    return switch (s) {
      'available' => l.engDeviceReady,
      'denied' => l.engDeviceDenied,
      'unsupported' => l.engDeviceUnsupported,
      _ => l.engDeviceChecking,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.mf;
    Widget row(IconData icon, String title, String state) => MfListRow(
      leading: Icon(icon, color: state == 'available' ? c.ok : c.tx2),
      title: title,
      subtitle: _label(context, state),
    );
    final mods = <String, String>{
      'microphone': needsMic ? mic : 'unknown',
      'camera': needsCamera ? camera : 'unknown',
      'speaker': needsSound
          ? (sound == null ? 'unknown' : (sound! ? 'available' : 'declined'))
          : 'unknown',
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.engReadyTitle, style: context.type.h2),
        const SizedBox(height: 8),
        Text(l.engReadyIntro, style: context.type.body.copyWith(color: c.tx2)),
        const SizedBox(height: 16),
        if (needsMic) row(Symbols.mic, l.engMicrophone, mic),
        if (needsCamera) row(Symbols.videocam, l.engCamera, camera),
        if (needsSound)
          MfCard(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.engSoundQuestion, style: context.type.body),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    MfChip(
                      label: l.engSoundOn,
                      selected: sound == true,
                      onTap: () => setState(() => sound = true),
                    ),
                    MfChip(
                      label: l.engSoundOff,
                      selected: sound == false,
                      onTap: () => setState(() => sound = false),
                    ),
                  ],
                ),
              ],
            ),
          ),
        if (!needsMic && !needsCamera && !needsSound)
          Text(
            l.engReadyNothingNeeded,
            style: context.type.body.copyWith(color: c.tx2),
          ),
        if (mic == 'denied' || camera == 'denied')
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: MfBanner(
              icon: Symbols.info,
              title: l.engDeniedNote,
              tone: MfTone.info,
            ),
          ),
        const SizedBox(height: 20),
        RunActions([
          RunAction(
            l.engStart,
            widget.busy || checking || (needsSound && sound == null)
                ? null
                : () => widget.onReady(mods),
            loading: widget.busy || checking,
          ),
        ]),
      ],
    );
  }
}

class _StageCard extends StatelessWidget {
  const _StageCard({
    required this.title,
    required this.intro,
    required this.onGo,
  });
  final String title, intro;
  final VoidCallback onGo;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (!context.isWide) const SizedBox(height: 24),
      Semantics(header: true, child: Text(title, style: context.type.h2)),
      const SizedBox(height: 8),
      Text(
        intro,
        style: context.type.bodyLarge.copyWith(color: context.mf.tx2),
      ),
      const SizedBox(height: 24),
      RunActions([RunAction(context.l10n.engContinue, onGo)]),
    ],
  );
}

class _TaskIntroCard extends StatelessWidget {
  const _TaskIntroCard({
    required this.task,
    required this.busy,
    required this.onBegin,
    required this.onSkip,
  });
  final RunTask task;
  final bool busy;
  final VoidCallback onBegin, onSkip;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.mf;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            MfIconTile(kindIcon(task.kind), tone: MfTone.primary),
            const SizedBox(width: 12),
            Expanded(child: Text(task.title, style: context.type.h3)),
          ],
        ),
        const SizedBox(height: 12),
        Text(task.why, style: context.type.body.copyWith(color: c.tx2)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            if (task.minutes != null)
              MfBadge(l.engAboutMinutes(task.minutes!.ceil())),
            MfBadge(layerLabel(l, task.layer), tone: MfTone.info),
          ],
        ),
        const SizedBox(height: 20),
        RunActions([
          RunAction(l.engBegin, busy ? null : onBegin),
          RunAction(
            task.declinable ? l.engLeaveOut : l.engNotNow,
            busy ? null : onSkip,
            variant: MfButtonVariant.ghost,
          ),
        ], note: !task.declinable && task.required ? l.engSkipNote : null),
      ],
    );
  }
}

class _Info extends StatelessWidget {
  const _Info({
    required this.icon,
    required this.title,
    required this.body,
    required this.action,
  });
  final IconData icon;
  final String title, body;
  final Widget action;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (!context.isWide) const SizedBox(height: 32),
      Align(
        alignment: AlignmentDirectional.centerStart,
        child: MfIconTile(icon, size: MfTileSize.large),
      ),
      const SizedBox(height: 16),
      Semantics(
        header: true,
        liveRegion: true,
        child: Text(title, style: context.type.h2),
      ),
      const SizedBox(height: 8),
      Text(body, style: context.type.body.copyWith(color: context.mf.tx2)),
      const SizedBox(height: 24),
      action,
    ],
  );
}

class _Problem extends StatelessWidget {
  const _Problem({required this.message, required this.onRetry});
  final String message;
  final VoidCallback onRetry;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 40),
    child: MfBanner(
      icon: Symbols.cloud_off,
      title: message,
      tone: MfTone.warn,
      action: MfButton.soft(
        label: context.l10n.engTryAgain,
        onPressed: onRetry,
        size: MfButtonSize.dense,
      ),
    ),
  );
}
