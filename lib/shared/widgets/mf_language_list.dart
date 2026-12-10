import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/design_system/design_system.dart';
import '../../core/i18n/i18n.dart';
import 'mf_feedback.dart';
import 'mf_selection.dart';

/// Every language the app is offered in, grouped (Indian, then other), each
/// named in its own script. Choosing one switches the app at once and saves
/// it (device, and account when signed in). Used by onboarding and Settings.
class MfLanguageList extends ConsumerWidget {
  const MfLanguageList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(languageProvider);
    Widget group(String title, List<AppLanguage> langs) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
          child: Semantics(
            header: true,
            child: Text(
              title.toUpperCase(),
              style: context.type.eyebrow.copyWith(color: context.mf.tx2),
            ),
          ),
        ),
        for (final l in langs) ...[
          MfOption(
            label: l.native,
            // The English name helps anyone helping someone else choose.
            description: l.native == l.englishName ? null : l.englishName,
            icon: Symbols.translate,
            mark: MfOptionMark.radio,
            selected: l == current,
            onTap: () async {
              try {
                await ref.read(languageProvider.notifier).set(l);
              } catch (_) {
                if (context.mounted) {
                  showMfToast(context, l10n.languageSaveFailed);
                }
              }
            },
          ),
          const SizedBox(height: 8),
        ],
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        group(context.l10n.languageIndianGroup, AppLanguage.indian),
        const SizedBox(height: 12),
        group(context.l10n.languageGlobalGroup, AppLanguage.global),
      ],
    );
  }
}
