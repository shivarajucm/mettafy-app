import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../core/api/api_client.dart';
import '../../../core/i18n/i18n.dart';
import '../../../shared/models/models.dart';
import '../../wellness/data/wellness_catalog.dart'
    show wellnessCatalogAsyncProvider;
import 'companion_api.dart';

// ── Models ──────────────────────────────────────────────────────────────────

/// A self-help note the companion's answer drew on (blueprint §8.3).
class CompanionSource {
  const CompanionSource({
    required this.label,
    required this.publisher,
    required this.detail,
    String? reviewed,
  }) : _reviewed = reviewed;

  factory CompanionSource.fromJson(Map<String, dynamic> j) => CompanionSource(
    label: j['title'] as String? ?? l10n.compSourceFallback,
    publisher: j['source'] as String? ?? '',
    detail: j['detail'] as String? ?? '',
  );

  final String label;
  final String publisher;
  final String detail;
  final String? _reviewed;
  String get reviewed => _reviewed ?? l10n.compSourceReviewed;
}

/// Finds the practice the API suggests (by its slug) in the catalogue.
typedef ActivityLookup = Activity? Function(String? slug);

/// A lookup over [catalogue]. A slug not in it resolves to null, and then
/// no suggestion card is shown.
ActivityLookup activityLookupIn(List<Activity> catalogue) {
  final bySlug = {for (final a in catalogue) a.id: a};
  return (slug) => slug == null ? null : bySlug[slug];
}

/// A lookup over the published catalogue (`GET /wellness/activities`).
/// When the catalogue cannot be had, suggestions are left out rather than
/// shown with made-up details.
Future<ActivityLookup> _activityLookup(Ref ref) async {
  try {
    final all = await ref
        .read(wellnessCatalogAsyncProvider.future)
        .timeout(const Duration(seconds: 5));
    return activityLookupIn(all);
  } catch (_) {
    return activityLookupIn(const []);
  }
}

enum MessageKind {
  /// Plain text bubble.
  text,

  /// The companion suggests an activity, shown inline as a card.
  activity,

  /// Deterministic safety response: direct support, crisis line, help-now.
  safety,

  /// A gentle "would talking to a person help?" card (safety tier 2).
  support,
}

class CompanionMessage {
  const CompanionMessage({
    required this.id,
    required this.fromMe,
    required this.text,
    this.kind = MessageKind.text,
    this.activity,
    this.reason,
    this.sources = const [],
    this.streaming = false,
    this.aiUnavailable = false,
  });

  final String id;
  final bool fromMe;
  final String text;
  final MessageKind kind;
  final Activity? activity;

  /// Why an activity was suggested ("Suggested because you mentioned sleep").
  final String? reason;
  final List<CompanionSource> sources;

  /// True while words are still being revealed.
  final bool streaming;

  /// The fixed fallback reply (the AI was unavailable).
  final bool aiUnavailable;

  CompanionMessage copyWith({String? text, bool? streaming}) =>
      CompanionMessage(
        id: id,
        fromMe: fromMe,
        text: text ?? this.text,
        kind: kind,
        activity: activity,
        reason: reason,
        sources: sources,
        streaming: streaming ?? this.streaming,
        aiUnavailable: aiUnavailable,
      );
}

/// A crisis line from the API (`CRISIS_RESOURCES`).
class CrisisLine {
  const CrisisLine(this.name, this.number, this.detail);
  factory CrisisLine.fromJson(Map<String, dynamic> j) => CrisisLine(
    j['name'] as String? ?? '',
    j['number'] as String? ?? '',
    j['detail'] as String? ?? '',
  );
  final String name;
  final String number;
  final String detail;
}

/// One reply from `POST /companion/conversations/{id}/messages`.
class CompanionTurn {
  const CompanionTurn({
    required this.reply,
    this.sources = const [],
    this.activity,
    this.reason,
    this.safetyTier = 0,
    this.resources = const [],
    this.supportTitle,
    this.supportBody,
    this.aiUnavailable = false,
  });

