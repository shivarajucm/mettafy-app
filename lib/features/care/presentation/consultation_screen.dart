import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../app/router/routes.dart';
import '../../../core/api/api_providers.dart';
import '../../../core/call/call_session.dart';
import '../../../core/call/call_widgets.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/i18n/i18n.dart';
import '../../../core/flags/build_flags.dart';
import '../../../shared/models/models.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/care_repository.dart';
import 'shared/care_widgets.dart';
import 'shared/care_load.dart';

/// Route `/consultation/:id` · MOB / Appointment / Video Consultation.
/// Immersive on every size, always on the night ground.
///
/// The call runs through [CallSession] (Cloudflare Realtime via our API; a
/// simulated call when the server has no keys).
///
/// States: device check (`?state=check`, real camera and microphone, nothing
/// sent), waiting room, connecting, in call, weak connection, reconnecting,
/// camera not working, chat open. Design review can open the simulated
/// states with `?state=call|weak|reconnecting|camera-failure|chat`;
/// long-press the connection badge to cycle the connection quality there.
class ConsultationScreen extends ConsumerStatefulWidget {
  const ConsultationScreen({super.key, required this.id});

  final String id;

  @override
  ConsumerState<ConsultationScreen> createState() => _ConsultationScreenState();
}

class _ConsultationScreenState extends ConsumerState<ConsultationScreen> {
  CallSession? _session;
  bool _chat = false;
  bool _testOnly = false;
  bool _leaving = false;
  final _input = TextEditingController();

