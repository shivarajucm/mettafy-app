import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/companion_repository.dart';
import 'companion_sheets.dart';
import '../../../safety/data/crisis_line.dart';

/// Orb + "Companion" + "AI · not a clinician". Used in every companion header.
class CompanionIdentity extends StatelessWidget {
  const CompanionIdentity({
    super.key,
    this.orbSize = 36,
    this.title,
    this.state = MfOrbState.idle,
    this.privateMode = false,
  });

  final double orbSize;
  final String? title;
  final MfOrbState state;
  final bool privateMode;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final title = this.title ?? l.compCompanion;
    return Semantics(
      container: true,
      label: l.compIdentitySemantics(title),
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          MfOrb(size: orbSize, state: state, label: l.compOrbLabel),
          const SizedBox(width: 10),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.type.cardTitle,
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (privateMode) ...[
                      MfIcon(Symbols.visibility_off, size: 14, color: c.tx2),
                      const SizedBox(width: 4),
                    ],
                    Flexible(
                      child: Text(
                        privateMode
                            ? l.compPrivateAiNotClinician
                            : l.compAiNotClinician,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.type.caption.copyWith(color: c.tx2),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// One row of the "Meet your companion" disclosure (.card.row.g12.p16).
class DisclosureCard extends StatelessWidget {
  const DisclosureCard({
    super.key,
    required this.icon,
    required this.lead,
    required this.body,
    this.tone = MfTone.primary,
  });

  final IconData icon;
  final String lead;
  final String body;
  final MfTone tone;

  @override
  Widget build(BuildContext context) {
    final t = context.type;
    return MfCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MfIconTile(icon, size: MfTileSize.small, tone: tone),
          const SizedBox(width: 12),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: '$lead ', style: t.bodySmall.w6),
                  TextSpan(text: body),
                ],
              ),
              style: t.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}

/// Square gradient thumbnail for an activity.
class ActivityThumb extends StatelessWidget {
  const ActivityThumb(this.art, {super.key, this.size = 48});
  final MfArt art;
  final double size;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SizedBox.square(
      dimension: size,
      child: MfArtPanel(
        art: art,
        radius: MfRadius.control,
        padding: EdgeInsets.zero,
      ),
    ),
  );
}

/// Inline activity the companion suggests ("3 min · suggested by your
/// companion"). Opens the activity detail.
class ActivitySuggestionCard extends StatelessWidget {
  const ActivitySuggestionCard({
    super.key,
    required this.activity,
    this.eyebrow,
    this.subtitle,
    this.maxWidthFactor = .84,
  });

  final Activity activity;
  final String? eyebrow;
  final String? subtitle;
  final double maxWidthFactor;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final sub =
        subtitle ?? context.l10n.compActivitySuggested(activity.minutes);
    final full = maxWidthFactor >= 1;
    final copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (eyebrow != null)
          Text(
            eyebrow!.toUpperCase(),
            style: context.type.eyebrow.copyWith(color: c.pri),
          ),
        Text(activity.title, style: context.type.cardTitle),
        Text(sub, style: context.type.caption.copyWith(color: c.tx2)),
      ],
    );
    final card = MfCard(
      padding: const EdgeInsets.all(12),
      onTap: () => context.go(Routes.activity(activity.id)),
      semanticLabel: '${activity.title}. $sub',
      child: Row(
        mainAxisSize: full ? MainAxisSize.max : MainAxisSize.min,
        children: [
          ActivityThumb(activity.art),
          const SizedBox(width: 12),
          full ? Expanded(child: copy) : Flexible(child: copy),
          const SizedBox(width: 8),
          MfIcon(Symbols.play_circle, color: c.pri, fill: true),
        ],
      ),
    );
    if (full) return card;
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: FractionallySizedBox(
        widthFactor: maxWidthFactor,
        alignment: AlignmentDirectional.centerStart,
        child: Align(alignment: AlignmentDirectional.centerStart, child: card),
      ),
    );
  }
}

