import 'package:flutter/material.dart';

import '../../../core/responsive/responsive_layout.dart';
import 'mobile/activity_detail_mobile.dart';
import 'web/activity_detail_web.dart';

/// Route `/explore/activity/:id` · why suggested, steps, alternatives,
/// stop instructions, reviewer, start.
class ActivityDetailScreen extends StatelessWidget {
  const ActivityDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) => ResponsiveLayout(
    mobile: (_) => ActivityDetailMobile(id: id),
    web: (_) => ActivityDetailWeb(id: id),
  );
}