  CallSession get _call => _session!;
  CallPhase get _phase => _call.phase;
  CallNet get _net => _call.net;
  bool get _mic => _call.mic;
  bool get _cam => _call.cam;
  bool get _cameraFailed => _call.cameraFailed;
  Duration get _elapsed => _call.elapsed;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_session != null) return;
    final q = GoRouterState.of(context).uri.queryParameters['state'];
    // The device check is real; the simulated call states are for design
    // review only, so members never see a made-up call.
    final s = q == 'check' || designPreviews ? q : null;
    final call = _session = CallSession(
      api: ref.read(apiClientProvider),
      code: widget.id,
    )..addListener(_onCall);
    const at = Duration(minutes: 12, seconds: 4);
    switch (s) {
      case 'check':
        _testOnly = true;
        call.preview();
      case 'camera-failure':
        call
          ..demo = true
          ..markCameraFailed();
      case 'call':
        call.demoAt(CallPhase.call, at: at);
      case 'weak':
        call.demoAt(CallPhase.call, n: CallNet.weak, at: at);
      case 'reconnecting':
        call.demoAt(CallPhase.call, n: CallNet.reconnecting, at: at);
      case 'chat':
        _chat = true;
        call.demoAt(CallPhase.call, at: at);
      default:
        call.preview();
    }
  }

  void _onCall() {
    if (!mounted) return;
    if (_call.phase == CallPhase.ended && !_leaving) {
      // The professional ended the consultation.
      _leaving = true;
      final a = ref.read(appointmentByIdProvider(widget.id));
      context.go(a == null ? Routes.appointments : Routes.feedback(a.id));
      return;
    }
    setState(() {});
  }

  @override
  void dispose() {
    _session?.removeListener(_onCall);
    _session?.dispose();
    _input.dispose();
    super.dispose();
  }

  void _join() => _call.join();

  void _cycleNet() => _call.cycleNet();

  Future<void> _leave(Appointment a) async {
    final l = context.l10n;
    final ok = await showMfConfirm(
      context,
      title: l.careLeaveConsultationTitle,
      body: l.careLeaveConsultationBody(
        formatTime(a.start.add(Duration(minutes: a.minutes))),
      ),
      cancel: l.careStay,
      confirm: l.careLeave,
      destructive: true,
    );
    if (ok == true && mounted) {
      _leaving = true;
      await _call.leave();
      if (mounted) context.go(Routes.feedback(a.id));
    }
  }

  Future<void> _leaveWaiting(Appointment a) async {
    _leaving = true;
    await _call.leave();
    if (mounted) context.go(Routes.appointment(a.id));
  }

  void _exitCheck(Appointment a) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(Routes.appointment(a.id));
    }
  }

  String get _clock {
    final m = _elapsed.inMinutes.toString().padLeft(2, '0');
    final s = (_elapsed.inSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final a = ref.watch(appointmentByIdProvider(widget.id));
    if (a == null) return const CareAppointmentMissing();
    return Theme(
      data: MfTheme.dark(),
      child: Builder(
        builder: (context) {
          final inCall =
              _phase == CallPhase.call || _phase == CallPhase.connecting;
          return PopScope(
            canPop: !inCall,
            onPopInvokedWithResult: (didPop, _) {
              if (!didPop) _leave(a);
            },
            child: Material(
              color: MfColors.midnight,
              child: DecoratedBox(
                decoration: const BoxDecoration(gradient: MfGradients.night),
                child: SafeArea(
                  child: switch (_phase) {
                    CallPhase.check => _check(context, a),
                    _ => _callLayout(context, a),
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ── Device check / waiting room ─────────────────────────────────────────

  Widget _check(BuildContext context, Appointment a) {
    final p = a.professional;
    final t = context.type;
    final soft = Colors.white.withValues(alpha: .8);
    final l = context.l10n;

    final preview = AspectRatio(
      aspectRatio: 3 / 4,
      child: _Surface(
        child: _cam && _call.hasLocalVideo
            ? Semantics(
                label: l.careYourCameraPreview,
                child: CallVideo(
                  renderer: _call.local,
                  show: true,
                  mirror: true,
                  fallback: const SizedBox.shrink(),
                ),
              )
            : Center(
                child: _cameraFailed
                    ? Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const MfIconTile(
                            Symbols.videocam_off,
                            tone: MfTone.warn,
                            size: MfTileSize.large,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            l.careCameraNotAvailable,
                            style: t.cardTitle.copyWith(color: Colors.white),
                          ),
                        ],
                      )
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          MfIcon(
                            _cam ? Symbols.person : Symbols.videocam_off,
                            size: 56,
                            color: soft,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _cam ? l.careStartingCamera : l.careCameraIsOff,
                            style: t.caption.copyWith(color: soft),
                          ),
                        ],
                      ),
              ),
      ),
    );

    final errorBanner = _call.error == null
        ? null
        : Padding(
            padding: const EdgeInsetsDirectional.only(bottom: 16),
            child: MfBanner(
              icon: Symbols.error,
              tone: MfTone.warn,
              title: l.careCouldntConnect,
              body: _call.error,
            ),
          );

    final controls = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ?errorBanner,
        if (_cameraFailed) ...[
          CareHeading(
            l.careCameraNotWorkingTitle,
            style: t.h2.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(
            l.careCameraNotWorkingBody(p.shortName),
            style: t.body.copyWith(color: soft),
          ),
        ] else ...[
          CareHeading(
            _testOnly ? l.careCheckCameraMic : l.careReadyToJoin,
            style: t.h2.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(
            _testOnly
                ? l.careDeviceCheckNote
                : l.careReadyToJoinBody(formatLong(a.start), p.name),
            style: t.body.copyWith(color: soft),
          ),
        ],
        const SizedBox(height: 20),
        Row(
          children: [
            MfIcon(_mic ? Symbols.mic : Symbols.mic_off, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(
              child: Semantics(
                label: _mic ? l.careMicPickingUp : l.careMicIsOff,
                child: ExcludeSemantics(
                  child: MfWaveform(
                    bars: 20,
                    height: 28,
                    color: Colors.white,
                    idle: !_mic,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _CallButton(
              icon: _mic ? Symbols.mic : Symbols.mic_off,
              label: _mic ? l.careMuteMic : l.careUnmuteMic,
              off: !_mic,
              onTap: _call.toggleMic,
            ),
            _CallButton(
              icon: _cam ? Symbols.videocam : Symbols.videocam_off,
              label: _cam ? l.careTurnCameraOff : l.careTurnCameraOn,
              off: !_cam,
              onTap: _cameraFailed ? null : _call.toggleCam,
            ),
          ],
        ),
        const SizedBox(height: 24),
        if (_cameraFailed) ...[
          MfButton(
            label: l.careJoinWithAudio,
            icon: Symbols.call,
            size: MfButtonSize.large,
            variant: MfButtonVariant.onImage,
            expand: true,
            onPressed: _join,
          ),
          const SizedBox(height: 8),
          MfButton(
            label: l.careTestCameraAgain,
            variant: MfButtonVariant.glass,
            expand: true,
            onPressed: _call.retryCamera,
          ),
        ] else if (_testOnly) ...[
          MfButton(
            label: l.careEverythingWorks,
            icon: Symbols.check,
            size: MfButtonSize.large,
            variant: MfButtonVariant.onImage,
            expand: true,
            onPressed: () => _exitCheck(a),
          ),
          const SizedBox(height: 8),
          MfButton(
            label: l.careMyCameraNotWorking,
            variant: MfButtonVariant.glass,
            expand: true,
            onPressed: _call.markCameraFailed,
          ),
        ] else
          MfButton(
            label: l.careJoinNow,
            icon: Symbols.videocam,
            size: MfButtonSize.large,
            variant: MfButtonVariant.onImage,
            expand: true,
            onPressed: _join,
          ),
      ],
    );

    return Column(
      children: [
        MfTopBar(
          light: true,
          backIcon: Symbols.close,
          backLabel: l.careClose,
          onBack: () => _exitCheck(a),
          titleWidget: Text(
            _testOnly ? l.careDeviceCheck : l.careVideoConsultation,
            style: t.section.copyWith(color: Colors.white),
          ),
        ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, box) {
              final wide = box.maxWidth >= 760;
              if (wide) {
                return Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(32),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 960),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(child: MfRise(child: preview)),
                          const SizedBox(width: 40),
                          Expanded(child: MfRise(index: 1, child: controls)),
                        ],
                      ),
                    ),
                  ),
                );
              }
              return SingleChildScrollView(
                padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          maxHeight: box.maxHeight * .42,
                        ),
                        child: MfRise(child: preview),
                      ),
                    ),
                    const SizedBox(height: 24),
                    MfRise(index: 1, child: controls),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ── Waiting, connecting and in call ─────────────────────────────────────

  Widget _callLayout(BuildContext context, Appointment a) {
    final p = a.professional;
    final t = context.type;
    final soft = Colors.white.withValues(alpha: .8);
    final reduce = context.reduceMotion;
    final l = context.l10n;

    final (netIcon, netLabel, netTone) = switch (_net) {
      CallNet.good => (Symbols.signal_cellular_alt, l.careNetGood, null),
      CallNet.weak => (
        Symbols.signal_cellular_alt_1_bar,
        l.careNetWeak,
        MfTone.warn,
      ),
      CallNet.reconnecting => (
        Symbols.sync_problem,
        l.careNetReconnecting,
        MfTone.warn,
      ),
    };

    final header = Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 8),
      child: Row(
        children: [
          Semantics(
            label: _phase == CallPhase.call
                ? l.carePrivateSessionElapsed(_clock)
                : l.carePrivateSession,
            child: ExcludeSemantics(
              child: MfBadge(
                _phase == CallPhase.call
                    ? l.carePrivateClock(_clock)
                    : l.carePrivate,
                icon: Symbols.lock,
                onImage: true,
              ),
            ),
          ),
          const Spacer(),
          if (_phase == CallPhase.call)
            MfPressable(
              onTap: () => _connectionSheet(context),
              onLongPress: _cycleNet,
              semanticLabel: l.careNetSemantics(netLabel),
              borderRadius: BorderRadius.circular(MfRadius.pill),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 44),
                child: Center(
                  widthFactor: 1,
                  child: netTone == null
                      ? MfBadge(netLabel, icon: netIcon, onImage: true)
                      : MfBadge(netLabel, icon: netIcon, tone: netTone),
                ),
              ),
            ),
        ],
      ),
    );

    final showRemote =
        _phase == CallPhase.call && _call.hasRemoteVideo && _call.peerCam;
    final remote = _Surface(
      dashed: !showRemote,
      child: Stack(
        children: [
          if (showRemote)
            Positioned.fill(
              child: Semantics(
                label: l.careVideoOf(p.name),
                child: CallVideo(
                  renderer: _call.remote,
                  show: true,
                  fallback: const SizedBox.shrink(),
                ),
              ),
            )
          else
            Positioned.fill(
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      MfAvatar(p.initials, size: 72, coral: true),
                      const SizedBox(height: 8),
                      Text(
                        p.name,
                        style: t.cardTitle.copyWith(color: Colors.white),
                      ),
                      const SizedBox(height: 4),
                      Semantics(
                        liveRegion: true,
                        child: Text(switch (_phase) {
                          CallPhase.waiting when _call.peerLeft =>
                            l.carePeerLeft(p.shortName),
                          CallPhase.waiting => l.carePeerTold(p.shortName),
                          CallPhase.connecting => l.careConnecting,
                          _ when !_call.peerMic => l.carePeerMutedCamOff(
                            p.shortName,
                          ),
                          _ => l.careCameraOff,
                        }, style: t.caption.copyWith(color: soft)),
                      ),
                      if (_phase == CallPhase.waiting && _call.peerLeft) ...[
                        const SizedBox(height: 16),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Text(
                            l.careStayHereRejoin(
                              p.shortName,
                              formatTime(
                                a.start.add(Duration(minutes: a.minutes)),
                              ),
                            ),
                            textAlign: TextAlign.center,
                            style: t.bodySmall.copyWith(color: soft),
                          ),
                        ),
                      ] else if (_phase == CallPhase.waiting) ...[
                        const SizedBox(height: 16),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Text(
                            l.careWaitingRoom(p.shortName, formatTime(a.start)),
                            textAlign: TextAlign.center,
                            style: t.bodySmall.copyWith(color: soft),
                          ),
                        ),
                      ],
                      if (_phase == CallPhase.connecting && !reduce) ...[
                        const SizedBox(height: 16),
                        const SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          // Self view.
          PositionedDirectional(
            end: 12,
            bottom: 12,
            child: Semantics(
              label: _cam ? l.careYourCameraPreview : l.careYourCameraIsOff,
              child: Container(
                width: 96,
                height: 132,
                decoration: BoxDecoration(
                  color: MfColors.dark.el,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white.withValues(alpha: .2)),
                ),
                clipBehavior: Clip.antiAlias,
                alignment: Alignment.center,
                child: ExcludeSemantics(
                  child: CallVideo(
                    renderer: _call.local,
                    show: _cam && _call.hasLocalVideo,
                    mirror: true,
                    fallback: _cam
                        ? Text(
                            l.careYou,
                            style: t.caption.copyWith(color: soft),
                          )
                        : MfIcon(Symbols.videocam_off, color: soft),
                  ),
                ),
              ),
            ),
          ),
          if (!_mic)
            PositionedDirectional(
              start: 12,
              bottom: 12,
              child: MfBadge(
                l.careYouAreMuted,
                icon: Symbols.mic_off,
                onImage: true,
              ),
            ),
          if (_net == CallNet.reconnecting && _phase == CallPhase.call)
            Positioned.fill(child: _Reconnecting(onLeave: () => _leave(a))),
        ],
      ),
    );

    final controls = Padding(
      padding: const EdgeInsetsDirectional.only(top: 20, bottom: 8),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 16,
        runSpacing: 12,
        children: [
          _CallButton(
            icon: _mic ? Symbols.mic : Symbols.mic_off,
            label: _mic ? l.careMuteMic : l.careUnmuteMic,
            off: !_mic,
            onTap: _call.toggleMic,
          ),
          _CallButton(
            icon: _cam ? Symbols.videocam : Symbols.videocam_off,
            label: _cam ? l.careTurnCameraOff : l.careTurnCameraOn,
            off: !_cam,
            onTap: _cameraFailed ? null : _call.toggleCam,
          ),
          _CallButton(
            icon: Symbols.chat,
            label: _chat ? l.careCloseChat : l.careOpenChat,
            active: _chat,
            onTap: _phase == CallPhase.call
                ? () => setState(() => _chat = !_chat)
                : null,
          ),
          _CallButton(
            icon: Symbols.call_end,
            label: _phase == CallPhase.call
                ? l.careLeaveConsultation
                : l.careLeaveWaitingRoom,
            end: true,
            onTap: _phase == CallPhase.call
                ? () => _leave(a)
                : () => _leaveWaiting(a),
          ),
        ],
      ),
    );

    final weakBanner = _net == CallNet.weak && _phase == CallPhase.call
        ? Padding(
            padding: const EdgeInsetsDirectional.only(bottom: 12),
            child: MfBanner(
              icon: Symbols.network_check,
              tone: MfTone.warn,
              title: l.careSlowConnectionTitle,
              body: l.careSlowConnectionBody,
              action: MfButton.ghost(
                label: _cam ? l.careAudioOnly : l.careOnAudio,
                onPressed: _cam ? () => _call.setCam(false) : null,
              ),
            ),
          )
        : null;

    return LayoutBuilder(
      builder: (context, box) {
        final wide = box.maxWidth >= 900;
        final stage = Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
            wide ? 32 : 20,
            0,
            wide ? 32 : 20,
            wide ? 24 : 32,
          ),
          child: Column(
            children: [
              if (_call.error != null)
                Padding(
                  padding: const EdgeInsetsDirectional.only(bottom: 12),
                  child: MfBanner(
                    icon: Symbols.error,
                    tone: MfTone.warn,
                    title: l.careConnectionProblem,
                    body: _call.error,
                  ),
                ),
              ?weakBanner,
              Expanded(child: remote),
              controls,
            ],
          ),
        );
        final chat = CallChatPanel(
          messages: _call.messages,
          input: _input,
          otherName: p.shortName,
          onSend: () {
            if (_input.text.trim().isEmpty) return;
            if (_call.send(_input.text)) {
              _input.clear();
            } else {
              showMfToast(
                context,
                l.careChatNotReady(p.shortName),
                icon: Symbols.schedule,
              );
            }
          },
          onClose: () => setState(() => _chat = false),
        );

        return Column(
          children: [
            header,
            Expanded(
              child: wide
                  ? Row(
                      children: [
                        Expanded(child: stage),
                        AnimatedSize(
                          duration: context.motion(MfMotion.component),
                          child: _chat
                              ? Padding(
                                  padding: const EdgeInsetsDirectional.fromSTEB(
                                    0,
                                    0,
                                    24,
                                    24,
                                  ),
                                  child: SizedBox(width: 360, child: chat),
                                )
                              : const SizedBox(height: double.infinity),
                        ),
                      ],
                    )
                  : Stack(
                      children: [
                        Positioned.fill(child: stage),
                        if (_chat)
                          Positioned(
                            left: 12,
                            right: 12,
                            bottom: 12,
                            top: box.maxHeight * .28,
                            child: MfRise(child: chat),
                          ),
                      ],
                    ),
            ),
          ],
        );
      },
    );
  }

  void _connectionSheet(BuildContext context) {
    final l = context.l10n;
    showMfSheet<void>(
      context,
      title: l.careConnection,
      builder: (ctx) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(switch (_net) {
            CallNet.good => l.careNetGoodBody,
            CallNet.weak => l.careNetWeakBody,
            CallNet.reconnecting => l.careNetReconnectingBody,
          }, style: ctx.type.body),
          const SizedBox(height: 16),
          MfButton.secondary(
            label: _cam ? l.careSwitchToAudio : l.careTurnVideoOn,
            expand: true,
            onPressed: () {
              Navigator.of(ctx).pop();
              _call.toggleCam();
            },
          ),
        ],
      ),
    );
  }
}