  factory CompanionTurn.fromJson(
    Map<String, dynamic> j, {
    ActivityLookup? activities,
  }) {
    final safety = j['safety'] as Map<String, dynamic>?;
    final card = safety?['card'] as Map<String, dynamic>?;
    final sug = j['suggestion'] as Map<String, dynamic>?;
    return CompanionTurn(
      reply: (j['reply'] as Map<String, dynamic>)['text'] as String? ?? '',
      sources: [
        for (final s in (j['sources'] as List? ?? const []))
          CompanionSource.fromJson(s as Map<String, dynamic>),
      ],
      activity: activities?.call(sug?['slug'] as String?),
      reason: sug?['reason'] as String?,
      safetyTier: safety?['tier'] as int? ?? 0,
      resources: [
        for (final r in (safety?['resources'] as List? ?? const []))
          CrisisLine.fromJson(r as Map<String, dynamic>),
      ],
      supportTitle: card?['title'] as String?,
      supportBody: card?['body'] as String?,
      aiUnavailable: j['ai_unavailable'] as bool? ?? false,
    );
  }

  final String reply;
  final List<CompanionSource> sources;
  final Activity? activity;
  final String? reason;
  final int safetyTier;
  final List<CrisisLine> resources;
  final String? supportTitle;
  final String? supportBody;
  final bool aiUnavailable;
}

/// "End and summarise": three neutral points, labelled AI-generated (or an
/// automatic template when the AI was unavailable).
class CompanionSummary {
  const CompanionSummary({
    this.bullets = const [],
    this.aiGenerated = false,
    this.label = '',
    this.activity,
    this.reason,
    this.kept = true,
  });

  factory CompanionSummary.fromJson(
    Map<String, dynamic> s, {
    bool kept = true,
    ActivityLookup? activities,
  }) {
    final sug = s['suggestion'] as Map<String, dynamic>?;
    return CompanionSummary(
      bullets: (s['bullets'] as List? ?? const []).cast<String>(),
      aiGenerated: s['ai_generated'] as bool? ?? false,
      label: s['label'] as String? ?? '',
      activity: activities?.call(sug?['slug'] as String?),
      reason: sug?['reason'] as String?,
      kept: kept,
    );
  }

  final List<String> bullets;
  final bool aiGenerated;
  final String label;
  final Activity? activity;
  final String? reason;

  /// False for a private conversation: shown once, not saved.
  final bool kept;

  bool get isEmpty => bullets.isEmpty;
}

/// What the chat route is currently showing. One route, several views, as
/// on the prototype (MOB / Companion / …).
enum CompanionView { intro, chat, topics, mood, reflect, summary }

const _keep = Object();

class CompanionChatState {
  const CompanionChatState({
    this.messages = const [],
    this.typing = false,
    this.privateMode = false,
    this.safetyRaised = false,
    this.failed = false,
    this.errorMessage,
    this.startedAt,
    this.conversationId,
    this.needsConsent = false,
    this.aiUnavailable = false,
    this.resources = const [],
    this.summary,
    this.summarising = false,
    this.summaryError,
  });

  final List<CompanionMessage> messages;

  /// The companion is preparing a reply (typing dots).
  final bool typing;

  /// Private conversation: not saved to history, no summary kept.
  final bool privateMode;

  /// A message raised a safety concern; the safety interstitial is pinned.
  final bool safetyRaised;

  /// The last reply could not be fetched (offline / server error).
  final bool failed;
  final String? errorMessage;
  final DateTime? startedAt;

  /// Server conversation, created with the first message.
  final String? conversationId;

  /// The API answered 403: AI processing has not been allowed yet.
  final bool needsConsent;

  /// The last reply was the fixed fallback (the local AI was unavailable).
  final bool aiUnavailable;

  /// Crisis lines from the last safety response.
  final List<CrisisLine> resources;

  final CompanionSummary? summary;
  final bool summarising;
  final String? summaryError;

  bool get streaming => messages.any((m) => m.streaming);
  bool get busy => typing || streaming;
  bool get isEmpty => messages.isEmpty;