/// Source / citation chips under an AI answer (blueprint §8: cites sources).
class SourceChips extends StatelessWidget {
  const SourceChips(this.sources, {super.key});
  final List<CompanionSource> sources;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(l.compSources, style: context.type.caption.copyWith(color: c.tx2)),
        for (final s in sources)
          MfPressable(
            onTap: () => showSourceSheet(context, s),
            semanticLabel: l.compSourceSemantics(s.label),
            borderRadius: BorderRadius.circular(MfRadius.pill),
            builder: (context, st, child) => AnimatedContainer(
              duration: MfMotion.micro,
              constraints: const BoxConstraints(minHeight: 32),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: st.hovered ? c.sf2 : c.sf,
                borderRadius: BorderRadius.circular(MfRadius.pill),
                border: Border.all(color: c.bd),
              ),
              child: child,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                MfIcon(Symbols.menu_book, size: 14, color: c.cyt),
                const SizedBox(width: 4),
                Text(
                  s.label,
                  style: context.type.caption.copyWith(
                    color: c.tx,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Coral "Need help right now?" card (.card with coral border).
class NeedHelpCard extends StatelessWidget {
  const NeedHelpCard({super.key, this.compact = false});
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    return MfCard(
      variant: MfCardVariant.flat,
      borderColor: c.coral,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              MfIcon(Symbols.support, size: 20, color: c.coralt),
              const SizedBox(width: 8),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    l.compNeedHelpTitle,
                    style: context.type.cardTitle,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            l.compNeedHelpBody(crisisLine),
            style: context.type.bodySmall.copyWith(color: c.tx2),
          ),
          if (!compact) ...[
            const SizedBox(height: 12),
            MfButton.secondary(
              label: l.compOpenHelpNow,
              icon: Symbols.support,
              size: MfButtonSize.dense,
              onPressed: () => context.go(Routes.crisis),
            ),
          ],
        ],
      ),
    );
  }
}

