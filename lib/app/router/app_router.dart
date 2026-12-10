import 'package:flutter/material.dart';
import '../../core/flags/feature_flags.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/session/app_session.dart';
import '../../core/session/return_to.dart';
import 'not_found_screen.dart';
import '../../features/engage/presentation/programmes_screen.dart';
import '../../features/admin/presentation/admin_analytics_screen.dart';
import '../../features/admin/presentation/admin_audit_screen.dart';
import '../../features/admin/presentation/admin_content_screen.dart';
import '../../features/admin/presentation/admin_instruments_screen.dart';
import '../../features/admin/presentation/admin_overview_screen.dart';
import '../../features/admin/presentation/admin_payments_screen.dart';
import '../../features/admin/presentation/admin_professionals_screen.dart';
import '../../features/admin/presentation/admin_safety_screen.dart';
import '../../features/admin/presentation/admin_settings_screen.dart';
import '../../features/admin/presentation/admin_subscriptions_screen.dart';
import '../../features/admin/presentation/admin_users_screen.dart';
import '../../features/admin/presentation/admin_wellness_screen.dart';
import '../../features/assessment/presentation/assess_centre_screen.dart';
import '../../features/assessment/presentation/assess_history_screen.dart';
import '../../features/assessment/presentation/instrument_intro_screen.dart';
import '../../features/assessment/presentation/questionnaire_screen.dart';
import '../../features/assessment/presentation/result_screen.dart';
import '../../features/assessment/presentation/pathway_screen.dart';
import '../../features/assessment/presentation/run_report_screen.dart';
import '../../features/assessment/presentation/run_screen.dart';
import '../../features/capture/presentation/capture_review_screen.dart';
import '../../features/capture/presentation/capture_run_screen.dart';
import '../../features/capture/presentation/capture_screen.dart';
import '../../features/care/presentation/appointment_detail_screen.dart';
import '../../features/care/presentation/appointments_screen.dart';
import '../../features/care/presentation/booking_screen.dart';
import '../../features/care/presentation/care_plan_screen.dart';
import '../../features/care/presentation/consultation_screen.dart';
import '../../features/care/presentation/feedback_screen.dart';
import '../../features/care/presentation/find_professional_screen.dart';
import '../../features/care/presentation/professional_profile_screen.dart';
import '../../features/companion/presentation/companion_screen.dart';
import '../../features/companion/presentation/conversation_history_screen.dart';
import '../../features/companion/presentation/voice_screen.dart';
import '../../features/home/presentation/check_in_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/home/presentation/notifications_screen.dart';
import '../../features/insights/presentation/insight_detail_screen.dart';
import '../../features/insights/presentation/insights_screen.dart';
import '../../features/insights/presentation/report_screen.dart';
import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/onboarding/presentation/setup_screen.dart';
import '../../features/onboarding/presentation/sign_in_screen.dart';
import '../../features/onboarding/presentation/splash_screen.dart';
import '../../features/onboarding/presentation/welcome_screen.dart';
import '../../features/professional/presentation/pro_appointments_screen.dart';
import '../../features/professional/presentation/pro_assessments_screen.dart';
import '../../features/professional/presentation/pro_availability_screen.dart';
import '../../features/professional/presentation/pro_care_plans_screen.dart';
import '../../features/professional/presentation/pro_client_profile_screen.dart';
import '../../features/professional/presentation/pro_clients_screen.dart';
import '../../features/professional/presentation/pro_insights_screen.dart';
import '../../features/professional/presentation/pro_messages_screen.dart';
import '../../features/professional/presentation/pro_notes_screen.dart';
import '../../features/professional/presentation/pro_overview_screen.dart';
import '../../features/professional/presentation/pro_reports_screen.dart';
import '../../features/professional/presentation/pro_session_screen.dart';
import '../../features/professional/presentation/pro_settings_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/profile/presentation/resources_screen.dart';
import '../../features/profile/presentation/settings_screen.dart';
import '../../features/profile/presentation/shared/settings_sections.dart';
import '../../features/safety/presentation/crisis_screen.dart';
import '../../features/wellness/presentation/activity_detail_screen.dart';
import '../../features/wellness/presentation/breathing_screen.dart';
import '../../features/wellness/presentation/breathing_session_screen.dart';
import '../../features/wellness/presentation/explore_screen.dart';
import '../../features/wellness/presentation/library_screen.dart';
import '../../features/wellness/presentation/player_screen.dart';
import '../../features/wellness/presentation/routine_screen.dart';
import '../../features/wellness/presentation/session_done_screen.dart';
import '../../features/wellness/presentation/sleep_screen.dart';
import '../shells/consumer_shell.dart';
import '../shells/workspace_shell.dart';
import '../../core/responsive/breakpoints.dart';
import 'routes.dart';

