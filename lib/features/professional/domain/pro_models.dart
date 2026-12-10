import 'package:flutter/widgets.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../shared/models/models.dart';

/// Professional-workspace models. Field names lean on HL7 FHIR concepts
/// (Patient, Observation, QuestionnaireResponse, Encounter, CarePlan,
/// Consent) so the API client can map onto them later (blueprint §13.5).

// ── Data classification (blueprint §13.4) ─────────────────────────────────

/// Where an item comes from. Every clinical surface marks its source so an
/// AI inference is never mistaken for a clinician-confirmed fact.
enum DataSource {
  userReported('User-reported', 'Check-ins, notes, goals', Symbols.person),
  questionnaire(
    'Validated questionnaire',
    'Licensed instruments',
    Symbols.fact_check,
  ),
  aiSummary('AI-generated summary', 'Needs your review', Symbols.auto_awesome),
  machineFeature(
    'Machine-extracted feature',
    'Experimental signal',
    Symbols.graphic_eq,
  ),
  clinicianObservation(
    'Clinician observation',
    'Your session notes',
    Symbols.stethoscope,
  ),
  clinicianDiagnosis(
    'Clinician-entered diagnosis and plan',
    'Locked to clinicians',
    Symbols.clinical_notes,
  );

  const DataSource(this.label, this.description, this.icon);
  final String label;
  final String description;
  final IconData icon;

  /// Short label for badges.
  String get short => switch (this) {
    DataSource.userReported => 'User-reported',
    DataSource.questionnaire => 'Validated questionnaire',
    DataSource.aiSummary => 'AI summary',
    DataSource.machineFeature => 'Machine-extracted',
    DataSource.clinicianObservation => 'Clinician observation',
    DataSource.clinicianDiagnosis => 'Entered by clinician',
  };
}

// ── Consent and sharing (blueprint §11.3) ─────────────────────────────────

/// What a client can choose to share with a professional.
enum ShareScope {
  screening('Screening results'),
  trends('4-week trends'),
  checkIns('Check-in notes'),
  aiSummary('AI summaries'),
  voiceFeatures('Voice check-in features'),
  carePlan('Care plan progress');

  const ShareScope(this.label);
  final String label;
}

enum ConsentStatus {
  active('Sharing active'),
  expiring('Sharing ends soon'),
  paused('Sharing paused by client'),
  ended('Sharing ended'),
  pending('Awaiting client consent');

  const ConsentStatus(this.label);
  final String label;
}

@immutable
class SharingConsent {
  const SharingConsent({
    required this.status,
    this.scopes = const [],
    this.grantedOn,
    this.expiresOn,
    this.changedOn,
    this.purpose = 'Consultations with you',
  });

  final ConsentStatus status;
  final List<ShareScope> scopes;
  final DateTime? grantedOn;
  final DateTime? expiresOn;

  /// When the client last changed this consent (paused, renewed…).
  final DateTime? changedOn;
  final String purpose;

  bool get canSee =>
      status == ConsentStatus.active || status == ConsentStatus.expiring;
  bool shares(ShareScope s) => canSee && scopes.contains(s);

  /// "Sharing screening results and 4-week trends" — the first two scopes;
  /// the full list is shown wherever there is room ([scopes]).
  String get summary {
    if (!canSee) return status.label;
    if (scopes.isEmpty) return 'Sharing nothing yet';
    final names = scopes.take(2).map((s) => s.label.toLowerCase()).toList();
    final head = names.length == 1
        ? 'Sharing ${names.first}'
        : 'Sharing ${names.first} and ${names.last}';
    final more = scopes.length - 2;
    return more > 0 ? '$head +$more' : head;
  }
}

// ── Clients ───────────────────────────────────────────────────────────────

enum ClientStatus {
  active('Active'),
  followUpDue('Follow-up due'),
  newReferral('New'),
  onHold('On hold');