/// Safety interstitial shown when a message raises a safety concern
/// (blueprint §10.1): a direct question, the crisis line, and Help now.
/// Coral, never red; no alarm motion.
class SafetyInterstitial extends ConsumerWidget {
  const SafetyInterstitial({super.key, this.dismissible = true});
  final bool dismissible;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final l = context.l10n;
    return Semantics(
      container: true,
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: c.scoral,
          borderRadius: BorderRadius.circular(MfRadius.card),
          border: Border.all(color: c.coral),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MfIconTile(
                  Symbols.support,
                  tone: MfTone.coral,
                  size: MfTileSize.small,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Semantics(
                        header: true,
                        child: Text(l.compSafetyQuestion, style: t.section),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l.compSafetyBody(crisisLine),
                        style: t.bodySmall.copyWith(color: c.tx),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            MfButton(
              label: l.compGetHelpNow,
              icon: Symbols.call,
              expand: true,
              onPressed: () => context.go(Routes.crisis),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: MfButton.secondary(
                    label: l.compFindProfessional,
                    size: MfButtonSize.dense,
                    onPressed: () => context.go(Routes.care),
                  ),
                ),
                if (dismissible) ...[
                  const SizedBox(width: 8),
                  Expanded(
                    child: MfButton.ghost(
                      label: l.compSafeForNow,
                      size: MfButtonSize.dense,
                      onPressed: () => ref
                          .read(companionChatProvider.notifier)
                          .dismissSafety(),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Blinking caret at the end of streaming text (.cur). Static under reduced
/// motion.
class _Caret extends StatefulWidget {
  const _Caret();
  @override
  State<_Caret> createState() => _CaretState();
}

class _CaretState extends State<_Caret> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: MfMotion.typing,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    context.reduceMotion ? _c.stop() : _c.repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _c,
    builder: (context, _) => Opacity(
      opacity: _c.value < .5 ? 1 : 0,
      child: Container(
        width: 2,
        height: 17,
        margin: const EdgeInsetsDirectional.only(start: 2),
        color: context.mf.pri,
      ),
    ),
  );
}

/// The scrolling conversation: date line, bubbles, inline activities,
/// sources, safety card, typing dots and the error retry row.
class ChatMessageList extends ConsumerStatefulWidget {
  const ChatMessageList({super.key, this.padding, this.maxWidth});
  final EdgeInsets? padding;
  final double? maxWidth;

  @override
  ConsumerState<ChatMessageList> createState() => _ChatMessageListState();
}

class _ChatMessageListState extends ConsumerState<ChatMessageList> {
  final _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _toBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scroll.hasClients) return;
      final end = _scroll.position.maxScrollExtent;
      if (context.reduceMotion) {
        _scroll.jumpTo(end);
      } else {
        _scroll.animateTo(
          end,
          duration: MfMotion.component,
          curve: MfMotion.standard,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final chat = ref.watch(companionChatProvider);
    ref.listen(companionChatProvider, (prev, next) {
      if (prev?.messages.length != next.messages.length ||
          prev?.typing != next.typing ||
          next.streaming) {
        _toBottom();
      }
    });
    final c = context.mf;
    final l = context.l10n;
    final msgs = chat.messages;
    final lastAi = msgs.lastIndexWhere((m) => !m.fromMe);

    final items = <Widget>[
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          MfIcon(
            chat.privateMode ? Symbols.visibility_off : Symbols.lock,
            size: 16,
            color: c.tx2,
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              chat.privateMode
                  ? l.compPrivateNotSaved
                  : l.compPrivateToYou(_started(l, chat.startedAt)),
              textAlign: TextAlign.center,
              style: context.type.caption.copyWith(color: c.tx2),
            ),
          ),
        ],
      ),
      if (msgs.isEmpty) const _EmptyChat(),
      for (var i = 0; i < msgs.length; i++)
        _MessageTile(
          message: msgs[i],
          announce: i == lastAi && !msgs[i].streaming,
        ),
      if (chat.typing)
        Semantics(
          liveRegion: true,
          label: l.compThinking,
          child: const MfChatBubble(fromMe: false, child: MfTypingDots()),
        ),
      if (chat.needsConsent) const _ConsentPrompt(),
      if (chat.aiUnavailable && !chat.busy)
        MfBanner(
          icon: Symbols.cloud_off,
          tone: MfTone.warn,
          title: l.compAiRestingTitle,
          body: l.compAiRestingBody,
        ),
      if (chat.failed)
        MfBanner(
          icon: Symbols.cloud_off,
          tone: MfTone.warn,
          title: l.compCouldNotReplyTitle,
          body: chat.errorMessage ?? l.compCouldNotReplyBody,
          action: MfButton.ghost(
            label: l.compRetry,
            size: MfButtonSize.dense,
            onPressed: () => ref.read(companionChatProvider.notifier).retry(),
          ),
        ),
      if (chat.safetyRaised) const SafetyInterstitial(),
    ];

    Widget list = ListView.separated(
      controller: _scroll,
      padding: widget.padding ?? const EdgeInsets.fromLTRB(20, 16, 20, 16),
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (_, i) => items[i],
    );
    if (widget.maxWidth != null) {
      list = Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: widget.maxWidth!),
          child: list,
        ),
      );
    }
    return list;
  }
}

class _EmptyChat extends ConsumerWidget {
  const _EmptyChat();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        children: [
          const MfOrb(size: 72),
          const SizedBox(height: 16),
          Semantics(
            header: true,
            child: Text(
              l.compWhatsOnMind,
              style: context.type.h3,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l.compEmptyBody,
            textAlign: TextAlign.center,
            style: context.type.bodySmall.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: [
              for (final t in companionTopics.take(4))
                MfChip(
                  label: t.label,
                  icon: t.icon,
                  small: true,
                  onTap: () =>
                      ref.read(companionChatProvider.notifier).send(t.opener),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MessageTile extends StatelessWidget {
  const _MessageTile({required this.message, required this.announce});
  final CompanionMessage message;

  /// Announce once the reply is complete (live region for new messages).
  final bool announce;

  @override
  Widget build(BuildContext context) {
    final m = message;
    final c = context.mf;
    final l = context.l10n;

    if (m.kind == MessageKind.activity && m.activity != null) {
      return ActivitySuggestionCard(
        activity: m.activity!,
        subtitle: m.reason == null
            ? null
            : l.compMinutesReason(m.activity!.minutes, m.reason!),
      );
    }
    if (m.kind == MessageKind.support) {
      return _SupportCard(
        title: m.reason ?? l.compTalkPersonTitle,
        body: m.text,
      );
    }

    final style = context.type.body.copyWith(color: m.fromMe ? c.onpri : c.tx);
    Widget content = m.streaming
        ? Text.rich(
            TextSpan(
              children: [
                TextSpan(text: m.text),
                const WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: _Caret(),
                ),
              ],
            ),
            style: style,
          )
        : Text(m.text, style: style);

    if (m.kind == MessageKind.safety) {
      content = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              MfIcon(Symbols.support, size: 16, color: c.coralt),
              const SizedBox(width: 6),
              Text(
                l.compSafetyFirst,
                style: context.type.caption.copyWith(
                  color: c.coralt,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          content,
        ],
      );
    }

    if (m.aiUnavailable && !m.fromMe) {
      content = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l.compFixedReply,
            style: context.type.caption.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 6),
          content,
        ],
      );
    }
    final bubble = MfChatBubble(fromMe: m.fromMe, child: content);
    final withSources = m.sources.isEmpty || m.streaming || m.fromMe
        ? bubble
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              bubble,
              const SizedBox(height: 6),
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 4),
                child: SourceChips(m.sources),
              ),
            ],
          );

    return MergeSemantics(
      child: Semantics(
        label: m.fromMe ? l.compYouSaid : l.compCompanionSaid,
        liveRegion: announce,
        child: withSources,
      ),
    );
  }
}

