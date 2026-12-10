import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/resources_repository.dart';

/// Search box bound to [resourceFilterProvider]; clears itself when the
/// filter is reset elsewhere (for example from the empty state).
class ResourceSearch extends ConsumerStatefulWidget {
  const ResourceSearch({super.key});

  @override
  ConsumerState<ResourceSearch> createState() => _ResourceSearchState();
}

class _ResourceSearchState extends ConsumerState<ResourceSearch> {
  late final _ctl = TextEditingController(
    text: ref.read(resourceFilterProvider).query,
  );

  @override
  void dispose() {
    _ctl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(resourceFilterProvider, (_, next) {
      if (next.query != _ctl.text) _ctl.text = next.query;
    });
    return MfSearchField(
      controller: _ctl,
      hint: context.l10n.profSearchGuides,
      label: context.l10n.profSearchGuides,
      onChanged: ref.read(resourceFilterProvider.notifier).setQuery,
    );
  }
}