  const ClientStatus(this.label);
  final String label;
}

@immutable
class ProClient {
  const ProClient({
    required this.id,
    required this.name,
    required this.initials,
    this.age,
    required this.since,
    required this.languages,
    required this.consent,
    required this.status,
    required this.reason,
    this.prefers = CareMode.video,
    this.city = 'Bengaluru',
    this.nextSession,
    this.lastSharedUpdate,
    this.lastSharedWhat,
    this.sharedChanged = false,
    this.mood4w = const [],
    this.sleep4w = const [],
    this.checkIns4w = const [],
    this.practiceWeeks = const [],
    this.aiSummary,
    this.aiReviewed = false,
  });

  final String id;
  final String name;
  final String initials;

  /// Null when the client hasn't given it.
  final int? age;
  final DateTime since;
  final List<String> languages;
  final SharingConsent consent;
  final ClientStatus status;

  /// Reason for booking, in the client's own words (user-reported).
  final String reason;
  final CareMode prefers;
  final String city;
  final DateTime? nextSession;
  final DateTime? lastSharedUpdate;
  final String? lastSharedWhat;

  /// Shared results changed since the clinician last looked.
  final bool sharedChanged;

  /// Daily self-rated mood 1–5 over 28 days (null = no check-in).
  final List<double?> mood4w;

  /// Weekly average hours of sleep, 4 weeks (self-reported).
  final List<double> sleep4w;

  /// Check-in levels 0–4 per day, 28 days (heatmap).
  final List<int> checkIns4w;

  /// Practice minutes per week, 4 weeks.
  final List<double> practiceWeeks;

  /// AI-generated "since the last session" summary, if the client shares it.
  final String? aiSummary;
  final bool aiReviewed;

  String get firstName => name.split(' ').first;

  /// "29 · " when the age is known, otherwise empty.
  String get ageLine => age == null ? '' : '$age · ';
}

// ── Screening results (QuestionnaireResponse) ─────────────────────────────

enum ResultRange {
  typical('Typical'),
  somewhatElevated('Somewhat elevated'),
  elevated('Elevated');

  const ResultRange(this.label);
  final String label;

  /// Index for `MfBand` (0 typical · 1 some signs · 2 closer look).
  int get band => index;
}

enum ReviewStatus {
  needsReview('Needs review'),
  reviewed('Reviewed'),
  discussed('Discussed in session');

  const ReviewStatus(this.label);
  final String label;
}

enum ChangeDirection { lower, same, higher, first }

/// Stepped-care level the server's guidance gives a result.
enum ProSupportLevel {
  selfCare('Self-care'),
  guidedSelfHelp('Guided self-help'),
  talkToProfessional('Talk to a professional'),
  professionalReview('Professional review'),
  urgentSupport('Urgent support (safety answer)');

  const ProSupportLevel(this.label);
  final String label;

  static ProSupportLevel? parse(Object? v) => switch (v) {
    'self_care' => selfCare,
    'guided_self_help' => guidedSelfHelp,
    'talk_to_professional' => talkToProfessional,
    'professional_review' => professionalReview,
    'urgent_support' => urgentSupport,
    _ => null,
  };
}

@immutable
class ScreeningRecord {
  const ScreeningRecord({
    required this.id,
    required this.clientId,
    required this.date,
    required this.instrument,
    required this.range,
    required this.change,
    required this.changeText,
    this.review = ReviewStatus.needsReview,
    this.sharedOn,
    this.reviewedBy,
    this.supportLevel,
    this.scoreText,
    this.dailyLife,
    this.recheckOn,
    this.code,
  });

  final String id;
  final String clientId;

  /// Stepped-care level (server guidance), when the server sends it.
  final ProSupportLevel? supportLevel;

  /// The score in the instrument's published form, e.g. "12 (0–27)",
  /// "2.83 average (1–5)", "48% (raw 12 of 25)".
  final String? scoreText;