  CompanionChatState copyWith({
    List<CompanionMessage>? messages,
    bool? typing,
    bool? privateMode,
    bool? safetyRaised,
    bool? failed,
    Object? errorMessage = _keep,
    DateTime? startedAt,
    Object? conversationId = _keep,
    bool? needsConsent,
    bool? aiUnavailable,
    List<CrisisLine>? resources,
    Object? summary = _keep,
    bool? summarising,
    Object? summaryError = _keep,
  }) => CompanionChatState(
    messages: messages ?? this.messages,
    typing: typing ?? this.typing,
    privateMode: privateMode ?? this.privateMode,
    safetyRaised: safetyRaised ?? this.safetyRaised,
    failed: failed ?? this.failed,
    errorMessage: identical(errorMessage, _keep)
        ? this.errorMessage
        : errorMessage as String?,
    startedAt: startedAt ?? this.startedAt,
    conversationId: identical(conversationId, _keep)
        ? this.conversationId
        : conversationId as String?,
    needsConsent: needsConsent ?? this.needsConsent,
    aiUnavailable: aiUnavailable ?? this.aiUnavailable,
    resources: resources ?? this.resources,
    summary: identical(summary, _keep)
        ? this.summary
        : summary as CompanionSummary?,
    summarising: summarising ?? this.summarising,
    summaryError: identical(summaryError, _keep)
        ? this.summaryError
        : summaryError as String?,
  );
}

// ── Chat ───────────────────────────────────────────────────────────────────

/// The companion, backed by `/companion`. The API returns the whole reply;
/// the app reveals it word by word (sentence by sentence under reduced
/// motion) so it feels conversational without needing a streaming client.
class CompanionChatNotifier extends Notifier<CompanionChatState> {
  Timer? _stream;
  int _ids = 0;
  final Map<String, String> _full = {};

  /// A message held back until AI processing is allowed.
  String? _pending;
  String _pendingMode = 'text';

  /// Set by the UI from `context.reduceMotion`.
  bool reduceMotion = false;

  CompanionApi get _api => ref.read(companionApiProvider);

  @override
  CompanionChatState build() {
    ref.onDispose(_cancel);
    return CompanionChatState(startedAt: DateTime.now());
  }

  void _cancel() => _stream?.cancel();

  String _id() => 'm${_ids++}';

  /// Sends a message (text, or a voice transcript turn with `mode: voice`).
  /// Returns the reply, or null if it could not be fetched.
  Future<CompanionTurn?> send(String raw, {String mode = 'text'}) async {
    final text = raw.trim();
    if (text.isEmpty || state.busy) return null;
    state = state.copyWith(
      messages: [
        ...state.messages,
        CompanionMessage(id: _id(), fromMe: true, text: text),
      ],
      typing: true,
      failed: false,
      errorMessage: null,
      needsConsent: false,
      aiUnavailable: false,
    );
    return _deliver(text, mode);
  }

  Future<CompanionTurn?> _deliver(String text, String mode) async {
    try {
      var id = state.conversationId;
      if (id == null) {
        final c = await _api.create(private: state.privateMode, mode: mode);
        id = c['id'] as String;
        state = state.copyWith(conversationId: id);
      }
      final lookup = _activityLookup(ref);
      final turn = CompanionTurn.fromJson(
        await _api.send(id, text, mode: mode),
        activities: await lookup,
      );
      _reveal(turn);
      return turn;
    } on ApiException catch (e) {
      if (e.status == 403) {
        _pending = text;
        _pendingMode = mode;
        state = state.copyWith(typing: false, needsConsent: true);
      } else {
        state = state.copyWith(
          typing: false,
          failed: true,
          errorMessage: e.message,
        );
      }
      return null;
    }
  }

