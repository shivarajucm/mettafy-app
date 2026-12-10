import 'dart:async';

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
import '../data/assessment_repository.dart';
import '../data/engine_api.dart';
import '../domain/assessment_models.dart';
import 'instrument_intro_screen.dart';
import 'shared/assess_widgets.dart';
import 'shared/questionnaire_parts.dart';
import '../../../core/flags/build_flags.dart';

enum _Phase { question, safety, processing }

/// Route `/assess/:id/run` · MOB / Assessment / Question, Pause and Resume,
/// Processing. One question per step; a guided flow, so a single responsive
/// layout that centres at 640 px on wide screens.
///
/// Design-review query `?demo=safety|expired|processing` opens those states.
///
/// `?run=<id>&task=<key>`: a step of a guided assessment. Consent was given
/// for the whole assessment, so the check starts at once, and the result is
/// handed to the assessment before returning to it.
class QuestionnaireScreen extends ConsumerStatefulWidget {
  const QuestionnaireScreen({super.key, required this.id});

  final String id;

  @override
  ConsumerState<QuestionnaireScreen> createState() =>
      _QuestionnaireScreenState();
}

class _QuestionnaireScreenState extends ConsumerState<QuestionnaireScreen> {
  _Phase _phase = _Phase.question;
  bool _heldOffline = false;
  String? _recordId;
  Timer? _timer;
  bool _demoApplied = false;
  String? _runId;
  String? _taskKey;
  bool _autoStarting = false;