/// Dark glass surface for video areas (dashed outline marks a placeholder).
class _Surface extends StatelessWidget {
  const _Surface({required this.child, this.dashed = false});
  final Widget child;
  final bool dashed;

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: .04),
      borderRadius: BorderRadius.circular(28),
      border: Border.all(
        color: Colors.white.withValues(alpha: dashed ? .4 : .2),
        width: 1.5,
      ),
    ),
    clipBehavior: Clip.antiAlias,
    child: child,
  );
}

class _Reconnecting extends StatelessWidget {
  const _Reconnecting({required this.onLeave});
  final VoidCallback onLeave;

  @override
  Widget build(BuildContext context) {
    final t = context.type;
    final l = context.l10n;
    return Container(
      color: context.mf.scrim,
      alignment: Alignment.center,
      padding: const EdgeInsets.all(24),
      child: Semantics(
        liveRegion: true,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!context.reduceMotion)
              const SizedBox.square(
                dimension: 28,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: Colors.white,
                ),
              )
            else
              const MfIcon(Symbols.sync_problem, size: 32, color: Colors.white),
            const SizedBox(height: 16),
            Text(
              l.careReconnectingEllipsis,
              style: t.h3.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 6),
            Text(
              l.careReconnectingBody,
              textAlign: TextAlign.center,
              style: t.bodySmall.copyWith(
                color: Colors.white.withValues(alpha: .85),
              ),
            ),
            const SizedBox(height: 16),
            MfButton(
              label: l.careLeaveInstead,
              variant: MfButtonVariant.glass,
              onPressed: onLeave,
            ),
          ],
        ),
      ),
    );
  }
}