  void _reveal(CompanionTurn r) {
    _stream?.cancel();
    final id = _id();
    _full[id] = r.reply;
    final words = r.reply.split(' ');
    final chunks = reduceMotion ? _sentences(r.reply) : words;
    var shown = 0;
    state = state.copyWith(
      typing: false,
      aiUnavailable: r.aiUnavailable,
      safetyRaised: state.safetyRaised || r.safetyTier == 1,
      resources: r.resources.isEmpty ? null : r.resources,
      messages: [
        ...state.messages,
        CompanionMessage(
          id: id,
          fromMe: false,
          text: '',
          kind: r.safetyTier == 1 ? MessageKind.safety : MessageKind.text,
          sources: r.sources,
          streaming: true,
          aiUnavailable: r.aiUnavailable,
        ),
      ],
    );
    void finish() {
      if (r.safetyTier == 2 && r.supportTitle != null) {
        _append(
          CompanionMessage(
            id: _id(),
            fromMe: false,
            text: r.supportBody ?? '',
            reason: r.supportTitle,
            kind: MessageKind.support,
          ),
        );
      }
      if (r.activity != null && r.safetyTier != 1) {
        _append(
          CompanionMessage(
            id: _id(),
            fromMe: false,
            text: r.activity!.title,
            kind: MessageKind.activity,
            activity: r.activity,
            reason: r.reason,
          ),
        );
      }
    }

    if (chunks.isEmpty) {
      _replace(id, (m) => m.copyWith(text: r.reply, streaming: false));
      finish();
      return;
    }
    _stream = Timer.periodic(Duration(milliseconds: reduceMotion ? 450 : 45), (
      timer,
    ) {
      shown++;
      final done = shown >= chunks.length;
      final text = chunks.take(shown).join(' ');
      _replace(id, (m) => m.copyWith(text: text, streaming: !done));
      if (done) {
        timer.cancel();
        _onFinish = null;
        finish();
      }
    });
    _onFinish = finish;
  }

  VoidCallback? _onFinish;

  void _append(CompanionMessage m) =>
      state = state.copyWith(messages: [...state.messages, m]);

  static List<String> _sentences(String s) => RegExp(r'[^.?!]+[.?!]*')
      .allMatches(s)
      .map((m) => m.group(0)!.trim())
      .where((x) => x.isNotEmpty)
      .toList();

  void _replace(String id, CompanionMessage Function(CompanionMessage) f) {
    state = state.copyWith(
      messages: [for (final m in state.messages) m.id == id ? f(m) : m],
    );
  }

  /// Skip the reveal and show the whole reply.
  void stopStreaming() {
    if (!state.streaming) return;
    _stream?.cancel();
    state = state.copyWith(
      messages: [
        for (final m in state.messages)
          m.streaming
              ? m.copyWith(text: _full[m.id] ?? m.text, streaming: false)
              : m,
      ],
    );
    _onFinish?.call();
    _onFinish = null;
  }

  /// Resends the last message after a failure.
  Future<void> retry() async {
    final lastMine = state.messages.lastWhere(
      (m) => m.fromMe,
      orElse: () => const CompanionMessage(id: '', fromMe: true, text: ''),
    );
    if (lastMine.text.isEmpty || state.busy) return;
    state = state.copyWith(typing: true, failed: false, errorMessage: null);
    await _deliver(lastMine.text, 'text');
  }

  /// Records `ai_processing` consent; then sends any held-back message.
  Future<bool> allowAiProcessing() async {
    try {
      await _api.allowAiProcessing();
    } on ApiException catch (e) {
      state = state.copyWith(failed: true, errorMessage: e.message);
      return false;
    }
    state = state.copyWith(needsConsent: false);
    final p = _pending;
    _pending = null;
    if (p != null) {
      state = state.copyWith(typing: true, failed: false, errorMessage: null);
      await _deliver(p, _pendingMode);
    }
    return true;
  }

  /// Private: not saved to history, summary shown once.
  Future<void> setPrivate(bool v) async {
    final before = state.privateMode;
    state = state.copyWith(privateMode: v);
    final id = state.conversationId;
    if (id == null) return;
    try {
      await _api.update(id, private: v);
      ref.invalidate(conversationHistoryProvider);
    } on ApiException {
      state = state.copyWith(privateMode: before);
    }
  }

  /// Design review: show the "could not reply" state.
  void previewFailed() {
    _cancel();
    state = state.copyWith(typing: false, failed: true);
  }

  /// Design review: pin the safety card without sending anything.
  void previewSafety() => state = state.copyWith(safetyRaised: true);

  void dismissSafety() => state = state.copyWith(safetyRaised: false);

  /// Fresh conversation (keeps private mode as chosen).
  void startNew({String? opener}) {
    _cancel();
    if (state.conversationId != null) {
      ref.invalidate(conversationHistoryProvider);
    }
    _full.clear();
    _pending = null;
    state = CompanionChatState(
      privateMode: state.privateMode,
      startedAt: DateTime.now(),
    );
    if (opener != null) send(opener);
  }

  /// Deletes the current conversation on the server, then starts afresh.
  Future<void> clear() async {
    final id = state.conversationId;
    if (id != null) await _api.delete(id);
    startNew();
  }

