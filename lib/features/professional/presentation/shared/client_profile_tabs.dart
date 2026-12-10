import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/pro_providers.dart';
import '../../domain/pro_models.dart';
import 'care_plan_editor.dart';
import 'client_profile_parts.dart';
import 'message_thread.dart';
import 'pro_format.dart';
import 'pro_ui.dart';

/// Body of one Client Profile tab. [wide] chooses two columns on the
/// Overview; [onTab] lets cards jump to another tab.
class ClientProfileTabBody extends StatelessWidget {
  const ClientProfileTabBody({
    super.key,
    required this.client,
    required this.tab,
    required this.onTab,
    this.wide = true,
  });

  final ProClient client;
  final int tab;
  final ValueChanged<int> onTab;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final body = switch (tab) {
      0 => _overview(),
      1 => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AssessmentHistoryCard(client: client, full: true),
          const SizedBox(height: 24),
          TimelineCard(client: client),
        ],
      ),
      2 => WellbeingTrends(client: client),
      3 => ProTwoColumn(
        main: [ClientNotesList(client: client)],
        side: [DiagnosisCard(client: client)],
      ),
      4 => CarePlanEditor(clientId: client.id),
      _ => _messages(context),
    };
    return KeyedSubtree(
      key: ValueKey(tab),
      child: MfRise(child: body),
    );
  }

  Widget _overview() {
    final main = <Widget>[
      if (client.consent.status != ConsentStatus.active)
        ConsentStateBanner(client: client),
      if (client.consent.shares(ShareScope.aiSummary) &&
          client.aiSummary != null)
        AiSummaryCard(client: client, onSources: () => onTab(1)),
      AssessmentHistoryCard(client: client),
      TimelineCard(client: client),
    ];
    final side = <Widget>[
      DiagnosisCard(client: client),
      CarePlanSummaryCard(client: client, onOpen: () => onTab(4)),
      MoodTrendCard(client: client),
      SharingCard(client: client),
      ReasonCard(client: client),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SourceLegend(),
        const SizedBox(height: 24),
        wide
            ? ProTwoColumn(main: main, side: side)
            : ProTwoColumn(main: main, side: side, breakpoint: 100000),
      ],
    );
  }

  Widget _messages(BuildContext context) {
    final h = MediaQuery.sizeOf(context).height;
    return MfCard(
      padding: EdgeInsets.zero,
      clip: true,
      child: SizedBox(
        height: (h * .7).clamp(420.0, 640.0),
        child: ProMessageThread(clientId: client.id),
      ),
    );
  }
}

/// "Your access to this record is logged" footnote.
class RecordAccessNote extends ConsumerWidget {
  const RecordAccessNote({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = ref.watch(proNowProvider);
    return PrivacyNote(
      'You can see this record because of an active care relationship. This visit was logged at ${ProFormat.time(now)} with the purpose “Consultation preparation”.',
      icon: Symbols.policy,
    );
  }
}

/// Client not found, or no authorised relationship.
class ClientNotFound extends StatelessWidget {
  const ClientNotFound({super.key, required this.onBack});
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: MfEmptyState(
          icon: Symbols.person_off,
          title: 'No record to show',
          body:
              'This client is not on your list. You only see people with an active or authorised care relationship with you.',
          action: 'Back to My Clients',
          onAction: onBack,
          tone: MfTone.neutral,
        ),
      ),
    ),
  );
}