final _rootKey = GlobalKey<NavigatorState>(debugLabel: 'root');
final _consumerKey = GlobalKey<NavigatorState>(debugLabel: 'consumer');
final _proKey = GlobalKey<NavigatorState>(debugLabel: 'pro');
final _adminKey = GlobalKey<NavigatorState>(debugLabel: 'admin');

/// Fade-only page for tab switches inside a shell: no slide between peers.
Page<void> _tab(GoRouterState s, Widget child, {LocalKey? key}) =>
    CustomTransitionPage<void>(
      key: key ?? s.pageKey,
      child: child,
      transitionDuration: const Duration(milliseconds: 200),
      transitionsBuilder: (context, a, b, child) =>
          FadeTransition(opacity: a, child: child),
    );

GoRoute _r(
  String path,
  Widget Function(GoRouterState s) b, {
  bool tab = false,
}) => GoRoute(
  path: path,
  pageBuilder: tab ? (c, s) => _tab(s, b(s)) : null,
  builder: tab ? null : (c, s) => b(s),
);

/// Settings and its sections. On wide layouts every section shares one page
/// key, so switching sections updates the page in place (the side list stays
/// put, only the detail pane changes) instead of cross-fading two full pages.
/// Pushed copies (e.g. Subscription from a billing prompt) keep go_router's
/// unique key; phones push a separate detail page per section as before.
GoRoute _settings(String path, SettingsSection? section) => GoRoute(
  path: path,
  pageBuilder: (context, s) {
    final child = SettingsScreen(section: section);
    final wide =
        MfBreakpoints.of(MediaQuery.sizeOf(context).width) != MfSize.phone &&
        MediaQuery.sizeOf(context).width >= 560;
    final navigated = s.pageKey.value.startsWith('/');
    if (wide && navigated) {
      return _tab(s, child, key: const ValueKey<String>('settings-wide'));
    }
    return section == null
        ? _tab(s, child)
        : MaterialPage<void>(key: s.pageKey, child: child);
  },
);

String _p(GoRouterState s, String name) => s.pathParameters[name]!;

/// Routes anyone can open: entry, sign-in and crisis help.
const _public = {
  Routes.splash,
  Routes.welcome,
  Routes.signIn,
  Routes.proSignIn,
  Routes.adminSignIn,
  Routes.onboarding,
  Routes.crisis,
};

/// Signed-out people go to Welcome; each role stays in its own area. The
/// API enforces the same rules — this only keeps navigation sensible.
/// Paused features show a calm message instead of the screen. History
/// (conversation list, appointments) stays reachable.
Widget _gate(Feature f, Widget child) => FeatureGate(feature: f, child: child);

