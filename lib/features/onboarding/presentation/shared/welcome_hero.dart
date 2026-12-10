import 'package:flutter/material.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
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

  /// Inside the web card: less top room.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final l = context.l10n;
    // Short browser windows: a smaller orb and less air, so the whole card
    // (including the workspace links) fits without scrolling.
    final short = compact && MediaQuery.sizeOf(context).height < 820;

    final top = Column(
      children: [
        MfRise(
          child: MfOrb(
            size: short ? 96 : (compact ? 132 : 156),
            label: l.onbWelcomeOrbLabel,
          ),
        ),
        const SizedBox(height: 32),
        MfRise(
          index: 1,
          child: Column(
            children: [
              const MfLockup(markSize: 28),
              const SizedBox(height: 12),
              Semantics(
                header: true,
                child: Text(
                  l.onbTagline,
                  textAlign: TextAlign.center,
                  style: t.d2.copyWith(fontSize: 36, height: 42 / 36),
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
          MfButton(
            label: l.onbCreateAccount,
            size: MfButtonSize.large,
            expand: true,
            onPressed: onCreate,
          ),
          const SizedBox(height: 8),
          MfButton.ghost(
            label: l.onbHaveAccount,
            expand: true,
            onPressed: onSignIn,
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsetsDirectional.only(top: 4),
            child: Text(
              l.onbWelcomeAdultsNote,
              textAlign: TextAlign.center,
              style: t.caption.copyWith(color: c.tx2),
            ),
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

    return Material(
      color: c.bg,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(0, -.52),
            radius: .9,
            colors: [c.vio.withValues(alpha: .26), c.vio.withValues(alpha: 0)],
            stops: const [0, .62],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, box) {
              return SingleChildScrollView(
                padding: EdgeInsetsDirectional.fromSTEB(
                  24,
                  short ? 24 : (compact ? 48 : 72),
                  24,
                  short ? 12 : 24,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: (box.maxHeight - (compact ? 72 : 96)).clamp(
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
        ),
      ),
    );
  }
}