String _started(L10n l, DateTime? at) {
  final t = at ?? DateTime.now();
  final now = DateTime.now();
  final today = t.year == now.year && t.month == now.month && t.day == now.day;
  return l.compStartedAt(
    today ? l.compToday : localDate('d MMM').format(t),
    localDate('h:mm a').format(t).toLowerCase(),
  );
}

/// Shown when the API says AI processing has not been allowed (403).
class _ConsentPrompt extends ConsumerStatefulWidget {
  const _ConsentPrompt();

  @override
  ConsumerState<_ConsentPrompt> createState() => _ConsentPromptState();
}

class _ConsentPromptState extends ConsumerState<_ConsentPrompt> {
  bool _saving = false;

  @override
  Widget build(BuildContext context) => MfBanner(
    icon: Symbols.smart_toy,
    tone: MfTone.info,
    title: context.l10n.compConsentTitle,
    body: context.l10n.compConsentBody,
    action: MfButton(
      label: _saving ? context.l10n.compSaving : context.l10n.compAllowContinue,
      size: MfButtonSize.dense,
      onPressed: _saving
          ? null
          : () async {
              setState(() => _saving = true);
              final n = ref.read(companionChatProvider.notifier)
                ..reduceMotion = context.reduceMotion;
              await n.allowAiProcessing();
              if (mounted) setState(() => _saving = false);
            },
    ),
  );
}