  /// Answer to the PHQ-9 / GAD-7 daily-life question.
  final String? dailyLife;

  /// Suggested recheck day.
  final DateTime? recheckOn;

  /// Instrument code (PHQ-9…).
  final String? code;
  final DateTime date;
  final String instrument;
  final ResultRange range;
  final ChangeDirection change;
  final String changeText;
  final ReviewStatus review;
  final DateTime? sharedOn;
  final String? reviewedBy;

  IconData get changeIcon => switch (change) {
    ChangeDirection.lower => Symbols.south_east,
    ChangeDirection.higher => Symbols.north_east,
    ChangeDirection.same => Symbols.east,
    ChangeDirection.first => Symbols.remove,
  };

  ScreeningRecord copyWith({ReviewStatus? review, String? reviewedBy}) =>
      ScreeningRecord(
        supportLevel: supportLevel,
        scoreText: scoreText,
        dailyLife: dailyLife,
        recheckOn: recheckOn,
        code: code,
        id: id,
        clientId: clientId,
        date: date,
        instrument: instrument,
        range: range,
        change: change,
        changeText: changeText,
        review: review ?? this.review,
        sharedOn: sharedOn,
        reviewedBy: reviewedBy ?? this.reviewedBy,
      );
}

// ── Timeline ──────────────────────────────────────────────────────────────

@immutable
class TimelineEvent {
  const TimelineEvent({
    required this.clientId,
    required this.source,
    required this.title,
    required this.when,
    required this.body,
  });
  final String clientId;
  final DataSource source;
  final String title;
  final DateTime when;
  final String body;
}

// ── Appointments (Encounter scheduling) ───────────────────────────────────

enum SessionType {
  initial('Initial consultation', 60),
  followUp('Follow-up consultation', 50),
  review('Medication review', 20),
  brief('Brief check-in', 30);

  const SessionType(this.label, this.minutes);
  final String label;
  final int minutes;
}

enum ProAppointmentStatus {
  upcoming('Upcoming'),
  ready('Join open'),
  completed('Completed'),
  noShow('Did not attend'),
  cancelled('Cancelled');

  const ProAppointmentStatus(this.label);
  final String label;
}

@immutable
class ProAppointment {
  const ProAppointment({
    required this.id,
    required this.clientId,
    required this.start,
    required this.type,
    this.mode = CareMode.video,
    this.status = ProAppointmentStatus.upcoming,
    this.clientNote,
  });

  final String id;
  final String clientId;
  final DateTime start;
  final SessionType type;
  final CareMode mode;
  final ProAppointmentStatus status;

  /// What the client wants to talk about (user-reported).
  final String? clientNote;

  int get minutes => type.minutes;
  DateTime get end => start.add(Duration(minutes: minutes));
  bool get canStart =>
      status == ProAppointmentStatus.ready ||
      status == ProAppointmentStatus.upcoming;
}

// ── Clinical notes (Encounter + Condition) ────────────────────────────────

enum NoteStatus {
  draft('Draft'),
  signed('Signed and locked');

  const NoteStatus(this.label);
  final String label;
}

/// SOAP-like sections. Each carries the source it documents.
enum NoteSection {
  subjective(
    'Subjective',
    'What the client told you, in their words',
    DataSource.userReported,
  ),
  observation(
    'Observation',
    'What you observed in the session',
    DataSource.clinicianObservation,
  ),
  assessment(
    'Assessment',
    'Your clinical formulation',
    DataSource.clinicianObservation,
  ),
  diagnosis(
    'Working impression or diagnosis',
    'Entered by you only. Never filled by AI.',
    DataSource.clinicianDiagnosis,
  ),
  plan(
    'Plan',
    'Next steps, follow-up and care plan changes',
    DataSource.clinicianDiagnosis,
  );

  const NoteSection(this.label, this.hint, this.source);
  final String label;
  final String hint;
  final DataSource source;
}

