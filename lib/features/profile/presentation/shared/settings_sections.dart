import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/i18n/i18n.dart';
import 'accessibility_panel.dart';
import 'consents_panel.dart';
import 'general_panels.dart';
import 'notifications_panel.dart';
import 'privacy_panel.dart';
import 'subscription_panel.dart';

/// Consumer settings structure (IA · Settings).
enum SettingsSection {
  account(Symbols.person, null),
  notifications(Symbols.notifications, Routes.notificationSettings),
  privacy(Symbols.shield_person, Routes.privacy),
  consents(Symbols.fact_check, Routes.consents),
  accessibility(Symbols.accessibility_new, Routes.accessibility),
  subscription(Symbols.card_membership, Routes.subscription),
  language(Symbols.translate, null),
  appearance(Symbols.contrast, null),
  help(Symbols.help, null);

  const SettingsSection(this.icon, this.route);
  final IconData icon;

  /// Own route, or null when the section lives on `/settings` itself.
  final String? route;

  String get label => switch (this) {
    account => l10n.profSecAccount,
    notifications => l10n.profSecNotifications,
    privacy => l10n.profSecPrivacy,
    consents => l10n.profSecConsents,
    accessibility => l10n.profSecAccessibility,
    subscription => l10n.profSecSubscription,
    language => l10n.profSecLanguage,
    appearance => l10n.profSecAppearance,
    help => l10n.profSecHelp,
  };

  String get subtitle => switch (this) {
    account => l10n.profSecAccountSub,
    notifications => l10n.profSecNotificationsSub,
    privacy => l10n.profSecPrivacySub,
    consents => l10n.profSecConsentsSub,
    accessibility => l10n.profSecAccessibilitySub,
    subscription => l10n.profSecSubscriptionSub,
    language => l10n.profSecLanguageSub,
    appearance => l10n.profSecAppearanceSub,
    help => l10n.profSecHelpSub,
  };

  /// A sentence under the section title on wide screens.
  String get intro => switch (this) {
    account => l10n.profSecAccountIntro,
    notifications => l10n.profSecNotificationsIntro,
    privacy => l10n.profSecPrivacyIntro,
    consents => l10n.profSecConsentsIntro,
    accessibility => l10n.profSecAccessibilityIntro,
    subscription => l10n.profSecSubscriptionIntro,
    language => l10n.profSecLanguageIntro,
    appearance => l10n.profSecAppearanceIntro,
    help => l10n.profSecHelpIntro,
  };
}

/// Which section the wide settings layout shows on `/settings`.
class SettingsSectionNotifier extends Notifier<SettingsSection> {
  @override
  SettingsSection build() => SettingsSection.account;
  void set(SettingsSection s) => state = s;
}

final settingsSectionProvider =
    NotifierProvider<SettingsSectionNotifier, SettingsSection>(
      SettingsSectionNotifier.new,
    );

/// The body of a section, used by the phone detail page and the wide pane.
Widget settingsPanelFor(SettingsSection s) => switch (s) {
  SettingsSection.account => const AccountPanel(),
  SettingsSection.notifications => const NotificationsPanel(),
  SettingsSection.privacy => const PrivacyPanel(),
  SettingsSection.consents => const ConsentsPanel(),
  SettingsSection.accessibility => const AccessibilityPanel(),
  SettingsSection.subscription => const SubscriptionPanel(),
  SettingsSection.language => const LanguagePanel(),
  SettingsSection.appearance => const AppearancePanel(),
  SettingsSection.help => const HelpLegalPanel(),
};