  /// Opens a past conversation to carry on with it.
  Future<void> open(String id) async {
    _cancel();
    final lookup = _activityLookup(ref);
    final j = await _api.conversation(id);
    final activities = await lookup;
    final msgs = <CompanionMessage>[];
    for (final m in (j['messages'] as List).cast<Map<String, dynamic>>()) {
      final mine = m['role'] == 'user';
      final sug = m['suggestion'] as Map<String, dynamic>?;
      msgs.add(
        CompanionMessage(
          id: _id(),
          fromMe: mine,
          text: m['text'] as String? ?? '',
          kind: !mine && (m['safety_tier'] as int? ?? 0) == 1
              ? MessageKind.safety
              : MessageKind.text,
          sources: [
            for (final s in (m['sources'] as List? ?? const []))
              CompanionSource.fromJson(s as Map<String, dynamic>),
          ],
          aiUnavailable: m['ai_unavailable'] as bool? ?? false,
        ),
      );
      final a = mine ? null : activities(sug?['slug'] as String?);
      if (a != null) {
        msgs.add(
          CompanionMessage(
            id: _id(),
            fromMe: false,
            text: a.title,
            kind: MessageKind.activity,
            activity: a,
            reason: sug?['reason'] as String?,
          ),
        );
      }
    }
    state = CompanionChatState(
      conversationId: id,
      privateMode: j['private'] as bool? ?? false,
      startedAt: DateTime.tryParse(j['created_at'] as String? ?? '')?.toLocal(),
      messages: msgs,
    );
  }

  /// End and summarise. A private conversation is deleted by the server
  /// here; its summary is shown once.
  Future<void> endAndSummarise() async {
    if (state.summarising) return;
    final id = state.conversationId;
    if (id == null || state.messages.isEmpty) {
      state = state.copyWith(
        summary: const CompanionSummary(),
        summaryError: null,
      );
      return;
    }
    state = state.copyWith(summarising: true, summaryError: null);
    try {
      final lookup = _activityLookup(ref);
      final j = await _api.end(id);
      final kept = j['kept'] as bool? ?? true;
      final activities = await lookup;
      state = state.copyWith(
        summarising: false,
        summary: CompanionSummary.fromJson(
          j['summary'] as Map<String, dynamic>,
          kept: kept,
          activities: activities,
        ),
        conversationId: kept ? id : null,
      );
      ref.invalidate(conversationHistoryProvider);
    } on ApiException catch (e) {
      state = state.copyWith(summarising: false, summaryError: e.message);
    }
  }

  /// "Save to insights": keeps the summary with the conversation, then
  /// starts a fresh conversation.
  Future<void> saveSummary() async {
    final id = state.conversationId;
    if (id != null && (state.summary?.kept ?? false)) {
      await _api.save(id);
      ref.invalidate(conversationHistoryProvider);
    }
    startNew();
  }

  /// Leaves the summary without saving it to insights.
  void closeSummary() => state = state.copyWith(summary: null);
}

final companionChatProvider =
    NotifierProvider<CompanionChatNotifier, CompanionChatState>(
      CompanionChatNotifier.new,
    );

/// Has the person seen "Meet your companion"? First visit shows the intro.
class CompanionIntroSeenNotifier extends Notifier<bool> {
  @override
  bool build() => false;
  void set(bool v) => state = v;
}

final companionIntroSeenProvider =
    NotifierProvider<CompanionIntroSeenNotifier, bool>(
      CompanionIntroSeenNotifier.new,
    );

class CompanionViewNotifier extends Notifier<CompanionView> {
  @override
  CompanionView build() => ref.read(companionIntroSeenProvider)
      ? CompanionView.chat
      : CompanionView.intro;
  void go(CompanionView v) => state = v;
}

final companionViewProvider =
    NotifierProvider<CompanionViewNotifier, CompanionView>(
      CompanionViewNotifier.new,
    );

// ── Suggested prompts and topics ───────────────────────────────────────────

class CompanionTopic {
  const CompanionTopic(this.icon, this.label, this.opener);
  final IconData icon;
  final String label;
  final String opener;
}

