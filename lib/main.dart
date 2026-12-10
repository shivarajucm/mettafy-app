import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'app/app.dart';
import 'core/i18n/i18n.dart';
import 'core/session/app_session.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Fonts are bundled for production builds (assets/fonts); during the UI
  // phase google_fonts fetches and caches them.
  GoogleFonts.config.allowRuntimeFetching = true;
  // Month and day names for every app language (bundled, no network).
  await initializeDateFormatting();
  useLatinDigits();
  await LanguageController.restore();
  final container = ProviderContainer();
  // Signed in last time? Pick the session back up before the first frame.
  await container.read(sessionProvider.notifier).restore();
  runApp(
    UncontrolledProviderScope(container: container, child: const MettafyApp()),
  );
}
