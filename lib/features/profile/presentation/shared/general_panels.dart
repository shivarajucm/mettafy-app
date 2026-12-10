import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/session/app_session.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/preferences_repository.dart' show profilePrefsSyncProvider;
import '../../data/profile_repository.dart';
import 'account_sheets.dart';
import 'settings_widgets.dart';
import '../../../../shared/utils/site_links.dart';
import '../../../safety/data/crisis_line.dart';

/// ── Account ─────────────────────────────────────────────────────────────────
class AccountPanel extends ConsumerWidget {
  const AccountPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final session = ref.watch(sessionProvider);
    final p = ref.watch(profileProvider);
    ref.watch(profilePrefsSyncProvider);
    final sec = ref.watch(accountSecurityProvider);
    final devices = ref.watch(devicesProvider);
    void upd(AccountSecurity Function(AccountSecurity) f) =>
        ref.read(accountSecurityProvider.notifier).update(f);

    Widget detail(String label, String value) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 112,
            child: Text(
              label,
              style: context.type.bodySmall.copyWith(color: c.tx2),
            ),
          ),
          Expanded(child: Text(value, style: context.type.body.w5)),
        ],
      ),
    );

    return PanelColumn(
      children: [
        SettingsGroup(
          title: l.profYourDetails,
          trailing: MfButton.ghost(
            label: l.profEdit,
            icon: Symbols.edit,
            onPressed: () => showEditDetails(context),
          ),
          children: [
            detail(l.profDetailName, session.fullName),
            detail(l.profDetailEmail, p.email),
            detail(
              l.profDetailPhone,
              p.phone.isEmpty ? l.profNotAdded : p.phone,
            ),
            detail(
              l.profDetailAge,
              p.ageConfirmed ? l.profAgeConfirmed : l.profAgeNotConfirmed,
            ),
            if (p.memberSince != null)
              detail(l.profMemberSince, formatDate(p.memberSince!)),
          ],
        ),
        SettingsGroup(
          title: l.profSignInSecurity,
          children: [
            MfListRow(
              title: l.profChangePassword,
              icon: Symbols.password,
              onTap: () => showChangePassword(context),
            ),
            MfToggleRow(
              title: l.profTwoStep,
              description: sec.twoStep
                  ? l.profTwoStepOnBody
                  : l.profTwoStepOffBody,
              icon: Symbols.verified_user,
              value: sec.twoStep,
              onChanged: (v) {
                if (v) {
                  showTwoStepSetup(context);
                } else {
                  showMfToast(context, l.profTwoStepOffToast);
                }
              },
            ),
            MfToggleRow(
              title: l.profAppLock,
              description: l.profAppLockBody,
              icon: Symbols.lock_clock,
              value: sec.appLock,
              onChanged: (v) => upd((s) => s.copyWith(appLock: v)),
            ),
            MfToggleRow(
              title: l.profBlurPreview,
              description: l.profBlurPreviewBody,
              icon: Symbols.visibility_off,
              value: sec.blurPreview,
              onChanged: (v) => upd((s) => s.copyWith(blurPreview: v)),
            ),
          ],
        ),
        SettingsGroup(
          title: l.profSignedInDevices,
          children: [
            for (final d in devices)
              MfListRow(
                title: d.name,
                subtitle: d.detail,
                icon: d.icon,
                chevron: false,
                trailing: d.current
                    ? MfBadge(l.profThisDevice, tone: MfTone.ok)
                    : null,
              ),
          ],
        ),
        SettingsGroup(
          children: [
            MfListRow(
              title: l.profDeleteAccount,
              subtitle: l.profDeleteAccountSub,
              icon: Symbols.delete,
              danger: true,
              onTap: () => context.go(Routes.privacy),
            ),
          ],
        ),
      ],
    );
  }
}

