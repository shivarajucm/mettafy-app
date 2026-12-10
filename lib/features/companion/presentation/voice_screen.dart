import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../app/router/routes.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/i18n/i18n.dart';
import '../../../core/responsive/breakpoints.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/companion_repository.dart';
import '../../safety/data/crisis_line.dart';
import '../data/voice_repository.dart';
import 'shared/voice_widgets.dart';
import '../../../core/flags/build_flags.dart';

/// Route `/companion/voice` · MOB / Voice / Idle, Listening, Processing,
/// Speaking, Muted, Error, Disconnected. Immersive on every size; desktop
/// adds a live transcript beside the orb.
class VoiceScreen extends ConsumerWidget {
  const VoiceScreen({super.key});

  void _toChat(BuildContext context, WidgetRef ref) {
    ref.read(voiceProvider.notifier).end();
    ref.read(companionViewProvider.notifier).go(CompanionView.chat);
    context.go(Routes.companion);
  }

  void _end(BuildContext context, WidgetRef ref) {
    ref.read(voiceProvider.notifier).end();
    ref.read(companionViewProvider.notifier).go(CompanionView.summary);
    context.go(Routes.companion);
  }

  Future<void> _preview(BuildContext context, WidgetRef ref) {
    final current = ref.read(voiceProvider).mode;
    return showMfSheet<void>(
      context,
      title: context.l10n.compVoicePreviewTitle,
      scrollable: true,
      builder: (ctx) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final m in VoiceMode.values) ...[
            MfOption(
              label: m.label,
              description: m.title,
              selected: m == current,
              mark: MfOptionMark.radio,
              onTap: () {
                ref.read(voiceProvider.notifier).preview(m);
                Navigator.pop(ctx);
              },
            ),
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(voiceProvider);
    final n = ref.read(voiceProvider.notifier);
    final mode = s.mode;
    final t = context.type;
    final wide = context.isWide;
    final desktop = context.isDesktop;
    final l = context.l10n;

    final header = Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      child: Row(
        children: [
          MfIconButton(
            icon: Symbols.expand_more,
            label: l.compMinimiseVoice,
            variant: MfIconButtonVariant.glass,
            onPressed: () => _toChat(context, ref),
          ),
          Expanded(
            child: GestureDetector(
              onLongPress: designPreviews ? () => _preview(context, ref) : null,
              child: Semantics(
                header: true,
                label: l.compVoiceSemantics,
                excludeSemantics: true,
                child: Column(
                  children: [
                    Text(
                      l.compVoice,
                      style: t.cardTitle.copyWith(color: Colors.white),
                    ),
                    Text(l.compAiNotClinician, style: immSecondary(t.caption)),
                  ],
                ),
              ),
            ),
          ),
          if (wide && designPreviews) ...[
            MfIconButton(
              icon: Symbols.tune,
              label: l.compPreviewVoiceModes,
              variant: MfIconButtonVariant.glass,
              onPressed: () => _preview(context, ref),
            ),
            const SizedBox(width: 8),
          ],
          MfIconButton(
            icon: Symbols.closed_caption,
            label: s.captions ? l.compCaptionsOn : l.compCaptionsOff,
            fill: s.captions,
            variant: MfIconButtonVariant.glass,
            onPressed: n.toggleCaptions,
          ),
        ],
      ),
    );

    // Live caption while listening / speaking, otherwise the mode's line.
    final live =
        s.live.isNotEmpty &&
        (mode == VoiceMode.listening || mode == VoiceMode.speaking);
    final captionText = live
        ? (mode == VoiceMode.listening
              ? l.compQuoteLive(s.live)
              : l.compQuote(s.live))
        : (s.notice ?? mode.caption);
    final showCaption =
        s.captions ||
        !(mode == VoiceMode.listening || mode == VoiceMode.speaking);

    final stage = LayoutBuilder(
      builder: (context, box) {
        final orb = math.min(196.0, box.maxHeight * .32).clamp(96.0, 196.0);
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: box.maxHeight),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                MfOrb(size: orb, state: mode.orb, label: mode.title),
                SizedBox(height: orb * .2 + 8),
                Semantics(
                  liveRegion: true,
                  container: true,
                  child: Column(
                    children: [
                      Semantics(
                        header: true,
                        child: AnimatedSwitcher(
                          duration: context.motion(MfMotion.component),
                          child: Text(
                            mode.title,
                            key: ValueKey(mode),
                            textAlign: TextAlign.center,
                            style: t.h2.copyWith(color: Colors.white),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 300),
                        child: AnimatedOpacity(
                          opacity: showCaption ? 1 : 0,
                          duration: context.motion(MfMotion.component),
                          child: Text(
                            captionText,
                            textAlign: TextAlign.center,
                            style: immSecondary(t.body),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                MfWaveform(bars: 13, color: Colors.white, idle: !mode.wave),
              ],
            ),
          ),
        );
      },
    );

    final controls = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (s.safety) ...[
          MfButton(
            label: l.compVoiceGetHelp(crisisLine),
            icon: Symbols.call,
            variant: MfButtonVariant.onImage,
            expand: true,
            onPressed: () => context.go(Routes.crisis),
          ),
          const SizedBox(height: 16),
        ],
        const _TypedTurn(),
        const SizedBox(height: 20),
        if (mode.retry != null) ...[
          Row(
            children: [
              Expanded(
                child: MfButton(
                  label: mode.retry!,
                  variant: MfButtonVariant.onImage,
                  onPressed: n.primary,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: MfButton(
                  label: l.compVoiceTypeInstead,
                  variant: MfButtonVariant.glass,
                  onPressed: () => _toChat(context, ref),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
        ],
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MfRoundControl(
              icon: Symbols.keyboard,
              label: l.compVoiceTypeInstead,
              onTap: () => _toChat(context, ref),
            ),
            const SizedBox(width: 24),
            MfRoundControl(
              icon: mode.mic,
              label: mode.micLabel,
              kind: MfRoundControlKind.primary,
              onTap: n.primary,
            ),
            const SizedBox(width: 24),
            MfRoundControl(
              icon: Symbols.call_end,
              label: l.compEndVoice,
              kind: MfRoundControlKind.end,
              onTap: () => _end(context, ref),
            ),
          ],
        ),
      ],
    );

    final main = Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, wide ? 32 : 44),
      child: Column(
        children: [
          Expanded(child: stage),
          controls,
        ],
      ),
    );

    return MfNightGround(
      child: SafeArea(
        child: Column(
          children: [
            header,
            Expanded(
              child: desktop && s.captions
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 560),
                              child: main,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: MfBreakpoints.rightPanelMax,
                          child: _Transcript(state: s),
                        ),
                      ],
                    )
                  : Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 560),
                        child: main,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Desktop transcript of the voice conversation (captions on).
class _Transcript extends StatelessWidget {
  const _Transcript({required this.state});
  final VoiceState state;

  @override
  Widget build(BuildContext context) {
    final t = context.type;
    final l = context.l10n;
    return Container(
      margin: const EdgeInsetsDirectional.fromSTEB(0, 8, 24, 32),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .06),
        borderRadius: BorderRadius.circular(MfRadius.card),
        border: Border.all(color: Colors.white.withValues(alpha: .12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(
              l.compTranscript,
              style: t.section.copyWith(color: Colors.white),
            ),
          ),
          const SizedBox(height: 4),
          Text(l.compTranscriptNote, style: immSecondary(t.caption)),
          const SizedBox(height: 16),
          Expanded(
            child: ListView(
              reverse: true,
              children: [
                for (final line in state.transcript.reversed)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          line.fromMe ? l.compYou : l.compCompanion,
                          style: immSecondary(t.caption).w6,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          line.text,
                          style: t.bodySmall.copyWith(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// "Type what you'd say": the voice fallback while no speech engine runs.
/// Each line goes to the companion as a voice transcript turn.
class _TypedTurn extends ConsumerStatefulWidget {
  const _TypedTurn();

  @override
  ConsumerState<_TypedTurn> createState() => _TypedTurnState();
}

class _TypedTurnState extends ConsumerState<_TypedTurn> {
  final _ctrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _ctrl.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _send() {
    final text = _ctrl.text.trim();
    if (text.isEmpty) return;
    (ref.read(
      voiceProvider.notifier,
    )..reduceMotion = context.reduceMotion).sendTyped(text);
    _ctrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.type;
    final busy = ref.watch(
      voiceProvider.select((s) => s.mode == VoiceMode.processing),
    );
    final canSend = _ctrl.text.trim().isNotEmpty && !busy;
    final l = context.l10n;
    return Row(
      children: [
        Expanded(
          child: Semantics(
            textField: true,
            label: l.compTypeWhatYouWouldSay,
            child: TextField(
              controller: _ctrl,
              minLines: 1,
              maxLines: 3,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) {
                if (canSend) _send();
              },
              style: t.body.copyWith(color: Colors.white),
              cursorColor: Colors.white,
              decoration: InputDecoration(
                hintText: l.compTypeWhatYouWouldSay,
                hintStyle: immSecondary(t.body),
                filled: true,
                fillColor: Colors.white.withValues(alpha: .1),
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 14,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(MfRadius.pill),
                  borderSide: BorderSide(
                    color: Colors.white.withValues(alpha: .25),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(MfRadius.pill),
                  borderSide: const BorderSide(color: Colors.white),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        MfIconButton(
          icon: Symbols.arrow_upward,
          label: l.compSend,
          variant: MfIconButtonVariant.glass,
          onPressed: canSend ? _send : null,
        ),
      ],
    );
  }
}
