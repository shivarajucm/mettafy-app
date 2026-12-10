import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../shared/booking_steps.dart';
import '../shared/care_widgets.dart';

/// MOB / Care / Profile and Credentials: scope first, then credentials,
/// consultations and fees, next times, reviews.
class ProfessionalProfileMobile extends StatefulWidget {
  const ProfessionalProfileMobile({super.key, required this.pro});
  final Professional pro;

  @override
  State<ProfessionalProfileMobile> createState() =>
      _ProfessionalProfileMobileState();
}

class _ProfessionalProfileMobileState extends State<ProfessionalProfileMobile> {
  bool _saved = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.pro;
    final l = context.l10n;
    final sections = <Widget>[
      ProfileHeader(pro: p),
      ScopeCard(pro: p),
      CredentialsCard(pro: p),
      ConsultationsCard(pro: p),
      NextAvailable(
        pro: p,
        onPick: (d) => context.go(bookLocation(p.id, at: d)),
      ),
      AboutCard(pro: p),
      ReviewsSection(pro: p),
    ];
    return MfPhonePage(
      topBar: MfTopBar(
        onBack: () =>
            context.canPop() ? context.pop() : context.go(Routes.care),
        actions: [
          MfIconButton(
            icon: Symbols.bookmark,
            fill: _saved,
            label: _saved ? l.careRemoveFromSaved : l.careSaveProfile,
            onPressed: () {
              setState(() => _saved = !_saved);
              showMfToast(
                context,
                _saved ? l.careSavedToList : l.careRemovedFromSaved,
                icon: Symbols.bookmark,
              );
            },
          ),
        ],
      ),
      footer: MfButton(
        label: l.careSeeAllAvailability,
        size: MfButtonSize.large,
        expand: true,
        onPressed: () => context.go(Routes.book(p.id)),
      ),
      children: [
        for (var i = 0; i < sections.length; i++)
          MfRise(index: i, child: sections[i]),
      ],
    );
  }
}