/// ── Language ────────────────────────────────────────────────────────────────
class LanguagePanel extends StatelessWidget {
  const LanguagePanel({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return PanelColumn(
      gap: 8,
      children: [
        const MfLanguageList(),
        MfBanner(
          icon: Symbols.smart_toy,
          title: l.languageAiTitle,
          body: l.languageAiNote,
        ),
        MfBanner(
          icon: Symbols.info,
          title: l.languageCrisisTitle,
          body: l.languageCrisisBody(crisisLine),
        ),
      ],
    );
  }
}

/// ── Appearance ──────────────────────────────────────────────────────────────
class AppearancePanel extends ConsumerWidget {
  const AppearancePanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final mode = ref.watch(themeModeProvider);
    MfOption opt(ThemeMode m, String label, String desc, IconData icon) =>
        MfOption(
          label: label,
          description: desc,
          icon: icon,
          mark: MfOptionMark.radio,
          selected: mode == m,
          onTap: () => ref.read(themeModeProvider.notifier).set(m),
        );
    return PanelColumn(
      gap: 8,
      children: [
        opt(
          ThemeMode.light,
          l.profThemeLight,
          l.profThemeLightBody,
          Symbols.light_mode,
        ),
        opt(
          ThemeMode.dark,
          l.profThemeDark,
          l.profThemeDarkBody,
          Symbols.dark_mode,
        ),
        opt(
          ThemeMode.system,
          l.profThemeMatchDevice,
          l.profThemeMatchDeviceBody,
          Symbols.brightness_auto,
        ),
      ],
    );
  }
}

/// Compact light / dark / system switch for Profile.
class ThemeModeSwitch extends ConsumerWidget {
  const ThemeModeSwitch({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final mode = ref.watch(themeModeProvider);
    return Semantics(
      label: l.profAppearance,
      child: MfSegmented<ThemeMode>(
        items: const [ThemeMode.light, ThemeMode.dark, ThemeMode.system],
        value: mode,
        labelOf: (m) => switch (m) {
          ThemeMode.light => l.profThemeLight,
          ThemeMode.dark => l.profThemeDark,
          ThemeMode.system => l.profThemeSystem,
        },
        onChanged: (m) => ref.read(themeModeProvider.notifier).set(m),
      ),
    );
  }
}

/// ── Help and legal ──────────────────────────────────────────────────────────
class HelpLegalPanel extends StatelessWidget {
  const HelpLegalPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    void soon(String what) => showMfToast(context, l.profOpensHere(what));
    return PanelColumn(
      children: [
        MfCard(
          variant: MfCardVariant.soft,
          padding: const EdgeInsets.all(4),
          child: MfListRow(
            title: l.profHelpNow,
            subtitle: l.profHelpNowSubtitle,
            icon: Symbols.emergency,
            iconTone: MfTone.coral,
            padding: const EdgeInsets.all(12),
            onTap: () => context.push(Routes.crisis),
          ),
        ),
        SettingsGroup(
          title: l.profGroupSupport,
          children: [
            MfListRow(
              title: l.profGuidesAndQuestions,
              subtitle: l.profGuidesAndQuestionsSub,
              icon: Symbols.menu_book,
              onTap: () => context.go(Routes.resources),
            ),
            MfListRow(
              title: l.profContactSupport,
              subtitle: l.profContactSupportSub,
              icon: Symbols.mail,
              onTap: () => emailSupport(subject: l.profContactSupport),
            ),
            MfListRow(
              title: l.profReportProblem,
              icon: Symbols.bug_report,
              onTap: () => emailSupport(subject: l.profReportProblem),
            ),
          ],
        ),
        SettingsGroup(
          title: l.profLegal,
          children: [
            MfListRow(
              title: l.profTerms,
              icon: Symbols.description,
              onTap: () => openSitePage('/terms'),
            ),
            MfListRow(
              title: l.profPrivacyNotice,
              icon: Symbols.policy,
              onTap: () => openSitePage('/privacy'),
            ),
            MfListRow(
              title: l.profClinicalSafety,
              icon: Symbols.health_and_safety,
              onTap: () => soon(l.profClinicalSafety),
            ),
            MfListRow(
              title: l.profLicences,
              icon: Symbols.code,
              onTap: () => showLicensePage(
                context: context,
                applicationName: 'Mettafy',
                applicationLegalese: copyrightLine(),
              ),
            ),
          ],
        ),
        Text(
          '${l.profDisclaimer}\n${l.profVersion('1.0.0')}\n${copyrightLine()}',
          textAlign: TextAlign.center,
          style: context.type.caption.copyWith(color: c.tx3),
        ),
      ],
    );
  }
}