@immutable
class EncounterNote {
  const EncounterNote({
    required this.id,
    required this.clientId,
    required this.date,
    required this.type,
    this.status = NoteStatus.draft,
    this.sections = const {},
    this.aiDraft,
    this.aiAcceptedInto = const {},
    this.signedAt,
    this.addenda = const [],
  });

  final String id;
  final String clientId;
  final DateTime date;
  final SessionType type;
  final NoteStatus status;
  final Map<NoteSection, String> sections;

  /// Suggested subjective summary drafted by AI from shared check-ins.
  final String? aiDraft;

  /// Sections that contain text accepted from the AI draft and not yet
  /// confirmed by the clinician.
  final Set<NoteSection> aiAcceptedInto;
  final DateTime? signedAt;
  final List<String> addenda;

  bool get locked => status == NoteStatus.signed;

  EncounterNote copyWith({
    NoteStatus? status,
    Map<NoteSection, String>? sections,
    String? aiDraft,
    bool clearAiDraft = false,
    Set<NoteSection>? aiAcceptedInto,
    DateTime? signedAt,
    List<String>? addenda,
  }) => EncounterNote(
    id: id,
    clientId: clientId,
    date: date,
    type: type,
    status: status ?? this.status,
    sections: sections ?? this.sections,
    aiDraft: clearAiDraft ? null : (aiDraft ?? this.aiDraft),
    aiAcceptedInto: aiAcceptedInto ?? this.aiAcceptedInto,
    signedAt: signedAt ?? this.signedAt,
    addenda: addenda ?? this.addenda,
  );
}

// ── Care plans (CarePlan + Goal + Task) ───────────────────────────────────

enum TaskOwner {
  client('Client'),
  clinician('You');

  const TaskOwner(this.label);
  final String label;
}

@immutable
class CareGoal {
  const CareGoal({
    required this.id,
    required this.title,
    required this.measure,
    this.progress = 0,
  });
  final String id;
  final String title;

  /// How progress is judged, e.g. "Wind-down under 30 min on 5 of 7 nights".
  final String measure;

  /// 0–1, client-reported progress.
  final double progress;
}

@immutable
class CareTask {
  const CareTask({
    required this.id,
    required this.title,
    required this.owner,
    required this.due,
    this.done = false,
    this.visibleToClient = true,
  });
  final String id;
  final String title;
  final TaskOwner owner;
  final String due;
  final bool done;
  final bool visibleToClient;

  CareTask copyWith({bool? done, bool? visibleToClient}) => CareTask(
    id: id,
    title: title,
    owner: owner,
    due: due,
    done: done ?? this.done,
    visibleToClient: visibleToClient ?? this.visibleToClient,
  );
}

@immutable
class CarePlan {
  const CarePlan({
    required this.clientId,
    required this.title,
    required this.goals,
    required this.tasks,
    required this.updated,
    this.shared = true,
    this.reviewOn,
  });

  final String clientId;
  final String title;
  final List<CareGoal> goals;
  final List<CareTask> tasks;
  final DateTime updated;

  /// Visible to the client in their app (and readable, never writable, by
  /// the AI companion).
  final bool shared;
  final DateTime? reviewOn;

  CarePlan copyWith({
    String? title,
    List<CareGoal>? goals,
    List<CareTask>? tasks,
    DateTime? updated,
    bool? shared,
    DateTime? reviewOn,
  }) => CarePlan(
    clientId: clientId,
    title: title ?? this.title,
    goals: goals ?? this.goals,
    tasks: tasks ?? this.tasks,
    updated: updated ?? this.updated,
    shared: shared ?? this.shared,
    reviewOn: reviewOn ?? this.reviewOn,
  );
}

// ── Secure messages ───────────────────────────────────────────────────────

