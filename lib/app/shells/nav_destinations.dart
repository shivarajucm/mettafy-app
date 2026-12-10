import 'package:flutter/widgets.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/i18n/i18n.dart';
import '../router/routes.dart';

@immutable
class NavDestination {
  const NavDestination(this.icon, this.label, this.route, {this.match});

  final IconData icon;
  final String label;
  final String route;

  /// Extra route prefixes that also light this item up.
  final List<String>? match;

  bool isActive(String location) {
    if (location == route) return true;
    final prefixes = [route, ...?match];
    return prefixes.any((p) => p != '/' && location.startsWith('$p/')) ||
        (match?.contains(location) ?? false);
  }
}

/// Consumer · phone: five tabs. The companion orb floats above the bar.
List<NavDestination> get consumerTabs => [
  NavDestination(
    Symbols.home,
    l10n.shellNavHome,
    Routes.home,
    match: [Routes.checkIn, Routes.notifications],
  ),
  NavDestination(Symbols.explore, l10n.shellNavExplore, Routes.explore),
  NavDestination(Symbols.assignment, l10n.shellNavAssess, Routes.assess),
  NavDestination(Symbols.insights, l10n.shellNavInsights, Routes.insights),
  NavDestination(
    Symbols.person,
    l10n.shellNavProfile,
    Routes.profile,
    match: [
      Routes.settings,
      Routes.care,
      Routes.appointments,
      Routes.resources,
      Routes.carePlan,
    ],
  ),
];

/// Consumer · web and desktop: same routes, unfolded.
List<NavDestination> get consumerSidebar => [
  NavDestination(
    Symbols.home,
    l10n.shellNavHome,
    Routes.home,
    match: [Routes.checkIn, Routes.notifications],
  ),
  NavDestination(Symbols.spa, l10n.shellNavMyWellness, Routes.explore),
  NavDestination(Symbols.assignment, l10n.shellNavAssessments, Routes.assess),
  NavDestination(
    Symbols.blur_on,
    l10n.shellNavAiCompanion,
    Routes.companion,
    match: [Routes.capture],
  ),
  NavDestination(Symbols.checklist, l10n.shellNavDailyRoutine, Routes.routine),
  NavDestination(
    Symbols.self_improvement,
    l10n.shellNavYogaMeditation,
    Routes.library,
  ),
  NavDestination(Symbols.air, l10n.shellNavBreathing, Routes.breathing),
  NavDestination(Symbols.bedtime, l10n.shellNavSleepStress, Routes.sleep),
  NavDestination(
    Symbols.insights,
    l10n.shellNavProgressInsights,
    Routes.insights,
  ),
  NavDestination(
    Symbols.person_search,
    l10n.shellNavFindProfessional,
    Routes.care,
  ),
  NavDestination(
    Symbols.calendar_month,
    l10n.shellNavAppointments,
    Routes.appointments,
    match: [Routes.carePlan],
  ),
  NavDestination(Symbols.menu_book, l10n.shellNavResources, Routes.resources),
  NavDestination(
    Symbols.settings,
    l10n.shellNavSettings,
    Routes.settings,
    match: [Routes.profile],
  ),
];

/// Professional workspace (desktop and tablet).
List<NavDestination> get professionalNav => [
  NavDestination(Symbols.dashboard, l10n.shellNavOverview, Routes.pro),
  NavDestination(Symbols.group, l10n.shellNavMyClients, Routes.proClients),
  NavDestination(
    Symbols.calendar_month,
    l10n.shellNavAppointments,
    Routes.proAppointments,
  ),
  NavDestination(
    Symbols.assignment,
    l10n.shellNavAssessments,
    Routes.proAssessments,
  ),
  NavDestination(
    Symbols.monitoring,
    l10n.shellNavClientInsights,
    Routes.proInsights,
  ),
  NavDestination(
    Symbols.clinical_notes,
    l10n.shellNavClinicalNotes,
    Routes.proNotes,
  ),
  NavDestination(
    Symbols.fact_check,
    l10n.shellNavCarePlans,
    Routes.proCarePlans,
  ),
  NavDestination(Symbols.chat, l10n.shellNavMessages, Routes.proMessages),
  NavDestination(
    Symbols.event_available,
    l10n.shellNavAvailability,
    Routes.proAvailability,
  ),
  NavDestination(Symbols.summarize, l10n.shellNavReports, Routes.proReports),
  NavDestination(Symbols.settings, l10n.shellNavSettings, Routes.proSettings),
];

/// Administrator workspace (desktop).
List<NavDestination> get adminNav => [
  NavDestination(Symbols.dashboard, l10n.shellNavOverview, Routes.admin),
  NavDestination(Symbols.group, l10n.shellNavUsers, Routes.adminUsers),
  NavDestination(
    Symbols.badge,
    l10n.shellNavProfessionals,
    Routes.adminProfessionals,
  ),
  NavDestination(
    Symbols.article,
    l10n.shellNavClinicalContent,
    Routes.adminContent,
  ),
  NavDestination(
    Symbols.quiz,
    l10n.shellNavAssessmentInstruments,
    Routes.adminInstruments,
  ),
  NavDestination(
    Symbols.video_library,
    l10n.shellNavWellnessLibrary,
    Routes.adminWellness,
  ),
  NavDestination(
    Symbols.health_and_safety,
    l10n.shellNavSafetyEvents,
    Routes.adminSafety,
  ),
  NavDestination(
    Symbols.card_membership,
    l10n.shellNavSubscriptions,
    Routes.adminSubscriptions,
  ),
  NavDestination(Symbols.payments, l10n.shellNavPayments, Routes.adminPayments),
  NavDestination(
    Symbols.analytics,
    l10n.shellNavAnalytics,
    Routes.adminAnalytics,
  ),
  NavDestination(Symbols.history, l10n.shellNavAuditLogs, Routes.adminAudit),
  NavDestination(Symbols.settings, l10n.shellNavSettings, Routes.adminSettings),
];

/// Consumer routes that run full-screen on phones (no bottom bar, no orb):
/// guided flows where the bar would be a distraction or an exit risk.
const phoneFlowPrefixes = [
  '/assess/', // instrument intro, questionnaire, result
  Routes.companion,
  Routes.capture,
  Routes.checkIn,
  '/care/pro/',
  '/appointments/',
  '/explore/activity/',
  Routes.notifications,
  Routes.settings,
  Routes.carePlan,
  Routes.report,
];

bool isPhoneFlow(String location) {
  if (location == Routes.assessHistory) return true;
  return phoneFlowPrefixes.any(
    (p) => location == p || location.startsWith(p.endsWith('/') ? p : '$p/'),
  );
}