List<CompanionTopic> get companionTopics => [
  CompanionTopic(
    Symbols.work,
    l10n.compTopicDifficultDay,
    l10n.compTopicDifficultDayOpener,
  ),
  CompanionTopic(
    Symbols.bedtime,
    l10n.compTopicSleep,
    l10n.compTopicSleepOpener,
  ),
  CompanionTopic(
    Symbols.psychology_alt,
    l10n.compTopicWorry,
    l10n.compTopicWorryOpener,
  ),
  CompanionTopic(
    Symbols.sentiment_dissatisfied,
    l10n.compTopicLow,
    l10n.compTopicLowOpener,
  ),
  CompanionTopic(
    Symbols.celebration,
    l10n.compTopicGood,
    l10n.compTopicGoodOpener,
  ),
  CompanionTopic(
    Symbols.help,
    l10n.compTopicUnsure,
    l10n.compTopicUnsureOpener,
  ),
];

/// Quick replies above the composer change with the conversation and with
/// the app language. They are tapped and sent as the person's own words, so
/// they must never lag behind a language change (the reply would come back
/// in the new language while the chip was still in the old one).
final suggestedPromptsProvider = Provider<List<String>>((ref) {
  final chat = ref.watch(companionChatProvider);
  final l = lookupL10n(ref.watch(languageProvider).locale);
  if (chat.isEmpty) {
    return [
      l.compPromptCantSwitchOff,
      l.compPromptPlanTomorrow,
      l.compPromptFeelingLow,
    ];
  }
  return [l.compPromptTellMore, l.compPromptGuideMe, l.compPromptSomethingElse];
});

// ── Guided reflection ──────────────────────────────────────────────────────

List<String> get reflectionPrompts => [
  l10n.compReflect1,
  l10n.compReflect2,
  l10n.compReflect3,
  l10n.compReflect4,
];

class ReflectionState {
  const ReflectionState({this.index = 0, this.answers = const {}});
  final int index;
  final Map<int, String> answers;
}

class ReflectionNotifier extends Notifier<ReflectionState> {
  @override
  ReflectionState build() => const ReflectionState();

  void answer(String text) => state = ReflectionState(
    index: state.index,
    answers: {...state.answers, state.index: text},
  );

  /// Returns false when the reflection is finished.
  bool next() {
    if (state.index >= reflectionPrompts.length - 1) return false;
    state = ReflectionState(index: state.index + 1, answers: state.answers);
    return true;
  }

  void back() {
    if (state.index == 0) return;
    state = ReflectionState(index: state.index - 1, answers: state.answers);
  }

  void reset() => state = const ReflectionState(index: 0);
}

final reflectionProvider =
    NotifierProvider<ReflectionNotifier, ReflectionState>(
      ReflectionNotifier.new,
    );

// ── Mood check-in inside the companion ─────────────────────────────────────

class CompanionMoodState {
  const CompanionMoodState({this.mood, this.words = const {}, this.note = ''});
  final Mood? mood;
  final Set<String> words;
  final String note;
}

List<String> get moodWords => [
  l10n.compMoodTense,
  l10n.compMoodTired,
  l10n.compMoodFlat,
  l10n.compMoodRestless,
  l10n.compMoodHopeful,
  l10n.compMoodCalm,
];

class CompanionMoodNotifier extends Notifier<CompanionMoodState> {
  @override
  CompanionMoodState build() => const CompanionMoodState();

  void setMood(Mood m) =>
      state = CompanionMoodState(mood: m, words: state.words, note: state.note);

  void toggle(String w) {
    final s = {...state.words};
    s.contains(w) ? s.remove(w) : s.add(w);
    state = CompanionMoodState(mood: state.mood, words: s, note: state.note);
  }

  void setNote(String n) =>
      state = CompanionMoodState(mood: state.mood, words: state.words, note: n);
}

final companionMoodProvider =
    NotifierProvider<CompanionMoodNotifier, CompanionMoodState>(
      CompanionMoodNotifier.new,
    );

// ── Conversation history ───────────────────────────────────────────────────

String _friendlyDate(DateTime at) {
  final now = DateTime.now();
  final d = DateTime(at.year, at.month, at.day);
  final today = DateTime(now.year, now.month, now.day);
  final diff = today.difference(d).inDays;
  if (diff == 0) return l10n.compToday;
  if (diff == 1) return l10n.compYesterday;
  return localDate('d MMM').format(at);
}

