/// Every route in the app, grouped by role. Frame names on the canvas map to
/// these paths (page 19: "Frame names become routes and states").
abstract final class Routes {
  // ── Entry / auth / onboarding (no shell) ────────────────────────────────
  static const splash = '/';
  static const welcome = '/welcome';
  static const signIn = '/sign-in';
  static const onboarding = '/onboarding';

  /// A part of the Home setup card: about, check or routine.
  static String setup(String part) => '/setup/$part';
  static const proSignIn = '/pro/sign-in';
  static const adminSignIn = '/admin/sign-in';

  // ── Consumer ────────────────────────────────────────────────────────────
  static const home = '/home';
  static const checkIn = '/check-in';
  static const notifications = '/notifications';

  static const explore = '/explore'; // My Wellness
  static const routine = '/explore/routine';
  static const library = '/explore/library'; // ?cat=yoga|meditation|sleep…
  static const breathing = '/explore/breathing';
  static const sleep = '/explore/sleep';
  static String activity(String id) => '/explore/activity/$id';
  static const programmes = '/explore/programmes';
  static String programme(String id) => '/explore/programmes/$id';
  static String player(String id) => '/session/$id'; // immersive
  static String breathingSession(String id) => '/breathe/$id'; // immersive
  static String sessionDone(String id) => '/session/$id/done';

  static const assess = '/assess';
  static String instrument(String id) => '/assess/$id';
  static String questionnaire(String id) => '/assess/$id/run';
  static String result(String id) => '/assess/$id/result';
  static const assessHistory = '/assess/history';
  static String pathway(String id) => '/assess/pathways/$id';
  static String run(String id) => '/assess/runs/$id';
  static String runReport(String id) => '/assess/runs/$id/report';

  static const companion = '/companion';
  static const companionVoice = '/companion/voice';
  static const companionHistory = '/companion/history';
  static const capture = '/capture';
  static const captureRun = '/capture/run';
  static const captureReview = '/capture/review';

  static const insights = '/insights';
  static String insightDetail(String metric) => '/insights/$metric';
  static const report = '/insights/report';

  static const care = '/care'; // Find a professional
  static String professional(String id) => '/care/pro/$id';
  static String book(String id) => '/care/pro/$id/book';
  static const appointments = '/appointments';
  static String appointment(String id) => '/appointments/$id';
  static String consultation(String id) => '/consultation/$id'; // immersive
  static String feedback(String id) => '/appointments/$id/feedback';
  static const carePlan = '/care-plan';

  static const resources = '/resources';
  static const profile = '/profile';
  static const settings = '/settings';
  static const privacy = '/settings/privacy';
  static const consents = '/settings/consents';
  static const subscription = '/settings/subscription';
  static const accessibility = '/settings/accessibility';
  static const notificationSettings = '/settings/notifications';
  static const crisis = '/help-now'; // never paywalled, reachable everywhere

  // ── Professional workspace ─────────────────────────────────────────────
  static const pro = '/pro';
  static const proClients = '/pro/clients';
  static String proClient(String id) => '/pro/clients/$id';
  static const proAppointments = '/pro/appointments';
  static const proAssessments = '/pro/assessments';
  static const proInsights = '/pro/insights';
  static const proNotes = '/pro/notes';
  static const proCarePlans = '/pro/care-plans';
  static const proMessages = '/pro/messages';
  static const proAvailability = '/pro/availability';
  static const proReports = '/pro/reports';
  static const proSettings = '/pro/settings';
  static String proSession(String id) => '/pro/session/$id'; // immersive

  // ── Administrator workspace ────────────────────────────────────────────
  static const admin = '/admin';
  static const adminUsers = '/admin/users';
  static const adminProfessionals = '/admin/professionals';
  static const adminContent = '/admin/content';
  static const adminInstruments = '/admin/instruments';
  static const adminWellness = '/admin/wellness';
  static const adminSafety = '/admin/safety';
  static const adminSubscriptions = '/admin/subscriptions';
  static const adminPayments = '/admin/payments';
  static const adminAnalytics = '/admin/analytics';
  static const adminAudit = '/admin/audit';
  static const adminSettings = '/admin/settings';
}
