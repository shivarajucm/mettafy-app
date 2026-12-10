import 'package:flutter/material.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import 'aurora.dart';
import 'onboarding_parts.dart';
import '../../../../core/i18n/i18n.dart';

/// MOB / Onboarding / 01 Welcome — orb, lockup, promise, two ways in and the
/// adults-only / not-a-replacement-for-care line. Discreet workspace links
/// sit underneath for professionals and administrators.
class WelcomeHero extends StatelessWidget {
  const WelcomeHero({
    super.key,
    required this.onCreate,
    required this.onSignIn,
    required this.onProSignIn,
    required this.onAdminSignIn,
    this.compact = false,
  });

  final VoidCallback onCreate;
  final VoidCallback onSignIn;
  final VoidCallback onProSignIn;
  final VoidCallback onAdminSignIn;

  /// Inside the web card: hug the content.
  final bool compact;

  @override
  Widget build(BuildContext context) =>
      NightStage(child: Builder(builder: _build));

  Widget _build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final l = context.l10n;
    final card = compact || (AuroraStage.of(context)?.card ?? false);
    // Short windows: a smaller orb and less air, so the whole card
    // (including the workspace links) fits without scrolling.
    final short = MediaQuery.sizeOf(context).height < (card ? 820 : 700);
    final orb = short ? 84.0 : (card ? 104.0 : 128.0);

    final top = Column(
      children: [
        // On the web the orb lives on the story side; one is enough.
        if (!card)
          MfRise(
            child: OrbitRings(
              size: orb,
              child: ReactiveOrb(
                size: orb,
                draggable: true,
                label: l.onbWelcomeOrbLabel,
              ),
            ),
          ),
        if (!card) SizedBox(height: short ? 12 : 20),
        MfRise(
          index: 1,
          child: Column(
            children: [
              const MfLockup(markSize: 28),
              const SizedBox(height: 16),
              Semantics(
                header: true,
                child: AuroraText(
                  l.onbTagline,
                  align: TextAlign.center,
                  style: t.d2.copyWith(fontSize: card ? 32 : 36, height: 1.15),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                l.onbWelcomeBody,
                textAlign: TextAlign.center,
                style: t.bodyLarge.copyWith(color: c.tx2),
              ),
            ],
          ),
        ),
      ],
    );

    final bottom = MfRise(
      index: 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GlowButton(label: l.onbCreateAccount, onPressed: onCreate),
          const SizedBox(height: 8),
          MfButton.ghost(
            label: l.onbHaveAccount,
            expand: true,
            onPressed: onSignIn,
          ),
          const SizedBox(height: 8),
          Text(
            l.onbWelcomeAdultsNote,
            textAlign: TextAlign.center,
            style: t.caption.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 4),
          // One line, so neither link drops below a fixed-height frame.
          // On very narrow screens it scales down rather than wrapping.
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                QuietLink(
                  l.onbProSignInLink,
                  emphasis: true,
                  onTap: onProSignIn,
                ),
                ExcludeSemantics(
                  child: Text('·', style: t.bodySmall.copyWith(color: c.tx2)),
                ),
                QuietLink(l.onbAdminSignInLink, onTap: onAdminSignIn),
              ],
            ),
          ),
        ],
      ),
    );

    if (card) {
      // Inside the web glass card: hug the content.
      return SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(28, short ? 20 : 32, 28, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            top,
            SizedBox(height: short ? 20 : 32),
            bottom,
          ],
        ),
      );
    }

    return SafeArea(
      child: LayoutBuilder(
        builder: (context, box) {
          return SingleChildScrollView(
            padding: EdgeInsetsDirectional.fromSTEB(
              24,
              short ? 16 : 40,
              24,
              16,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: (box.maxHeight - (short ? 32 : 56)).clamp(
                  0,
                  double.infinity,
                ),
              ),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    top,
                    const Spacer(),
                    SizedBox(height: short ? 16 : 32),
                    bottom,
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
