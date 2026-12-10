import 'package:flutter/widgets.dart';

import 'web/admin_analytics_web.dart';

/// Route `/admin/analytics`. The administrator workspace is desktop-first; the web
/// layout reflows down to phone widths (tables become stacked rows).
class AdminAnalyticsScreen extends StatelessWidget {
  const AdminAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) => const AdminAnalyticsWeb();
}
