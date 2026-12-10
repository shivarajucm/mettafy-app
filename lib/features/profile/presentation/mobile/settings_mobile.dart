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
import '../shared/general_panels.dart';
import '../shared/settings_sections.dart';
import '../shared/settings_widgets.dart';
import 'settings_detail_mobile.dart';

/// MOB / Settings — grouped list; each section opens its own page.
class SettingsMobile extends ConsumerWidget {
  const SettingsMobile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final session = ref.watch(sessionProvider);
    ref.watch(profilePrefsSyncProvider);
    final profile = ref.watch(profileProvider);
    final plan = ref.watch(planProvider);
    final lang = ref.watch(languageProvider);

    void open(SettingsSection s) {
      if (s.route != null) {
        context.go(s.route!);
      } else {
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => SettingsDetailMobile(section: s),
          ),
        );
      }
    }

    MfListRow row(SettingsSection s, {String? subtitle}) => MfListRow(
      title: s.label,
      subtitle: subtitle ?? s.subtitle,
      icon: s.icon,
      onTap: () => open(s),
    );

    return MfPhonePage(
      topBar: MfTopBar(
        title: l.profSettingsTitle,
        onBack: () =>
            context.canPop() ? context.pop() : context.go(Routes.profile),
      ),
      padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 32),
      children: [
        MfRise(
          child: MfCard(
            onTap: () => open(SettingsSection.account),
            semanticLabel: l.profAccountCardLabel(session.fullName),
            child: Row(
              children: [
                MfAvatar(session.initials, size: 52),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(session.fullName, style: context.type.section),
                      Text(
                        profile.email,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.type.bodySmall.copyWith(color: c.tx2),
                      ),
                    ],
                  ),
                ),
                MfIcon(Symbols.chevron_right, size: 20, color: c.tx3),
              ],
            ),
          ),
        ),
        MfRise(
          index: 1,
          child: SettingsGroup(
            title: l.profGroupAccount,
            children: [
              row(SettingsSection.account),
              row(
                SettingsSection.subscription,
                subtitle: plan == Plan.premium
                    ? l.profPlanProSubtitle
                    : l.profPlanFreeSubtitle,
              ),
            ],
          ),
        ),
        MfRise(
          index: 2,
          child: SettingsGroup(
            title: l.profGroupPrivacy,
            children: [
              row(SettingsSection.privacy),
              row(SettingsSection.consents),
            ],
          ),
        ),
        MfRise(
          index: 3,
          child: SettingsGroup(
            title: l.profGroupPreferences,
            children: [
              row(SettingsSection.notifications),
              row(SettingsSection.accessibility),
              row(SettingsSection.language, subtitle: lang.native),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        const MfIconTile(
                          Symbols.contrast,
                          size: MfTileSize.small,
                          tone: MfTone.neutral,
                        ),
                        const SizedBox(width: 12),
                        Text(l.profAppearance, style: context.type.cardTitle),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const ThemeModeSwitch(),
                  ],
                ),
              ),
            ],
          ),
        ),
        MfRise(
          index: 4,
          child: SettingsGroup(
            title: l.profGroupSupport,
            children: [
              row(SettingsSection.help),
              MfListRow(
                title: l.profHelpNow,
                subtitle: l.profHelpNowSubtitle,
                icon: Symbols.emergency,
                iconTone: MfTone.coral,
                onTap: () => context.push(Routes.crisis),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
