import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../../core/i18n/i18n.dart';

final _darkTheme = MfTheme.dark();

/// Copy for the dark story panel on the left of the web split layout.
class SplitStory {
  const SplitStory({
    required this.title,
    required this.body,
    List<(IconData, String)>? points,
  }) : _points = points;

  final String title;
  final String body;
  final List<(IconData, String)>? _points;

  List<(IconData, String)> get points => _points ?? defaultPoints;

  static List<(IconData, String)> get defaultPoints => [
    (Symbols.lock, l10n.onbStoryPointPrivate),
    (Symbols.info, l10n.onbStoryPointScreening),
    (Symbols.devices, l10n.onbStoryPointDevices),
  ];

  /// WEB / Onboarding.
  static SplitStory get onboarding =>
      SplitStory(title: l10n.onbStoryTitle, body: l10n.onbStoryBody);
}

/// WEB / Onboarding — split layout: a midnight story panel (always dark,
/// brand ground) and the phone-sized flow in a raised card on the right.
/// Below 960 px wide the story panel collapses to a lockup bar.
class OnboardingSplit extends StatelessWidget {
  const OnboardingSplit({
    super.key,
    required this.story,
    required this.child,
    this.cardWidth = 390,
  });

  final SplitStory story;
  final Widget child;
  final double cardWidth;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Material(
      color: c.bg,
      child: LayoutBuilder(
        builder: (context, box) {
          final card = _FlowCard(width: cardWidth, child: child);
          if (box.maxWidth >= 960) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _StoryPanel(story: story)),
                Expanded(child: card),
              ],
            );
          }
          return Column(
            children: [
              const _CompactBar(),
              Expanded(child: card),
            ],
          );
        },
      ),
    );
  }
}

class _FlowCard extends StatelessWidget {
  const _FlowCard({required this.width, required this.child});
  final double width;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return LayoutBuilder(
      builder: (context, box) {
        final h = (box.maxHeight - 56).clamp(480.0, 844.0);
        final w = (box.maxWidth - 48).clamp(320.0, width);
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: box.maxHeight - 56),
            child: Center(
              child: Container(
                width: w,
                height: h,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: c.bg,
                  borderRadius: BorderRadius.circular(32),
                  border: Border.all(color: c.bd),
                  boxShadow: context.sh3,
                ),
                child: MediaQuery.removePadding(
                  context: context,
                  removeTop: true,
                  removeBottom: true,
                  child: child,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _StoryPanel extends StatelessWidget {
  const _StoryPanel({required this.story});
  final SplitStory story;

  @override
  Widget build(BuildContext context) {
    // The story panel is always on the midnight ground, so it reads the
    // dark token set whatever the app theme is.
    return Theme(
      data: _darkTheme,
      child: Builder(
        builder: (context) {
          final c = context.mf;
          final t = context.type;
          return DecoratedBox(
            decoration: const BoxDecoration(color: MfColors.midnight),
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(.56, -.72),
                  radius: .96,
                  colors: [
                    MfColors.violet.withValues(alpha: .6),
                    MfColors.violet.withValues(alpha: 0),
                  ],
                ),
              ),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(-.88, 1),
                    radius: .92,
                    colors: [
                      c.cy.withValues(alpha: .34),
                      c.cy.withValues(alpha: 0),
                    ],
                  ),
                ),
                child: LayoutBuilder(
                  builder: (context, box) {
                    return SingleChildScrollView(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                        56,
                        48,
                        56,
                        48,
                      ),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: (box.maxHeight - 96).clamp(
                            0,
                            double.infinity,
                          ),
                        ),
                        child: IntrinsicHeight(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const MfLockup(markSize: 36),
                              const Spacer(),
                              const SizedBox(height: 48),
                              MfRise(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const ExcludeSemantics(
                                      child: MfOrb(size: 120),
                                    ),
                                    const SizedBox(height: 24),
                                    ConstrainedBox(
                                      constraints: const BoxConstraints(
                                        maxWidth: 520,
                                      ),
                                      child: Semantics(
                                        header: true,
                                        child: Text(story.title, style: t.d2),
                                      ),
                                    ),
                                    const SizedBox(height: 24),
                                    ConstrainedBox(
                                      constraints: const BoxConstraints(
                                        maxWidth: 480,
                                      ),
                                      child: Text(
                                        story.body,
                                        style: t.bodyLarge.copyWith(
                                          color: c.tx2,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Spacer(),
                              const SizedBox(height: 48),
                              MfRise(
                                index: 1,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    for (final (icon, text) in story.points)
                                      Padding(
                                        padding:
                                            const EdgeInsetsDirectional.only(
                                              bottom: 12,
                                            ),
                                        child: Row(
                                          children: [
                                            MfIcon(
                                              icon,
                                              size: 20,
                                              color: c.tx2,
                                            ),
                                            const SizedBox(width: 12),
                                            Flexible(
                                              child: Text(
                                                text,
                                                style: t.bodySmall.copyWith(
                                                  color: c.tx2,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                  ],
                                ),
                              ),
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
        },
      ),
    );
  }
}

class _CompactBar extends StatelessWidget {
  const _CompactBar();

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    color: MfColors.midnight,
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
    child: Theme(
      data: _darkTheme,
      child: const Align(
        alignment: AlignmentDirectional.centerStart,
        child: MfLockup(markSize: 28),
      ),
    ),
  );
}
