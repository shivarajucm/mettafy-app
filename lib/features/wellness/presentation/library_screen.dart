import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/responsive/responsive_layout.dart';
import '../data/wellness_state.dart';
import 'mobile/library_mobile.dart';
import 'web/library_web.dart';

/// Route `/explore/library?cat=yoga|meditation|…` · yoga and meditation
/// library with category chips, search and comfort filters.
class LibraryScreen extends ConsumerStatefulWidget {
  const LibraryScreen({super.key, this.category});

  final String? category;

  @override
  ConsumerState<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends ConsumerState<LibraryScreen> {
  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(LibraryScreen old) {
    super.didUpdateWidget(old);
    if (old.category != widget.category) _sync();
  }

  /// The route decides the starting category; chips change it afterwards.
  void _sync() {
    final cat = categoryFromQuery(widget.category);
    Future.microtask(() {
      if (mounted) ref.read(libraryQueryProvider.notifier).setCategory(cat);
    });
  }

  @override
  Widget build(BuildContext context) => ResponsiveLayout(
    mobile: (_) => const LibraryMobile(),
    web: (_) => const LibraryWeb(),
  );
}