@immutable
class ProMessage {
  const ProMessage({
    required this.fromClinician,
    required this.text,
    required this.at,
    this.read = true,
  });
  final bool fromClinician;
  final String text;
  final DateTime at;
  final bool read;
}

@immutable
class MessageThread {
  const MessageThread({required this.clientId, required this.messages});
  final String clientId;
  final List<ProMessage> messages;

  ProMessage get last => messages.last;
  int get unread => messages.where((m) => !m.fromClinician && !m.read).length;
}

// ── Availability ──────────────────────────────────────────────────────────

@immutable
class TimeRange {
  const TimeRange(this.startMinutes, this.endMinutes);
  final int startMinutes;
  final int endMinutes;
}

@immutable
class AvailabilityException {
  const AvailabilityException({
    required this.date,
    required this.reason,
    this.range,
  });
  final DateTime date;
  final String reason;

  /// Null = unavailable all day.
  final TimeRange? range;
}

@immutable
class SessionOffering {
  const SessionOffering({
    required this.type,
    required this.feeInr,
    required this.modes,
    this.enabled = true,
  });
  final SessionType type;
  final int feeInr;
  final List<CareMode> modes;
  final bool enabled;

  SessionOffering copyWith({
    bool? enabled,
    int? feeInr,
    List<CareMode>? modes,
  }) => SessionOffering(
    type: type,
    feeInr: feeInr ?? this.feeInr,
    modes: modes ?? this.modes,
    enabled: enabled ?? this.enabled,
  );
}

@immutable
class AvailabilityState {
  const AvailabilityState({
    required this.week,
    required this.exceptions,
    required this.offerings,
    this.bufferMinutes = 10,
    this.noticeHours = 12,
    this.windowWeeks = 6,
    this.dirty = false,
  });

  /// Index 0 = Monday … 6 = Sunday.
  final List<List<TimeRange>> week;
  final List<AvailabilityException> exceptions;
  final List<SessionOffering> offerings;
  final int bufferMinutes;
  final int noticeHours;
  final int windowWeeks;
  final bool dirty;

  AvailabilityState copyWith({
    List<List<TimeRange>>? week,
    List<AvailabilityException>? exceptions,
    List<SessionOffering>? offerings,
    int? bufferMinutes,
    int? noticeHours,
    int? windowWeeks,
    bool? dirty,
  }) => AvailabilityState(
    week: week ?? this.week,
    exceptions: exceptions ?? this.exceptions,
    offerings: offerings ?? this.offerings,
    bufferMinutes: bufferMinutes ?? this.bufferMinutes,
    noticeHours: noticeHours ?? this.noticeHours,
    windowWeeks: windowWeeks ?? this.windowWeeks,
    dirty: dirty ?? this.dirty,
  );
}

// ── Credentials and audit ─────────────────────────────────────────────────

enum CredentialStatus {
  verified('Verified'),
  pending('Verification pending'),
  expiring('Expires soon');

  const CredentialStatus(this.label);
  final String label;
}

@immutable
class Credential {
  const Credential({
    required this.name,
    required this.issuer,
    required this.reference,
    required this.status,
    this.checkedOn,
    this.expiresOn,
  });
  final String name;
  final String issuer;
  final String reference;
  final CredentialStatus status;
  final DateTime? checkedOn;
  final DateTime? expiresOn;
}

enum AuditAction {
  viewed('Viewed'),
  edited('Edited'),
  signed('Signed'),
  exported('Exported'),
  breakGlass('Emergency access');

  const AuditAction(this.label);
  final String label;
}

@immutable
class AuditEntry {
  const AuditEntry({
    required this.at,
    required this.action,
    required this.record,
    required this.clientName,
    required this.purpose,
    this.device = 'Chrome · Windows · Bengaluru',
    this.justification,
  });
  final DateTime at;
  final AuditAction action;
  final String record;
  final String clientName;
  final String purpose;
  final String device;

  /// Break-glass access always carries a written justification.
  final String? justification;
}
