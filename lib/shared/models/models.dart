import 'package:flutter/widgets.dart';

import '../../core/design_system/design_system.dart';
import '../../core/i18n/i18n.dart';

/// Shared domain models used by more than one feature. Field names follow the
/// blueprint's data contracts (Appendix B); the feature repositories fill
/// them from the FastAPI client.

enum ActivityCategory {
  yoga,
  meditation,
  breathing,
  sleep,
  stress,
  activation,
  reflection,
  learning;

  String get label => switch (this) {
    yoga => l10n.commonCategoryYoga,
    meditation => l10n.commonCategoryMeditation,
    breathing => l10n.commonCategoryBreathing,
    sleep => l10n.commonCategorySleep,
    stress => l10n.commonCategoryStress,
    activation => l10n.commonCategoryActivation,
    reflection => l10n.commonCategoryReflection,
    learning => l10n.commonCategoryLearning,
  };

  String get longLabel => switch (this) {
    yoga => l10n.commonCategoryYogaLong,
    meditation => l10n.commonCategoryMeditation,
    breathing => l10n.commonCategoryBreathing,
    sleep => l10n.commonCategorySleepLong,
    stress => l10n.commonCategoryStressLong,
    activation => l10n.commonCategoryActivationLong,
    reflection => l10n.commonCategoryReflectionLong,
    learning => l10n.commonCategoryLearningLong,
  };
}

enum ActivityFormat { audio, video, text, guided }

enum RoutineSlot {
  morning,
  midday,
  afternoon,
  evening,
  beforeSleep;

  String get label => switch (this) {
    morning => l10n.commonSlotMorning,
    midday => l10n.commonSlotMidday,
    afternoon => l10n.commonSlotAfternoon,
    evening => l10n.commonSlotEvening,
    beforeSleep => l10n.commonSlotBeforeSleep,
  };
}

@immutable
class Activity {
  const Activity({
    required this.id,
    required this.title,
    required this.category,
    required this.minutes,
    required this.art,
    required this.icon,
    this.formats = const [ActivityFormat.audio],
    this.level = 'Beginner',
    this.reason,
    this.description = '',
    this.steps = const [],
    this.alternatives = const [],
    this.stopIf =
        'Stop if you feel pain, dizziness, breathlessness or more distressed.',
    this.instructor = 'Mettafy practice team',
    // Only the catalogue says whether, and when, a practice was reviewed.
    this.reviewedBy = '',
    this.chairFriendly = false,
    this.eyesOpen = false,
    this.cover,
    this.pro = false,
    this.locked = false,
  });

  final String id;
  final String title;
  final ActivityCategory category;

  /// Part of Mettafy Pro; [locked] when the member is on the free plan.
  final bool pro;
  final bool locked;
  final int minutes;
  final MfArt art;
  final IconData icon;
  final List<ActivityFormat> formats;
  final String level;

  /// "Suggested because…" — every recommendation explains itself.
  final String? reason;
  final String description;
  final List<String> steps;
  final List<String> alternatives;
  final String stopIf;
  final String instructor;
  final String reviewedBy;
  final bool chairFriendly;
  final bool eyesOpen;

  /// Cover picture (full URL); null shows the [art] gradient.
  final String? cover;

  String get meta {
    final f = formats.contains(ActivityFormat.video)
        ? l10n.commonFormatVideo
        : formats.contains(ActivityFormat.audio)
        ? l10n.commonFormatAudioTranscript
        : l10n.commonFormatGuided;
    return l10n.commonActivityMeta(minutes, f);
  }
}

@immutable
class RoutineItem {
  const RoutineItem({
    required this.activity,
    required this.slot,
    this.done = false,
    this.skipped = false,
  });

  final Activity activity;
  final RoutineSlot slot;
  final bool done;
  final bool skipped;

  RoutineItem copyWith({bool? done, bool? skipped, Activity? activity}) =>
      RoutineItem(
        activity: activity ?? this.activity,
        slot: slot,
        done: done ?? this.done,
        skipped: skipped ?? this.skipped,
      );
}

enum ProfessionalKind {
  psychiatrist,
  clinicalPsychologist,
  counsellingPsychologist,
  counsellor;

  String get label => switch (this) {
    psychiatrist => l10n.commonProPsychiatrist,
    clinicalPsychologist => l10n.commonProClinicalPsychologist,
    counsellingPsychologist => l10n.commonProCounsellingPsychologist,
    counsellor => l10n.commonProCounsellor,
  };

  String get scope => switch (this) {
    psychiatrist => l10n.commonProPsychiatristScope,
    clinicalPsychologist => l10n.commonProClinicalPsychologistScope,
    counsellingPsychologist => l10n.commonProCounsellingPsychologistScope,
    counsellor => l10n.commonProCounsellorScope,
  };
}

enum CareMode { video, audio, inPerson, chat }

extension CareModeLabel on CareMode {
  String get label => switch (this) {
    CareMode.video => l10n.commonModeVideo,
    CareMode.audio => l10n.commonModeAudio,
    CareMode.inPerson => l10n.commonModeInPerson,
    CareMode.chat => l10n.commonModeChat,
  };
}

@immutable
class Professional {
  const Professional({
    required this.id,
    required this.name,
    required this.initials,
    required this.kind,
    required this.credentials,
    required this.languages,
    required this.feeInr,
    required this.nextSlot,
    required this.experienceYears,
    required this.focus,
    required this.bio,
    this.modes = const [CareMode.video],
    this.verified = true,
    this.registration = 'NMC Reg. [REGISTRATION NUMBER]',
    this.city = 'Bengaluru',
    this.sessionMinutes = 50,
    this.rating,
    this.reviews = 0,
  });

  final String id;
  final String name;
  final String initials;
  final ProfessionalKind kind;
  final String credentials;
  final List<String> languages;
  final int feeInr;
  final String nextSlot;
  final int experienceYears;
  final List<String> focus;
  final String bio;
  final List<CareMode> modes;
  final bool verified;
  final String registration;
  final String city;
  final int sessionMinutes;
  final double? rating;
  final int reviews;

  String get title => l10n.commonProTitle(kind.label, credentials);
}

enum AppointmentStatus { upcoming, live, completed, cancelled, pendingPayment }

@immutable
class Appointment {
  const Appointment({
    required this.id,
    required this.professional,
    required this.start,
    this.minutes = 50,
    this.mode = CareMode.video,
    this.status = AppointmentStatus.upcoming,
    this.sharedSummary = true,
    this.feeInr = 1500,
  });

  final String id;
  final Professional professional;
  final DateTime start;
  final int minutes;
  final CareMode mode;
  final AppointmentStatus status;
  final bool sharedSummary;
  final int feeInr;
}

/// Five-point mood scale used across check-ins, charts and the companion.
enum Mood {
  rough,
  low,
  okay,
  good,
  great;

  String get label => switch (this) {
    rough => l10n.commonMoodRough,
    low => l10n.commonMoodLow,
    okay => l10n.commonMoodOkay,
    good => l10n.commonMoodGood,
    great => l10n.commonMoodGreat,
  };

  int get score => index + 1;
}

/// Screening interpretation bands — never diagnostic labels.
enum ScreeningBand {
  typical,
  mild,
  elevated;

  String get label => switch (this) {
    typical => l10n.commonBandTypical,
    mild => l10n.commonBandMild,
    elevated => l10n.commonBandElevated,
  };
}
