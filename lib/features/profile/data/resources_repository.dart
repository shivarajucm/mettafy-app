import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../core/design_system/design_system.dart';
import '../../../core/i18n/i18n.dart';
import '../../safety/data/safety_repository.dart' show crisisContactsProvider;

enum ResourceTopic {
  all,
  sleep,
  stress,
  mood,
  care,
  privacy;

  String get label => switch (this) {
    ResourceTopic.all => l10n.profTopicAll,
    ResourceTopic.sleep => l10n.profTopicSleep,
    ResourceTopic.stress => l10n.profTopicStress,
    ResourceTopic.mood => l10n.profTopicMood,
    ResourceTopic.care => l10n.profTopicCare,
    ResourceTopic.privacy => l10n.profTopicPrivacy,
  };
}

@immutable
class Guide {
  const Guide({
    required this.title,
    required this.summary,
    required this.minutes,
    required this.topic,
    required this.art,
    required this.icon,
    required this.body,
  });

  final String title;
  final String summary;
  final int minutes;
  final ResourceTopic topic;
  final MfArt art;
  final IconData icon;
  final List<String> body;
}

final guidesProvider = Provider<List<Guide>>((ref) {
  ref.watch(languageProvider);
  final l = l10n;
  return [
    Guide(
      title: l.profGuideSleepTitle,
      summary: l.profGuideSleepSummary,
      minutes: 5,
      topic: ResourceTopic.sleep,
      art: MfArt.sleep,
      icon: Symbols.bedtime,
      body: [
        l.profGuideSleepBody1,
        l.profGuideSleepBody2,
        l.profGuideSleepBody3,
      ],
    ),
    Guide(
      title: l.profGuideStressTitle,
      summary: l.profGuideStressSummary,
      minutes: 6,
      topic: ResourceTopic.stress,
      art: MfArt.breath,
      icon: Symbols.speed,
      body: [l.profGuideStressBody1, l.profGuideStressBody2],
    ),
    Guide(
      title: l.profGuideLowTitle,
      summary: l.profGuideLowSummary,
      minutes: 4,
      topic: ResourceTopic.mood,
      art: MfArt.meditation,
      icon: Symbols.mood,
      body: [l.profGuideLowBody1, l.profGuideLowBody2],
    ),
    Guide(
      title: l.profGuideChooseTitle,
      summary: l.profGuideChooseSummary,
      minutes: 7,
      topic: ResourceTopic.care,
      art: MfArt.brand,
      icon: Symbols.person_search,
      body: [l.profGuideChooseBody1, l.profGuideChooseBody2],
    ),
    Guide(
      title: l.profGuideScreeningTitle,
      summary: l.profGuideScreeningSummary,
      minutes: 3,
      topic: ResourceTopic.care,
      art: MfArt.ai,
      icon: Symbols.assignment,
      body: [l.profGuideScreeningBody1, l.profGuideScreeningBody2],
    ),
    Guide(
      title: l.profGuideDataTitle,
      summary: l.profGuideDataSummary,
      minutes: 4,
      topic: ResourceTopic.privacy,
      art: MfArt.brand,
      icon: Symbols.lock,
      body: [l.profGuideDataBody1, l.profGuideDataBody2],
    ),
  ];
});

@immutable
class CrisisResource {
  const CrisisResource(this.name, this.number, this.detail, this.icon);
  final String name;
  final String number;
  final String detail;
  final IconData icon;
}

/// The same contacts as Help now (server list, cached, bundled fallback).
final crisisResourcesProvider = Provider<List<CrisisResource>>(
  (ref) => [
    for (final c in ref.watch(crisisContactsProvider))
      CrisisResource(c.name, c.number, c.detail, c.icon),
  ],
);

@immutable
class Faq {
  const Faq(this.q, this.a);
  final String q;
  final String a;
}

final faqsProvider = Provider<List<Faq>>((ref) {
  ref.watch(languageProvider);
  final l = l10n;
  return [
    Faq(l.profFaqTherapyQ, l.profFaqTherapyA),
    Faq(l.profFaqClinicianQ, l.profFaqClinicianA),
    Faq(l.profFaqWatchQ, l.profFaqWatchA),
    Faq(l.profFaqResultsQ, l.profFaqResultsA),
    Faq(l.profFaqCrisisQ, l.profFaqCrisisA),
    Faq(l.profFaqDeleteQ, l.profFaqDeleteA),
  ];
});

/// Topic + search text on the Resources page.
@immutable
class ResourceFilter {
  const ResourceFilter({this.topic = ResourceTopic.all, this.query = ''});
  final ResourceTopic topic;
  final String query;
}

class ResourceFilterNotifier extends Notifier<ResourceFilter> {
  @override
  ResourceFilter build() => const ResourceFilter();
  void setTopic(ResourceTopic t) =>
      state = ResourceFilter(topic: t, query: state.query);
  void setQuery(String q) =>
      state = ResourceFilter(topic: state.topic, query: q);
  void clear() => state = const ResourceFilter();
}

final resourceFilterProvider =
    NotifierProvider<ResourceFilterNotifier, ResourceFilter>(
      ResourceFilterNotifier.new,
    );

/// Guides after the topic and search filters.
final filteredGuidesProvider = Provider<List<Guide>>((ref) {
  final f = ref.watch(resourceFilterProvider);
  final q = f.query.trim().toLowerCase();
  return [
    for (final g in ref.watch(guidesProvider))
      if ((f.topic == ResourceTopic.all || g.topic == f.topic) &&
          (q.isEmpty ||
              g.title.toLowerCase().contains(q) ||
              g.summary.toLowerCase().contains(q)))
        g,
  ];
});