/// 56 px round control on the night ground; the end button is a coral pill.
class _CallButton extends StatelessWidget {
  const _CallButton({
    required this.icon,
    required this.label,
    this.onTap,
    this.off = false,
    this.active = false,
    this.end = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final bool off;
  final bool active;
  final bool end;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final bg = end
        ? c.coral
        : off
        ? Colors.white
        : active
        ? Colors.white.withValues(alpha: .28)
        : Colors.white.withValues(alpha: .14);
    final fg = end || off ? MfColors.ink : Colors.white;
    return Tooltip(
      message: label,
      child: MfPressable(
        onTap: onTap,
        semanticLabel: label,
        selected: end ? null : (off || active),
        borderRadius: BorderRadius.circular(28),
        builder: (context, s, child) => AnimatedContainer(
          duration: MfMotion.micro,
          width: end ? 72 : 56,
          height: 56,
          decoration: BoxDecoration(
            color: onTap == null
                ? Colors.white.withValues(alpha: .06)
                : (s.hovered ? Color.lerp(bg, Colors.white, .12) : bg),
            borderRadius: BorderRadius.circular(28),
          ),
          alignment: Alignment.center,
          child: child,
        ),
        child: MfIcon(
          icon,
          color: onTap == null ? Colors.white.withValues(alpha: .4) : fg,
          fill: end,
        ),
      ),
    );
  }
}