String? _guard(SessionState session, GoRouterState state) {
  final loc = state.matchedLocation;
  if (_public.contains(loc)) return null;
  if (!session.signedIn) {
    // e.g. "Book a session" on the public site: continue there after sign-in.
    ReturnTo.remember(state.uri.toString());
    return Routes.welcome;
  }
  final home = switch (session.role) {
    AppRole.professional => Routes.pro,
    AppRole.admin => Routes.admin,
    AppRole.consumer => Routes.home,
  };
  final inPro = loc == Routes.pro || loc.startsWith('/pro/');
  final inAdmin = loc == Routes.admin || loc.startsWith('/admin/');
  final allowed = switch (session.role) {
    AppRole.professional => inPro,
    AppRole.admin => inAdmin,
    AppRole.consumer => !inPro && !inAdmin,
  };
  if (!allowed) return home;
  if (session.role == AppRole.consumer && !session.onboarded) {
    return Routes.onboarding;
  }
  return null;
}

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier(0);
  ref.listen(sessionProvider, (_, _) => refresh.value++);
  ref.onDispose(refresh.dispose);
  return GoRouter(
    navigatorKey: _rootKey,
    initialLocation: Routes.splash,
    debugLogDiagnostics: false,
    refreshListenable: refresh,
    redirect: (context, state) => _guard(ref.read(sessionProvider), state),
    errorBuilder: (context, state) => const NotFoundScreen(),
    routes: [
      // ── Entry ───────────────────────────────────────────────────────────
      _r(Routes.splash, (s) => const SplashScreen()),
      _r(Routes.welcome, (s) => const WelcomeScreen()),
      _r(Routes.signIn, (s) => const SignInScreen()),
      _r(Routes.proSignIn, (s) => const SignInScreen(role: 'professional')),
      _r(Routes.adminSignIn, (s) => const SignInScreen(role: 'admin')),
      _r(Routes.onboarding, (s) => const OnboardingScreen()),
      _r('/setup/:part', (s) => SetupScreen(part: _p(s, 'part'))),

      // ── Immersive (full window on every size) ───────────────────────────
      _r('/session/:id', (s) => PlayerScreen(id: _p(s, 'id'))),
      _r('/session/:id/done', (s) => SessionDoneScreen(id: _p(s, 'id'))),
      _r('/breathe/:id', (s) => BreathingSessionScreen(id: _p(s, 'id'))),
      _r('/consultation/:id', (s) => ConsultationScreen(id: _p(s, 'id'))),
      _r('/pro/session/:id', (s) => ProSessionScreen(id: _p(s, 'id'))),
      _r(Routes.crisis, (s) => const CrisisScreen()),

      // ── Consumer shell ──────────────────────────────────────────────────
      ShellRoute(
        navigatorKey: _consumerKey,
        builder: (context, state, child) =>
            ConsumerShell(location: state.uri.path, child: child),
        routes: [
          _r(Routes.home, (s) => const HomeScreen(), tab: true),
          _r(Routes.checkIn, (s) => const CheckInScreen()),
          _r(Routes.notifications, (s) => const NotificationsScreen()),

          _r(Routes.explore, (s) => const ExploreScreen(), tab: true),
          _r(Routes.routine, (s) => const RoutineScreen(), tab: true),
          _r(
            Routes.library,
            (s) => LibraryScreen(category: s.uri.queryParameters['cat']),
            tab: true,
          ),
          _r(Routes.breathing, (s) => const BreathingScreen(), tab: true),
          _r(Routes.sleep, (s) => const SleepScreen(), tab: true),
          _r(
            '/explore/activity/:id',
            (s) => ActivityDetailScreen(id: _p(s, 'id')),
          ),
          _r(Routes.programmes, (s) => const ProgrammesScreen(), tab: true),
          _r(
            '/explore/programmes/:id',
            (s) => ProgrammeScreen(id: _p(s, 'id')),
          ),

          _r(Routes.assess, (s) => const AssessCentreScreen(), tab: true),
          _r(Routes.assessHistory, (s) => const AssessHistoryScreen()),
          _r('/assess/pathways/:id', (s) => PathwayScreen(id: _p(s, 'id'))),
          _r('/assess/runs/:id', (s) => RunScreen(id: _p(s, 'id'))),
          _r(
            '/assess/runs/:id/report',
            (s) => RunReportScreen(id: _p(s, 'id')),
          ),
          _r('/assess/:id', (s) => InstrumentIntroScreen(id: _p(s, 'id'))),
          _r('/assess/:id/run', (s) => QuestionnaireScreen(id: _p(s, 'id'))),
          _r('/assess/:id/result', (s) => ResultScreen(id: _p(s, 'id'))),

          _r(
            Routes.companion,
            (s) => _gate(Feature.companion, const CompanionScreen()),
            tab: true,
          ),
          _r(
            Routes.companionVoice,
            (s) => _gate(Feature.companion, const VoiceScreen()),
          ),
          _r(Routes.companionHistory, (s) => const ConversationHistoryScreen()),
          _r(
            Routes.capture,
            (s) => _gate(Feature.capture, const CaptureScreen()),
          ),
          _r(
            Routes.captureRun,
            (s) => _gate(Feature.capture, const CaptureRunScreen()),
          ),
          _r(
            Routes.captureReview,
            (s) => _gate(Feature.capture, const CaptureReviewScreen()),
          ),

          _r(Routes.insights, (s) => const InsightsScreen(), tab: true),
          _r(Routes.report, (s) => const ReportScreen()),
          _r(
            '/insights/:metric',
            (s) => InsightDetailScreen(metric: _p(s, 'metric')),
          ),

          _r(Routes.care, (s) => const FindProfessionalScreen(), tab: true),
          _r(
            '/care/pro/:id',
            (s) => ProfessionalProfileScreen(id: _p(s, 'id')),
          ),
          _r(
            '/care/pro/:id/book',
            (s) => _gate(Feature.booking, BookingScreen(id: _p(s, 'id'))),
          ),
          _r(Routes.appointments, (s) => const AppointmentsScreen(), tab: true),
          _r(
            '/appointments/:id',
            (s) => AppointmentDetailScreen(id: _p(s, 'id')),
          ),
          _r(
            '/appointments/:id/feedback',
            (s) => FeedbackScreen(id: _p(s, 'id')),
          ),
          _r(Routes.carePlan, (s) => const CarePlanScreen()),

          _r(Routes.resources, (s) => const ResourcesScreen(), tab: true),
          _r(Routes.profile, (s) => const ProfileScreen(), tab: true),
          _settings(Routes.settings, null),
          for (final section in SettingsSection.values)
            if (section.route != null) _settings(section.route!, section),
        ],
      ),

      // ── Professional workspace ──────────────────────────────────────────
      ShellRoute(
        navigatorKey: _proKey,
        builder: (context, state, child) => WorkspaceShell(
          role: AppRole.professional,
          location: state.uri.path,
          child: child,
        ),
        routes: [
          _r(Routes.pro, (s) => const ProOverviewScreen(), tab: true),
          _r(Routes.proClients, (s) => const ProClientsScreen(), tab: true),
          _r(
            '/pro/clients/:id',
            (s) => ProClientProfileScreen(id: _p(s, 'id')),
          ),
          _r(
            Routes.proAppointments,
            (s) => const ProAppointmentsScreen(),
            tab: true,
          ),
          _r(
            Routes.proAssessments,
            (s) => const ProAssessmentsScreen(),
            tab: true,
          ),
          _r(Routes.proInsights, (s) => const ProInsightsScreen(), tab: true),
          _r(Routes.proNotes, (s) => const ProNotesScreen(), tab: true),
          _r(Routes.proCarePlans, (s) => const ProCarePlansScreen(), tab: true),
          _r(Routes.proMessages, (s) => const ProMessagesScreen(), tab: true),
          _r(
            Routes.proAvailability,
            (s) => const ProAvailabilityScreen(),
            tab: true,
          ),
          _r(Routes.proReports, (s) => const ProReportsScreen(), tab: true),
          _r(Routes.proSettings, (s) => const ProSettingsScreen(), tab: true),
        ],
      ),

      // ── Administrator workspace ─────────────────────────────────────────
      ShellRoute(
        navigatorKey: _adminKey,
        builder: (context, state, child) => WorkspaceShell(
          role: AppRole.admin,
          location: state.uri.path,
          child: child,
        ),
        routes: [
          _r(Routes.admin, (s) => const AdminOverviewScreen(), tab: true),
          _r(Routes.adminUsers, (s) => const AdminUsersScreen(), tab: true),
          _r(
            Routes.adminProfessionals,
            (s) => const AdminProfessionalsScreen(),
            tab: true,
          ),
          _r(Routes.adminContent, (s) => const AdminContentScreen(), tab: true),
          _r(
            Routes.adminInstruments,
            (s) => const AdminInstrumentsScreen(),
            tab: true,
          ),
          _r(
            Routes.adminWellness,
            (s) => const AdminWellnessScreen(),
            tab: true,
          ),
          _r(Routes.adminSafety, (s) => const AdminSafetyScreen(), tab: true),
          _r(
            Routes.adminSubscriptions,
            (s) => const AdminSubscriptionsScreen(),
            tab: true,
          ),
          _r(
            Routes.adminPayments,
            (s) => const AdminPaymentsScreen(),
            tab: true,
          ),
          _r(
            Routes.adminAnalytics,
            (s) => const AdminAnalyticsScreen(),
            tab: true,
          ),
          _r(Routes.adminAudit, (s) => const AdminAuditScreen(), tab: true),
          _r(
            Routes.adminSettings,
            (s) => const AdminSettingsScreen(),
            tab: true,
          ),
        ],
      ),
    ],
  );
});
