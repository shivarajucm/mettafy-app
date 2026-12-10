import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/i18n/i18n.dart';

import '../widgets/mf_feedback.dart';

/// Opens the phone app with [number] ready to call. Where calling isn't
/// possible (most desktops), copies the number and says so instead, so the
/// person is never left without a way to reach help.
Future<void> dialNumber(
  BuildContext context,
  String number, {
  String? name,
}) async {
  HapticFeedback.mediumImpact();
  final uri = Uri(scheme: 'tel', path: number.replaceAll(' ', ''));
  var opened = false;
  try {
    opened = await launchUrl(uri);
  } catch (_) {
    opened = false;
  }
  if (opened || !context.mounted) return;
  await Clipboard.setData(ClipboardData(text: number));
  if (!context.mounted) return;
  showMfToast(
    context,
    name == null
        ? context.l10n.commonNumberCopied(number)
        : context.l10n.commonNamedNumberCopied(name, number),
    icon: Symbols.call,
  );
}
