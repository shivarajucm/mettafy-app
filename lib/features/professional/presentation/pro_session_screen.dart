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
import '../../../shared/widgets/widgets.dart';
import '../data/pro_providers.dart';
import '../domain/pro_models.dart';
import 'shared/pro_format.dart';
import 'shared/pro_ui.dart';

/// Route `/pro/session/:id` · immersive consultation from the clinician's
/// side: video stage, controls, and a client summary / notes pad panel.
/// Opening the screen joins the call ([CallSession]: Cloudflare Realtime via
/// our API, or a simulated call when the server has no keys).
/// One responsive layout: the panel docks at ≥ 1000 px and opens as a
/// sheet below that.
class ProSessionScreen extends ConsumerStatefulWidget {
  const ProSessionScreen({super.key, required this.id});

  final String id;

  @override
  ConsumerState<ProSessionScreen> createState() => _ProSessionScreenState();
}

class _ProSessionScreenState extends ConsumerState<ProSessionScreen> {
  late final CallSession _call;
  bool _panel = true;
  bool _chat = false;
  int _seen = 0;
  int _tab = 0;
  final _notes = TextEditingController();
  final _input = TextEditingController();

  bool get _mic => _call.mic;
  bool get _cam => _call.cam;
  bool get _ended => _call.phase == CallPhase.ended;

  @override
  void initState() {
    super.initState();
    _call = CallSession(
      api: ref.read(apiClientProvider),
      code: widget.id,
      initialPhase: CallPhase.waiting,
    )..addListener(_onCall);
    _call.join();
  }

  void _onCall() {
    if (!mounted) return;
    final incoming = _call.messages.where((m) => !m.fromMe).length;
    if (!_chat && incoming > _seen) {
      final a = ref.read(proAppointmentProvider(widget.id));
      final who = a == null
          ? null
          : ref.read(proClientProvider(a.clientId))?.firstName;
      showMfToast(
        context,
        'New chat message${who == null ? '' : ' from $who'}',
        icon: Symbols.chat,
      );
    }
    _seen = incoming;
    setState(() {});
  }

  @override
  void dispose() {
    _call.removeListener(_onCall);
    _call.dispose();
    _notes.dispose();
    _input.dispose();
    super.dispose();
  }