  String get id => widget.id;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_demoApplied) return;
    _demoApplied = true;
    final qp = GoRouterState.of(context).uri.queryParameters;
    _runId = qp['run'];
    _taskKey = qp['task'];
    final demo = designPreviews
        ? GoRouterState.of(context).uri.queryParameters['demo']
        : null;
    switch (demo) {
      case 'safety':
        _phase = _Phase.safety;
      case 'processing':
        _phase = _Phase.processing;
      case 'expired':
        WidgetsBinding.instance.addPostFrameCallback((_) => _expired());
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  AssessmentSession get _session =>
      ref.read(assessSessionsProvider)[id] ??
      AssessmentSession(instrumentId: id, updatedAt: DateTime.now());

  AssessmentSessionsNotifier get _sessions =>
      ref.read(assessSessionsProvider.notifier);

  /// Saves the answer on the server. Support appears at once on a safety
  /// item (display hint, works offline); the server records the safety
  /// event on the same call and its answer is final.
  Future<void> _pick(Instrument ins, int index, int value) async {
    if (isSafetyAnswer(ins, index, value)) {
      setState(() => _phase = _Phase.safety);
    }
    try {
      final safety = await _sessions.answer(id, index, value);
      if (safety != null && mounted && _phase == _Phase.question) {
        setState(() => _phase = _Phase.safety);
      }
    } on ApiException catch (e) {
      if (mounted) showMfToast(context, e.message);
    }
  }

  Future<void> _guard(Future<void> f) async {
    try {
      await f;
    } on ApiException catch (e) {
      if (mounted) showMfToast(context, e.message);
    }
  }

  /// Next question that applies (an entry question answered "No" ends the
  /// check; the daily-life question is asked only after a reported problem).
  void _advance(Instrument ins, int index) {
    final next = ins.nextAfter(index, _session.answers);
    if (next != null) {
      _guard(_sessions.goTo(id, next));
    } else {
      _finish();
    }
  }

  /// The server scores the check. Offline: the answers wait and the result
  /// is worked out on retry.
  Future<void> _finish() async {
    setState(() {
      _phase = _Phase.processing;
      _heldOffline = false;
      _recordId = null;
    });
    final started = DateTime.now();
    try {
      final record = await _sessions.complete(id);
      if (!mounted) return;
      setState(() => _recordId = record.id);
      // A calm moment on the processing screen, never a flash.
      final wait =
          const Duration(milliseconds: 1800) -
          DateTime.now().difference(started);
      _timer?.cancel();
      _timer = Timer(wait.isNegative ? Duration.zero : wait, _showResult);
    } on ApiException catch (e) {
      if (!mounted) return;
      if (e.offline) {
        setState(() => _heldOffline = true);
      } else {
        setState(() => _phase = _Phase.question);
        showMfToast(context, e.message);
      }
    }
  }

  void _showResult() {
    if (!mounted) return;
    _timer?.cancel();
    final r = _recordId;
    if (r == null) return; // still working it out
    if (_runId != null && _taskKey != null) {
      _backToRun(r);
      return;
    }
    context.go('${Routes.result(id)}?record=$r');
  }

  /// Hands the saved result to the guided assessment, then returns to it.
  Future<void> _backToRun(String resultId) async {
    try {
      await ref
          .read(engineApiProvider)
          .questionnaire(_runId!, _taskKey!, resultId);
    } on ApiException catch (e) {
      if (mounted) showMfToast(context, e.message);
    }
    if (mounted) context.go(Routes.run(_runId!));
  }

  /// Inside a guided assessment there is no separate intro: start the check.
  void _autoStart() {
    if (_autoStarting) return;
    _autoStarting = true;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      try {
        await _sessions.start(id);
      } on ApiException catch (e) {
        if (!mounted) return;
        showMfToast(context, e.message);
        context.go(Routes.run(_runId!));
      }
    });
  }

  String get _exitRoute => _runId != null ? Routes.run(_runId!) : Routes.assess;

  Future<void> _pause() async {
    final s = _session;
    final choice = await showPauseSheet(
      context,
      answered: s.answeredCount,
      resumeAt: s.index,
    );
    if (!mounted) return;
    switch (choice) {
      case PauseChoice.saveAndExit:
        if (s.answeredCount > 0) {
          showMfToast(context, context.l10n.assessSavedToast(s.index + 1));
        } else {
          unawaited(_guard(_sessions.discard(id)));
        }
        context.go(_exitRoute);
      case PauseChoice.discard:
        final ok = await showMfConfirm(
          context,
          title: context.l10n.assessLeaveTitle,
          body: context.l10n.assessLeaveBody,
          cancel: context.l10n.assessKeepMyAnswers,
          confirm: context.l10n.assessDiscardAndLeave,
          destructive: true,
        );
        if (ok == true && mounted) {
          try {
            await _sessions.discard(id);
          } on ApiException catch (e) {
            if (mounted) showMfToast(context, e.message);
            return;
          }
          if (mounted) context.go(_exitRoute);
        }
      case PauseChoice.keepGoing || null:
        break;
    }
  }

  Future<void> _expired() async {
    if (!mounted) return;
    final s = _session;
    final again = await showSessionExpired(
      context,
      answered: s.answeredCount,
      resumeAt: s.index,
    );
    if (!mounted) return;
    if (again == true) {
      showMfToast(context, context.l10n.assessSignedInToast(s.index + 1));
    } else {
      context.go(Routes.assess);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ins = ref.watch(instrumentProvider(id));
    if (ins == null) return const CheckNotFound();
    if (ins.locked) return InstrumentIntroScreen(id: id);

    final sessions = ref.watch(assessSessionsProvider);
    final status = ref.watch(assessStatusProvider);
    final offline = status.offline;
    final demo = designPreviews
        ? GoRouterState.of(context).uri.queryParameters['demo']
        : null;
    final saved = sessions[id];
    if (saved == null && _phase == _Phase.question && demo == null) {
      // Consent comes first: no session means the details screen (a guided
      // assessment already asked for it).
      if (status.sessionsLoaded && _runId != null) {
        _autoStart();
        return const _Loading();
      }
      if (status.sessionsLoaded) return InstrumentIntroScreen(id: id);
      if (status.error != null && !status.offline) {
        return _LoadProblem(
          onRetry: ref.read(assessStatusProvider.notifier).retry,
        );
      }
      return const _Loading();
    }
    final session =
        saved ?? AssessmentSession(instrumentId: id, updatedAt: DateTime.now());
    final n = ins.count;
    final index = session.index.clamp(0, n - 1);
    final q = ins.questions[index];
    final selected = session.answers[index];
    final wide = context.isWide;
    final c = context.mf;

    Widget body;
    switch (_phase) {
      case _Phase.safety:
        body = SafetyInterstitial(
          onContinue: () {
            setState(() => _phase = _Phase.question);
            _advance(ins, index);
          },
        );
      case _Phase.processing:
        body = ProcessingView(
          offline: _heldOffline,
          onShow: _showResult,
          onRetry: _finish,
        );
      case _Phase.question:
        final question = AnimatedSwitcher(
          duration: context.motion(MfMotion.screen),
          switchInCurve: MfMotion.enter,
          switchOutCurve: MfMotion.exit,
          transitionBuilder: (child, a) => FadeTransition(
            opacity: a,
            child: context.reduceMotion
                ? child
                : SlideTransition(
                    position: Tween(
                      begin: Offset(
                        Directionality.of(context) == TextDirection.rtl
                            ? -.04
                            : .04,
                        0,
                      ),
                      end: Offset.zero,
                    ).animate(a),
                    child: child,
                  ),
          ),
          layoutBuilder: (current, previous) => Stack(
            alignment: Alignment.topCenter,
            children: [...previous, ?current],
          ),
          child: KeyedSubtree(
            key: ValueKey(index),
            child: QuestionBody(
              instrument: ins,
              index: index,
              selected: selected,
              onPick: (v) => _pick(ins, index, v),
              onSkip: q.skippable
                  ? () {
                      _guard(_sessions.skip(id, index));
                      _advance(ins, index);
                    }
                  : null,
              onWhy: () => showWhyAsked(context, ins, index),
            ),
          ),
        );
        final answersNow = {...session.answers, index: ?selected};
        final last = ins.nextAfter(index, answersNow) == null;
        final previous = ins.previousBefore(index, session.answers);
        final footer = Row(
          children: [
            PreviousButton(
              onPressed: previous != null
                  ? () => _guard(_sessions.goTo(id, previous))
                  : null,
            ),
            const SizedBox(width: 8),
            // Phones: a full-width thumb target. Wide screens: sized to the
            // label at the end of the row, like the rest of the web app.
            if (wide) const Spacer(),
            if (wide)
              MfButton(
                label: last
                    ? context.l10n.assessSeeMyResult
                    : context.l10n.assessNext,
                size: MfButtonSize.large,
                trailingIcon: last ? null : Symbols.arrow_forward,
                minWidth: 200,
                onPressed: selected == null ? null : () => _advance(ins, index),
              )
            else
              Expanded(
                child: MfButton(
                  label: last
                      ? context.l10n.assessSeeMyResult
                      : context.l10n.assessNext,
                  size: MfButtonSize.large,
                  expand: true,
                  onPressed: selected == null
                      ? null
                      : () => _advance(ins, index),
                ),
              ),
          ],
        );
        body = Column(
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: QuestionTopBar(index: index, total: n, onPause: _pause),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsetsDirectional.fromSTEB(
                  20,
                  wide ? 32 : 16,
                  20,
                  24,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 640),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (offline) ...[
                          const AssessSyncBanner(),
                          const SizedBox(height: 16),
                        ],
                        if (wide) ...[
                          Text(
                            ins.title,
                            style: context.type.bodySmall.copyWith(
                              color: c.tx2,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                        question,
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 16),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 640),
                  child: footer,
                ),
              ),
            ),
          ],
        );
    }

    final guard = _phase == _Phase.question && session.answeredCount > 0;
    return PopScope(
      canPop: !guard,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _pause();
      },
      child: Material(
        color: c.bg,
        child: SafeArea(child: body),
      ),
    );
  }
}

class _Loading extends StatelessWidget {
  const _Loading();

  @override
  Widget build(BuildContext context) => Material(
    color: context.mf.bg,
    child: const SafeArea(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            AssessSyncBanner(),
            SizedBox(height: 16),
            MfSkeletonCard(lines: 2),
            SizedBox(height: 16),
            MfSkeletonCard(lines: 4),
          ],
        ),
      ),
    ),
  );
}

class _LoadProblem extends StatelessWidget {
  const _LoadProblem({required this.onRetry});
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Material(
    color: context.mf.bg,
    child: SafeArea(
      child: Column(
        children: [
          MfTopBar(onBack: () => context.go(Routes.assess)),
          Padding(
            padding: const EdgeInsets.all(20),
            child: MfErrorBanner(onRetry: onRetry),
          ),
        ],
      ),
    ),
  );
}
