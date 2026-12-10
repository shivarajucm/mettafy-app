// Renders the desktop Home with sample data to a PNG for a visual check.
// Run: flutter test test/home/home_web_render_test.dart --dart-define=SHOT_DIR=<folder>
// Without SHOT_DIR the tests are skipped: google_fonts cannot load in tests,
// so this is a screenshot tool, not part of the normal suite. Font-loading
// errors reported after a shot are expected and harmless.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mettafy/core/api/api_client.dart';
import 'package:mettafy/core/api/api_providers.dart';
import 'package:mettafy/core/design_system/design_system.dart';
import 'package:mettafy/core/session/app_session.dart';
import 'package:mettafy/features/engage/data/engage_api.dart';
import 'package:mettafy/features/home/data/home_repository.dart';
import 'package:mettafy/features/home/presentation/web/home_web.dart';
import 'package:mettafy/features/profile/data/privacy_repository.dart';
import 'package:mettafy/features/wellness/data/routine_repository.dart';
import 'package:mettafy/features/wellness/data/wellness_catalog.dart';
import 'package:mettafy/l10n/gen/l10n.dart';
import 'package:mettafy/shared/models/models.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Session extends SessionNotifier {
  _Session(this.s);
  final SessionState s;
  @override
  SessionState build() => s;
}

class _Routine extends TodayRoutineNotifier {
  _Routine(this.items);
  final List<RoutineItem> items;
  @override
  List<RoutineItem> build() => items;
}

class _MoodNow extends TodayMoodNotifier {
  _MoodNow(this.m);
  final Mood? m;
  @override
  Mood? build() => m;
}

class _Consents extends ConsentsNotifier {
  @override
  Future<ConsentsState> build() async => const ConsentsState({}, []);
}

Activity _a(
  String id,
  String title,
  ActivityCategory cat,
  int min,
  MfArt art,
) => Activity(
  id: id,
  title: title,
  category: cat,
  minutes: min,
  art: art,
  icon: Symbols.spa,
  reason: 'Because evenings have felt heavy this week.',
);

final _breath = _a(
  'breathing-reset',
  'Breathing reset',
  ActivityCategory.breathing,
  3,
  MfArt.breath,
);
final _stretch = _a(
  'gentle-stretch',
  'Gentle stretch',
  ActivityCategory.yoga,
  5,
  MfArt.brand,
);
final _scan = _a(
  'body-scan-sleep',
  'Wind-down body scan',
  ActivityCategory.sleep,
  8,
  MfArt.sleep,
);
final _write = _a(
  'write-it-out',
  'Write it out',
  ActivityCategory.reflection,
  5,
  MfArt.meditation,
);

const _week = WeekOverview(
  checkIns: 3,
  days: 7,
  practiceMinutes: 20,
  averageSleep: '7 h 10 m',
  moodWeek: [3, null, 4, null, 2, null, 3],
  labels: ['Fri', 'Sat', 'Sun', 'Mon', 'Tue', 'Wed', 'Thu'],
);

Future<void> _loadFonts() async {
  // Real glyphs instead of test boxes: system fonts under the family
  // names google_fonts asks for. Missing files are fine.
  const regular = 'C:/Windows/Fonts/segoeui.ttf';
  const semibold = 'C:/Windows/Fonts/seguisb.ttf';
  const bold = 'C:/Windows/Fonts/segoeuib.ttf';
  final families = {
    for (final f in ['Inter', 'PlusJakartaSans', 'JetBrainsMono'])
      for (final (w, file) in [
        ('regular', regular),
        ('400', regular),
        ('500', semibold),
        ('600', semibold),
        ('700', bold),
        ('800', bold),
      ])
        '${f}_$w': file,
  };
  for (final e in families.entries) {
    final f = File(e.value);
    if (!f.existsSync()) continue;
    final loader = FontLoader(e.key)
      ..addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())));
    await loader.load();
  }
}

