import 'package:url_launcher/url_launcher.dart';

/// The public website (privacy policy, terms...). Production default; local
/// builds pass `--dart-define=SITE_URL=http://localhost:8765`.
const siteUrl = String.fromEnvironment(
  'SITE_URL',
  defaultValue: 'https://mettafy.in',
);

/// Who owns Mettafy, for copyright lines.
const copyrightHolder = 'Kanqor Technologies';

String copyrightLine([DateTime? now]) =>
    '© ${(now ?? DateTime.now()).year} $copyrightHolder';

/// Opens a page of the public website, e.g. `/privacy`, in a new tab or the
/// browser, so the app stays where it was.
Future<bool> openSitePage(String path) =>
    launchUrl(Uri.parse('$siteUrl$path'), webOnlyWindowName: '_blank');

/// Support address shown on the website and used by "Contact support".
const supportEmail = String.fromEnvironment(
  'SUPPORT_EMAIL',
  defaultValue: 'hello@mettafy.in',
);

/// Opens the person's email app addressed to support.
Future<bool> emailSupport({String? subject}) => launchUrl(
  Uri(
    scheme: 'mailto',
    path: supportEmail,
    query: subject == null ? null : 'subject=${Uri.encodeComponent(subject)}',
  ),
);