  String get _elapsed {
    final d = _call.elapsed;
    final m = d.inMinutes.toString().padLeft(2, '0');
    final s = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  (IconData, String) get _netBadge => switch (_call.net) {
    _ when _call.phase != CallPhase.call => (Symbols.hourglass_top, 'Waiting'),
    CallNet.good => (Symbols.signal_cellular_alt, 'Good connection'),
    CallNet.weak => (Symbols.signal_cellular_alt_1_bar, 'Weak connection'),
    CallNet.reconnecting => (Symbols.sync_problem, 'Reconnecting'),
  };

  Future<void> _end() async {
    final ok = await showMfConfirm(
      context,
      title: 'End this consultation?',
      body:
          'The call closes for both of you. Your notes pad is kept so you can write the encounter note.',
      confirm: 'End consultation',
      destructive: true,
    );
    if (ok == true && mounted) await _call.end();
  }

  void _writeNote(ProAppointment a) {
    final notes = ref.read(notesProvider.notifier);
    final id = notes.create(a.clientId, a.type);
    if (_notes.text.trim().isNotEmpty) {
      notes.setSection(id, NoteSection.observation, _notes.text.trim());
    }
    ref.read(selectedNoteProvider.notifier).select(id);
    context.go(Routes.proNotes);
  }

  void _openPanelSheet(ProClient client) {
    showMfSheet<void>(
      context,
      title: 'During the consultation',
      builder: (ctx) => SizedBox(
        height: MediaQuery.sizeOf(ctx).height * .7,
        child: _SidePanel(
          client: client,
          notes: _notes,
          tab: _tab,
          onTab: (i) => setState(() => _tab = i),
          embedded: true,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final a = ref.watch(proAppointmentProvider(widget.id));
    final client = a == null ? null : ref.watch(proClientProvider(a.clientId));
    if (a == null || client == null) {
      return Scaffold(
        backgroundColor: context.mf.bg,
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
                child: MfEmptyState(
                  icon: Symbols.event_busy,
                  title: 'Consultation not found',
                  body:
                      'This appointment does not exist or is no longer part of your care relationships.',
                  action: 'Back to appointments',
                  onAction: () => context.go(Routes.proAppointments),
                ),
              ),
            ),
          ),
        ),
      );
    }

    final wide = MediaQuery.sizeOf(context).width >= 1000;

    final stage = _ended
        ? _EndedCard(
            client: client,
            duration: _elapsed,
            onNote: () => _writeNote(a),
            onBack: () => context.go(Routes.proAppointments),
          )
        : Column(
            children: [
              _TopBar(elapsed: _elapsed, net: _netBadge, onLeave: _end),
              if (_call.error != null)
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    wide ? 24 : 16,
                    0,
                    wide ? 24 : 16,
                    12,
                  ),
                  child: MfBanner(
                    icon: Symbols.error,
                    tone: MfTone.warn,
                    title: 'The call isn’t connected',
                    body: _call.error,
                    action: MfButton.ghost(
                      label: 'Try again',
                      onPressed: _call.join,
                    ),
                  ),
                ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: wide ? 24 : 16),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: _Stage(
                          client: client,
                          appointment: a,
                          call: _call,
                          small: !wide,
                        ),
                      ),
                      if (_chat)
                        Positioned(
                          right: 12,
                          bottom: 12,
                          top: wide ? 80 : 40,
                          width: wide ? 340 : null,
                          left: wide ? null : 12,
                          child: MfRise(
                            child: CallChatPanel(
                              messages: _call.messages,
                              input: _input,
                              otherName: client.firstName,
                              onSend: () {
                                if (_input.text.trim().isEmpty) return;
                                if (_call.send(_input.text)) {
                                  _input.clear();
                                } else {
                                  showMfToast(
                                    context,
                                    'Chat connects a moment after ${client.firstName} joins.',
                                    icon: Symbols.schedule,
                                  );
                                }
                              },
                              onClose: () => setState(() => _chat = false),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
                child: Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    _CallButton(
                      icon: _mic ? Symbols.mic : Symbols.mic_off,
                      label: _mic ? 'Mute microphone' : 'Unmute microphone',
                      off: !_mic,
                      onTap: _call.toggleMic,
                    ),
                    _CallButton(
                      icon: _cam ? Symbols.videocam : Symbols.videocam_off,
                      label: _cam ? 'Turn camera off' : 'Turn camera on',
                      off: !_cam,
                      onTap: _call.cameraFailed ? () {} : _call.toggleCam,
                    ),
                    _CallButton(
                      icon: Symbols.present_to_all,
                      label: 'Share screen',
                      onTap: () => showMfToast(
                        context,
                        'Screen sharing is coming soon.',
                        icon: Symbols.schedule,
                      ),
                    ),
                    _CallButton(
                      icon: Symbols.chat,
                      label: _chat ? 'Close chat' : 'Open chat',
                      on: _chat,
                      onTap: () => setState(() {
                        _chat = !_chat;
                        _seen = _call.messages.where((m) => !m.fromMe).length;
                      }),
                    ),
                    _CallButton(
                      icon: Symbols.clinical_notes,
                      label: wide
                          ? (_panel ? 'Hide client panel' : 'Show client panel')
                          : 'Open client summary and notes',
                      on: wide && _panel,
                      onTap: () => wide
                          ? setState(() => _panel = !_panel)
                          : _openPanelSheet(client),
                    ),
                    _EndButton(onTap: _end),
                  ],
                ),
              ),
            ],
          );

    return Scaffold(
      backgroundColor: MfColors.midnight,
      body: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: DefaultTextStyle.merge(
                style: const TextStyle(color: Colors.white),
                child: stage,
              ),
            ),
            if (wide && _panel && !_ended)
              SizedBox(
                width: 360,
                child: _SidePanel(
                  client: client,
                  notes: _notes,
                  tab: _tab,
                  onTab: (i) => setState(() => _tab = i),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ── Top bar ───────────────────────────────────────────────────────────────

class _TopBar extends StatelessWidget {
  const _TopBar({
    required this.elapsed,
    required this.net,
    required this.onLeave,
  });
  final String elapsed;
  final (IconData, String) net;
  final VoidCallback onLeave;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 16, 12),
      child: Row(
        children: [
          MfIconButton(
            icon: Symbols.arrow_back,
            label: 'Leave consultation',
            variant: MfIconButtonVariant.glass,
            onPressed: onLeave,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Semantics(
                  label: 'Private consultation, $elapsed elapsed',
                  excludeSemantics: true,
                  child: MfBadge(
                    'Private · $elapsed',
                    icon: Symbols.lock,
                    onImage: true,
                  ),
                ),
                const MfBadge(
                  'Not recorded',
                  icon: Symbols.radio_button_unchecked,
                  onImage: true,
                ),
                MfBadge(net.$2, icon: net.$1, onImage: true),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Stage ─────────────────────────────────────────────────────────────────

class _Stage extends StatelessWidget {
  const _Stage({
    required this.client,
    required this.appointment,
    required this.call,
    required this.small,
  });

  final ProClient client;
  final ProAppointment appointment;
  final CallSession call;
  final bool small;

  @override
  Widget build(BuildContext context) {
    final t = context.type;
    final soft = Colors.white.withValues(alpha: .8);
    final live = call.phase == CallPhase.call;
    final showRemote = live && call.hasRemoteVideo && call.peerCam;
    final status = switch (call.phase) {
      CallPhase.waiting when call.peerLeft =>
        '${client.firstName} has left the call. They can rejoin until the session ends.',
      CallPhase.waiting ||
      CallPhase.check => 'Waiting for ${client.firstName} to join',
      CallPhase.connecting => 'Connecting…',
      _ when !call.peerMic => 'Camera off · muted',
      _ => 'Camera off',
    };
    final card = Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .04),
        borderRadius: BorderRadius.circular(28),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          if (showRemote)
            Positioned.fill(
              child: CallVideo(
                renderer: call.remote,
                show: true,
                fallback: const SizedBox.shrink(),
              ),
            )
          else
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    MfAvatar(client.initials, size: small ? 72 : 96),
                    const SizedBox(height: 12),
                    Text(
                      client.name,
                      style: t.section.copyWith(color: Colors.white),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${appointment.type.label} · ${ProFormat.range(appointment.start, appointment.end)}',
                      textAlign: TextAlign.center,
                      style: t.caption.copyWith(color: soft),
                    ),
                    const SizedBox(height: 8),
                    Semantics(
                      liveRegion: true,
                      child: Text(
                        status,
                        textAlign: TextAlign.center,
                        style: t.caption.copyWith(color: soft),
                      ),
                    ),
                    if (call.phase == CallPhase.connecting &&
                        !context.reduceMotion) ...[
                      const SizedBox(height: 12),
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
          if (!call.mic)
            Positioned(
              left: 12,
              bottom: 12,
              child: MfBadge(
                'You are muted',
                icon: Symbols.mic_off,
                onImage: true,
              ),
            ),
          Positioned(
            right: 12,
            bottom: 12,
            child: Container(
              width: small ? 84 : 120,
              height: small ? 116 : 160,
              decoration: BoxDecoration(
                color: MfColors.dark.el,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withValues(alpha: .2)),
              ),
              clipBehavior: Clip.antiAlias,
              alignment: Alignment.center,
              child: CallVideo(
                renderer: call.local,
                show: call.cam && call.hasLocalVideo,
                mirror: true,
                fallback: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (!call.cam) ...[
                      MfIcon(Symbols.videocam_off, size: 20, color: soft),
                      const SizedBox(height: 4),
                    ],
                    Text(
                      call.cam ? 'You' : 'Camera off',
                      style: t.caption.copyWith(color: soft),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
    return Semantics(
      label: 'Video of ${client.name}',
      child: showRemote
          ? card
          : CustomPaint(
              foregroundPainter: DashedRRectPainter(
                color: Colors.white.withValues(alpha: .4),
                radius: 28,
              ),
              child: card,
            ),
    );
  }
}

class _CallButton extends StatelessWidget {
  const _CallButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.off = false,
    this.on = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  /// Muted / camera off: white fill so the state reads without colour.
  final bool off;

  /// Toggle currently active (sharing, panel shown).
  final bool on;

  @override
  Widget build(BuildContext context) {
    final filled = off || on;
    return Tooltip(
      message: label,
      child: MfPressable(
        onTap: onTap,
        semanticLabel: label,
        selected: on ? true : null,
        pressScale: .95,
        borderRadius: BorderRadius.circular(28),
        builder: (context, s, child) => AnimatedContainer(
          duration: MfMotion.micro,
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: filled
                ? Colors.white
                : Colors.white.withValues(alpha: s.hovered ? .22 : .14),
          ),
          alignment: Alignment.center,
          child: child,
        ),
        child: MfIcon(icon, color: filled ? MfColors.ink : Colors.white),
      ),
    );
  }
}

class _EndButton extends StatelessWidget {
  const _EndButton({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'End consultation',
      child: MfPressable(
        onTap: onTap,
        semanticLabel: 'End consultation',
        pressScale: .95,
        borderRadius: BorderRadius.circular(28),
        child: Container(
          width: 72,
          height: 56,
          decoration: BoxDecoration(
            color: MfColors.light.coral,
            borderRadius: BorderRadius.circular(28),
          ),
          alignment: Alignment.center,
          child: const MfIcon(Symbols.call_end, color: MfColors.ink),
        ),
      ),
    );
  }
}

// ── Ended ─────────────────────────────────────────────────────────────────

class _EndedCard extends StatelessWidget {
  const _EndedCard({
    required this.client,
    required this.duration,
    required this.onNote,
    required this.onBack,
  });

  final ProClient client;
  final String duration;
  final VoidCallback onNote;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: MfRise(
            child: MfCard(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: MfIconTile(Symbols.check_circle, tone: MfTone.ok),
                  ),
                  const SizedBox(height: 16),
                  Semantics(
                    header: true,
                    child: Text('Consultation ended', style: t.h3),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${client.name} · $duration',
                    style: t.bodySmall.copyWith(color: c.tx2),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Write the encounter note while it is fresh. Your notes pad goes into the Observation section of a new draft; nothing is signed until you sign it.',
                    style: t.bodySmall.copyWith(color: c.tx2),
                  ),
                  const SizedBox(height: 20),
                  MfButton(
                    label: 'Write encounter note',
                    icon: Symbols.edit_note,
                    expand: true,
                    onPressed: onNote,
                  ),
                  const SizedBox(height: 8),
                  MfButton.secondary(
                    label: 'Back to appointments',
                    expand: true,
                    onPressed: onBack,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Side panel ────────────────────────────────────────────────────────────

class _SidePanel extends ConsumerStatefulWidget {
  const _SidePanel({
    required this.client,
    required this.notes,
    required this.tab,
    required this.onTab,
    this.embedded = false,
  });

  final ProClient client;
  final TextEditingController notes;
  final int tab;
  final ValueChanged<int> onTab;

  /// Inside a sheet or modal: no own background or padding.
  final bool embedded;

  @override
  ConsumerState<_SidePanel> createState() => _SidePanelState();
}

class _SidePanelState extends ConsumerState<_SidePanel> {
  late int _tab = widget.tab;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: widget.embedded ? 0 : 20),
          child: MfUnderlineTabs(
            labels: const ['Client summary', 'Notes pad'],
            index: _tab,
            onChanged: (i) {
              setState(() => _tab = i);
              widget.onTab(i);
            },
          ),
        ),
        Expanded(
          child: AnimatedSwitcher(
            duration: context.motion(MfMotion.component),
            child: _tab == 0
                ? _Summary(
                    key: const ValueKey('summary'),
                    client: widget.client,
                    embedded: widget.embedded,
                  )
                : _NotesPad(
                    key: const ValueKey('notes'),
                    controller: widget.notes,
                    embedded: widget.embedded,
                  ),
          ),
        ),
      ],
    );
    if (widget.embedded) return body;
    return Container(
      decoration: BoxDecoration(
        color: c.sf,
        border: Border(left: BorderSide(color: c.bd)),
      ),
      padding: const EdgeInsets.only(top: 12),
      child: body,
    );
  }
}

class _Summary extends ConsumerWidget {
  const _Summary({super.key, required this.client, required this.embedded});
  final ProClient client;
  final bool embedded;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final results = ref.watch(clientScreeningProvider(client.id));
    final plan = ref.watch(carePlansProvider)[client.id];
    final review = ref.watch(aiSummaryReviewProvider)[client.id];
    final showAi =
        client.consent.shares(ShareScope.aiSummary) &&
        client.aiSummary != null &&
        review != AiSummaryState.hidden;
    final open = plan?.tasks.where((x) => !x.done).toList() ?? const [];

    Widget label(String s) => Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Semantics(
        header: true,
        child: Text(s.toUpperCase(), style: t.eyebrow.copyWith(color: c.tx2)),
      ),
    );

    return ListView(
      padding: EdgeInsets.fromLTRB(
        embedded ? 0 : 20,
        16,
        embedded ? 0 : 20,
        24,
      ),
      children: [
        ClientCell(
          client: client,
          size: 40,
          sub: '${client.ageLine}${client.languages.join(', ')}',
        ),
        const SizedBox(height: 16),
        label('Sharing'),
        Align(
          alignment: Alignment.centerLeft,
          child: ConsentBadge(client.consent, long: true),
        ),
        const SizedBox(height: 4),
        Text(
          consentDetail(client.consent),
          style: t.caption.copyWith(color: c.tx2),
        ),
        const SizedBox(height: 20),
        label('Reason for booking'),
        const Align(
          alignment: Alignment.centerLeft,
          child: SourceBadge(DataSource.userReported),
        ),
        const SizedBox(height: 6),
        Text('“${client.reason}”', style: t.bodySmall),
        const SizedBox(height: 20),
        label('Latest shared result'),
        if (!client.consent.shares(ShareScope.screening))
          NotSharedState(client: client, what: 'Screening results')
        else if (results.isEmpty)
          Text(
            'No results shared yet.',
            style: t.bodySmall.copyWith(color: c.tx2),
          )
        else ...[
          Row(
            children: [
              Expanded(
                child: Text(
                  '${results.first.instrument} · ${ProFormat.short(results.first.date)}',
                  style: t.bodySmall.w6,
                ),
              ),
              RangeBadge(results.first.range),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              MfIcon(results.first.changeIcon, size: 16, color: c.tx2),
              const SizedBox(width: 4),
              Text(
                results.first.changeText,
                style: t.caption.copyWith(color: c.tx2),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const NotADiagnosisNote(),
        ],
        if (showAi) ...[
          const SizedBox(height: 20),
          AiCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MfBadge(
                  review == AiSummaryState.reviewed
                      ? 'AI summary · reviewed'
                      : 'AI summary · not reviewed',
                  tone: MfTone.cyan,
                  icon: Symbols.auto_awesome,
                ),
                const SizedBox(height: 8),
                Text(client.aiSummary!, style: t.bodySmall),
                const SizedBox(height: 8),
                Text(
                  'A reading aid written by AI from user-reported data. Not a clinical finding.',
                  style: t.caption.copyWith(color: c.tx2),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 20),
        label('Open care plan tasks'),
        if (plan == null)
          Text('No care plan yet.', style: t.bodySmall.copyWith(color: c.tx2))
        else if (open.isEmpty)
          Text('All tasks done.', style: t.bodySmall.copyWith(color: c.tx2))
        else
          for (var i = 0; i < open.length; i++)
            ProListLine(
              first: i == 0,
              minHeight: 44,
              child: Row(
                children: [
                  const MfCheckbox(value: false),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(open[i].title, style: t.bodySmall.w5),
                        Text(
                          '${open[i].owner.label} · ${open[i].due}',
                          style: t.caption.copyWith(color: c.tx2),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
      ],
    );
  }
}

class _NotesPad extends StatelessWidget {
  const _NotesPad({
    super.key,
    required this.controller,
    required this.embedded,
  });
  final TextEditingController controller;
  final bool embedded;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return ListView(
      padding: EdgeInsets.fromLTRB(
        embedded ? 0 : 20,
        16,
        embedded ? 0 : 20,
        24,
      ),
      children: [
        const Align(
          alignment: Alignment.centerLeft,
          child: SourceBadge(DataSource.clinicianObservation),
        ),
        const SizedBox(height: 12),
        MfTextField(
          label: 'Clinician observation',
          hint: 'Affect, engagement, what stood out',
          controller: controller,
          maxLines: 12,
          minLines: 8,
          keyboardType: TextInputType.multiline,
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            MfIcon(Symbols.cloud_done, size: 16, color: c.tx2),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                'Saved to draft encounter note. Only you can see it.',
                style: context.type.caption.copyWith(color: c.tx2),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