Future<void> _shoot(
  WidgetTester tester,
  String name,
  HomeLead lead,
  Mood? mood,
  EngageHome engage,
) async {
  tester.view.physicalSize = const Size(1440, 2600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final key = GlobalKey();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        apiClientProvider.overrideWithValue(
          ApiClient(
            client: MockClient(
              (_) async => http.Response('{"detail":"x"}', 404),
            ),
          ),
        ),
        sessionProvider.overrideWith(
          () => _Session(
            const SessionState(
              signedIn: true,
              onboarded: true,
              userId: 'u1',
              firstName: 'Maya',
              profile: {
                'setup': {
                  'parts': {'about': 'done'},
                },
              },
            ),
          ),
        ),
        homeSummaryProvider.overrideWith(
          (ref) async => HomeSummary(lead: lead, rule: '', week: _week),
        ),
        engageHomeProvider.overrideWith((ref) async => engage),
        todayRoutineProvider.overrideWith(
          () => _Routine([
            RoutineItem(activity: _breath, slot: RoutineSlot.morning),
            RoutineItem(
              activity: _stretch,
              slot: RoutineSlot.midday,
              done: true,
            ),
            RoutineItem(activity: _scan, slot: RoutineSlot.evening),
            RoutineItem(activity: _write, slot: RoutineSlot.evening),
          ]),
        ),
        wellnessCatalogProvider.overrideWithValue([
          _breath,
          _stretch,
          _scan,
          _write,
        ]),
        todayMoodProvider.overrideWith(() => _MoodNow(mood)),
        consentsProvider.overrideWith(_Consents.new),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: MfTheme.light(),
        localizationsDelegates: const [
          L10n.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: Scaffold(
          body: RepaintBoundary(key: key, child: const HomeWeb()),
        ),
      ),
    ),
  );
  for (var i = 0; i < 20; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
  expect(tester.takeException(), isNull);

  const dir = String.fromEnvironment('SHOT_DIR');
  await tester.runAsync(() async {
    final boundary =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage();
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    File('$dir/$name.png').writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

const _tomorrow = ProgrammeToday(
  programme: 'calm-mind-10',
  programmeTitle: 'Calm mind',
  day: 4,
  ofDays: 10,
  title: 'The 5-4-3-2-1 senses walk',
  intro: '',
  label: 'Day 4 of 10',
);
const _sky = CareSky(moments: 42, next: 50);
const _pattern = PatternProgress(days: 9, needed: 14, ready: false);
const _note = TomorrowNote();
const _follow = CompanionFollowUp(
  topic: 'Team review',
  text: 'Last time you talked about the team review. How did it go?',
);

const _skip = String.fromEnvironment('SHOT_DIR') == '';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    GoogleFonts.config.allowRuntimeFetching = false;
    await _loadFonts();
  });

  testWidgets('web home: result ready, milestone, first week', skip: _skip, (
    tester,
  ) async {
    await _shoot(
      tester,
      'web_attention',
      HomeLead.completed,
      Mood.okay,
      EngageHome(
        milestone: const MilestoneNote(
          key: 'checkins:1',
          title: 'Your first check-in',
          body: 'One honest minute with yourself. That counts.',
        ),
        welcome: const WelcomePath(
          day: 2,
          ofDays: 7,
          done: 2,
          total: 6,
          title: 'Your first week',
          note: 'Six small steps, in any order, at your pace.',
          steps: [
            WelcomeStep(
              key: 'checkin',
              title: 'Check in',
              detail: 'One minute.',
              done: true,
              route: '/check-in',
            ),
            WelcomeStep(
              key: 'breathe',
              title: 'Try a breathing reset',
              detail: 'Two minutes.',
              done: true,
              route: '/',
            ),
            WelcomeStep(
              key: 'wellbeing',
              title: 'Take the wellbeing check',
              detail: 'About five minutes.',
              done: false,
              route: '/',
            ),
            WelcomeStep(
              key: 'wind_down',
              title: 'Plan a wind-down',
              detail: 'For calmer nights.',
              done: false,
              route: '/',
            ),
            WelcomeStep(
              key: 'companion',
              title: 'Talk to your companion',
              detail: 'Whatever is on your mind.',
              done: false,
              route: '/',
            ),
            WelcomeStep(
              key: 'explore',
              title: 'Explore three practices',
              detail: 'Find what suits you.',
              done: false,
              route: '/',
            ),
          ],
        ),
        companion: _follow,
        sky: _sky,
        pattern: _pattern,
        note: _note,
        tomorrow: _tomorrow,
      ),
    );
  });

  testWidgets('web home: returning, nothing pending', skip: _skip, (
    tester,
  ) async {
    await _shoot(
      tester,
      'web_returning',
      HomeLead.returning,
      null,
      const EngageHome(
        companion: _follow,
        sky: _sky,
        pattern: _pattern,
        note: _note,
        tomorrow: _tomorrow,
      ),
    );
  });
}
