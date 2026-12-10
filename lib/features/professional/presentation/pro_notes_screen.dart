import 'package:flutter/material.dart';

import 'web/pro_notes_web.dart';

/// Route /pro/notes · encounter notes editor with sign and lock.
/// Desktop-first; the wide layout adapts down to phone widths itself.
class ProNotesScreen extends StatelessWidget {
  const ProNotesScreen({super.key});

  @override
  Widget build(BuildContext context) => const ProNotesWeb();
}