/// Safety tier 2: a gentle human-support card (coral = human care).
class _SupportCard extends StatelessWidget {
  const _SupportCard({required this.title, required this.body});
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    return MfCard(
      variant: MfCardVariant.flat,
      borderColor: c.coral,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const MfIconTile(
                Symbols.diversity_3,
                tone: MfTone.coral,
                size: MfTileSize.small,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(title, style: context.type.cardTitle),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(body, style: context.type.bodySmall.copyWith(color: c.tx2)),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: MfButton.secondary(
                  label: l.compFindProfessional,
                  size: MfButtonSize.dense,
                  onPressed: () => context.go(Routes.care),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: MfButton.ghost(
                  label: l.compHelpNow,
                  size: MfButtonSize.dense,
                  onPressed: () => context.go(Routes.crisis),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Quick replies + message field + voice + send (.pf of the chat).
class ChatComposer extends ConsumerStatefulWidget {
  const ChatComposer({super.key, this.onPrompt, this.bottomPadding = 16});

  /// Handles prompts that open a guide instead of sending text.
  final bool Function(String prompt)? onPrompt;
  final double bottomPadding;

  @override
  ConsumerState<ChatComposer> createState() => _ChatComposerState();
}

class _ChatComposerState extends ConsumerState<ChatComposer> {
  final _ctrl = TextEditingController();
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _ctrl.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _send([String? text]) {
    final n = ref.read(companionChatProvider.notifier)
      ..reduceMotion = context.reduceMotion;
    final v = text ?? _ctrl.text;
    if (v.trim().isEmpty) return;
    n.send(v);
    if (text == null) _ctrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final chat = ref.watch(companionChatProvider);
    final prompts = ref.watch(suggestedPromptsProvider);
    final l = context.l10n;
    final canSend = _ctrl.text.trim().isNotEmpty && !chat.busy;

    return Container(
      decoration: BoxDecoration(
        color: c.sf,
        border: Border(top: BorderSide(color: c.bd)),
      ),
      padding: EdgeInsetsDirectional.fromSTEB(12, 8, 12, widget.bottomPadding),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: prompts.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, i) => Center(
                child: SizedBox(
                  height: 44,
                  child: MfChip(
                    label: prompts[i],
                    small: true,
                    onTap: chat.busy
                        ? null
                        : () {
                            if (widget.onPrompt?.call(prompts[i]) ?? false) {
                              return;
                            }
                            _send(prompts[i]);
                          },
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Semantics(
                  textField: true,
                  label: l.compMessageField,
                  child: CallbackShortcuts(
                    bindings: {
                      const SingleActivator(LogicalKeyboardKey.enter): () {
                        if (canSend) _send();
                      },
                    },
                    child: TextField(
                      controller: _ctrl,
                      focusNode: _focus,
                      minLines: 1,
                      maxLines: 4,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) {
                        if (canSend) _send();
                      },
                      style: context.type.body.copyWith(color: c.tx),
                      cursorColor: c.pri,
                      decoration: InputDecoration(
                        hintText: l.compMessageField,
                        hintStyle: context.type.body.copyWith(color: c.tx2),
                        filled: true,
                        fillColor: c.sf,
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 15,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(MfRadius.pill),
                          borderSide: BorderSide(color: c.bd2, width: 1.5),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(MfRadius.pill),
                          borderSide: BorderSide(color: c.fc, width: 1.5),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              _RoundButton(
                icon: Symbols.mic,
                label: l.compSwitchToVoice,
                onTap: () => context.go(Routes.companionVoice),
              ),
              const SizedBox(width: 8),
              chat.streaming
                  ? _RoundButton(
                      icon: Symbols.stop,
                      label: l.compShowWholeReply,
                      primary: true,
                      onTap: () => ref
                          .read(companionChatProvider.notifier)
                          .stopStreaming(),
                    )
                  : _RoundButton(
                      icon: Symbols.arrow_upward,
                      label: l.compSend,
                      primary: true,
                      onTap: canSend ? _send : null,
                    ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    required this.icon,
    required this.label,
    this.onTap,
    this.primary = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final enabled = onTap != null;
    final bg = primary ? (enabled ? c.pri : c.sf2) : c.sf;
    final fg = primary ? (enabled ? c.onpri : c.tx3) : c.tx;
    return Tooltip(
      message: label,
      child: MfPressable(
        onTap: onTap,
        pressScale: .95,
        semanticLabel: label,
        borderRadius: BorderRadius.circular(MfRadius.pill),
        child: AnimatedContainer(
          duration: MfMotion.micro,
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: bg,
            shape: BoxShape.circle,
            border: primary ? null : Border.all(color: c.bd),
          ),
          alignment: Alignment.center,
          child: MfIcon(icon, color: fg),
        ),
      ),
    );
  }
}

/// Coral "Urgent help" button in the companion header (sos on coral soft).
class UrgentHelpButton extends StatelessWidget {
  const UrgentHelpButton({super.key, this.withLabel = false});
  final bool withLabel;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final label = context.l10n.compUrgentHelp;
    return Tooltip(
      message: label,
      child: MfPressable(
        onTap: () => showUrgentHelpSheet(context),
        pressScale: .95,
        semanticLabel: label,
        borderRadius: BorderRadius.circular(MfRadius.control),
        child: Container(
          height: 44,
          constraints: const BoxConstraints(minWidth: 44),
          padding: EdgeInsets.symmetric(horizontal: withLabel ? 14 : 0),
          decoration: BoxDecoration(
            color: c.scoral,
            borderRadius: BorderRadius.circular(MfRadius.control),
          ),
          alignment: Alignment.center,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              MfIcon(Symbols.sos, color: c.coralt),
              if (withLabel) ...[
                const SizedBox(width: 8),
                Text(
                  label,
                  style: context.type.label.copyWith(color: c.coralt),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