class ConversationSummary {
  const ConversationSummary({
    required this.id,
    required this.title,
    required this.date,
    required this.snippet,
    this.bullets = const [],
    this.label = '',
    this.aiGenerated = false,
    this.shared = false,
    this.activity,
  });

  factory ConversationSummary.fromJson(
    Map<String, dynamic> j, {
    ActivityLookup? activities,
  }) {
    final s = j['summary'] as Map<String, dynamic>?;
    final sug = s?['suggestion'] as Map<String, dynamic>?;
    final at =
        DateTime.tryParse(j['updated_at'] as String? ?? '')?.toLocal() ??
        DateTime.now();
    return ConversationSummary(
      id: j['id'] as String,
      title: j['title'] as String? ?? l10n.compConversationFallback,
      date: _friendlyDate(at),
      snippet: j['snippet'] as String? ?? '',
      bullets: (s?['bullets'] as List? ?? const []).cast<String>(),
      label: s?['label'] as String? ?? '',
      aiGenerated: s?['ai_generated'] as bool? ?? false,
      shared: j['shared'] as bool? ?? false,
      activity: activities?.call(sug?['slug'] as String?),
    );
  }

  final String id;
  final String title;
  final String date;
  final String snippet;

  /// The saved summary; empty if the conversation was never summarised.
  final List<String> bullets;
  final String label;
  final bool aiGenerated;
  final bool shared;
  final Activity? activity;

  bool get hasSummary => bullets.isNotEmpty;

  ConversationSummary copyWith({bool? shared}) => ConversationSummary(
    id: id,
    title: title,
    date: date,
    snippet: snippet,
    bullets: bullets,
    label: label,
    aiGenerated: aiGenerated,
    shared: shared ?? this.shared,
    activity: activity,
  );
}

/// Saved (non-private) conversations from `GET /companion/conversations`.
class ConversationHistoryNotifier
    extends AsyncNotifier<List<ConversationSummary>> {
  CompanionApi get _api => ref.read(companionApiProvider);

  @override
  Future<List<ConversationSummary>> build() async {
    final lookup = _activityLookup(ref);
    final rows = await ref.read(companionApiProvider).conversations();
    final activities = await lookup;
    return [
      for (final j in rows)
        ConversationSummary.fromJson(j, activities: activities),
    ];
  }

  void _forgetCurrent(String? id) {
    final chat = ref.read(companionChatProvider);
    if (chat.conversationId != null &&
        (id == null || chat.conversationId == id)) {
      ref.read(companionChatProvider.notifier).startNew();
    }
  }

  /// Permanent. Throws [ApiException] (and restores the list) on failure.
  Future<void> delete(String id) async {
    final before = state.value ?? const [];
    state = AsyncData([
      for (final c in before)
        if (c.id != id) c,
    ]);
    try {
      await _api.delete(id);
      _forgetCurrent(id);
    } on ApiException {
      state = AsyncData(before);
      rethrow;
    }
  }

  Future<void> deleteAll() async {
    final before = state.value ?? const [];
    state = const AsyncData([]);
    try {
      await _api.deleteAll();
      _forgetCurrent(null);
    } on ApiException {
      state = AsyncData(before);
      rethrow;
    }
  }

  /// Shares the summary (never the messages). Needs `clinical_sharing`
  /// consent: the API answers 403 with a plain message otherwise.
  Future<void> toggleShare(String id) async {
    final before = state.value ?? const [];
    final convo = before.firstWhere((c) => c.id == id);
    state = AsyncData([
      for (final c in before) c.id == id ? c.copyWith(shared: !c.shared) : c,
    ]);
    try {
      await _api.update(id, shared: !convo.shared);
    } on ApiException {
      state = AsyncData(before);
      rethrow;
    }
  }
}

final conversationHistoryProvider =
    AsyncNotifierProvider<
      ConversationHistoryNotifier,
      List<ConversationSummary>
    >(ConversationHistoryNotifier.new);

/// Selected conversation on the wide history layout.
class SelectedConversationNotifier extends Notifier<String?> {
  @override
  String? build() => null;
  void select(String? id) => state = id;
}

final selectedConversationProvider =
    NotifierProvider<SelectedConversationNotifier, String?>(
      SelectedConversationNotifier.new,
    );
