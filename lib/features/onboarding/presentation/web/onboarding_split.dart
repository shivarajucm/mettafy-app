import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../../core/i18n/i18n.dart';
import '../shared/aurora.dart';
import '../shared/onboarding_parts.dart';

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

/// WEB / the way in — the whole window is the night sky. A story on the
/// left with an orb you can nudge, and the flow in a frosted glass card on
/// the right that grows with its content. Below 960 px the story collapses
/// to a lockup bar above the card.
class OnboardingSplit extends StatelessWidget {
  const OnboardingSplit({
    super.key,
    required this.story,
    required this.child,
    this.cardWidth = 440,
  });

  final SplitStory story;
  final Widget child;
  final double cardWidth;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Theme(
        data: mfNightTheme,
        child: Material(
          color: MfColors.midnight,
          child: AuroraBackdrop(
            child: AuroraStage(
              child: LayoutBuilder(
                builder: (context, box) {
                  final card = _FlowCard(width: cardWidth, child: child);
                  if (box.maxWidth >= 960) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(flex: 11, child: _StoryPanel(story: story)),
                        Expanded(flex: 9, child: card),
                      ],
                    );
                  }
                  return Column(
                    children: [
                      const Padding(
                        padding: EdgeInsets.fromLTRB(24, 18, 24, 0),
                        child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: MfLockup(markSize: 28),
                        ),
                      ),
                      Expanded(child: card),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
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
    return LayoutBuilder(
      builder: (context, box) {
        final maxH = (box.maxHeight - 64).clamp(420.0, 900.0);
        final w = (box.maxWidth - 48).clamp(320.0, width);
        return Center(
          child: MfRise(
            child: Container(
              width: w,
              constraints: BoxConstraints(maxHeight: maxH),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: .35),
                    blurRadius: 60,
                    offset: const Offset(0, 30),
                  ),
                  BoxShadow(
                    color: const Color(0xFF8065EF).withValues(alpha: .18),
                    blurRadius: 80,
                  ),
                ],
              ),
              child: GlassPanel(
                radius: 32,
                blur: 28,
                fill: .07,
                child: AuroraStage(
                  card: true,
                  child: MediaQuery.removePadding(
                    context: context,
                    removeTop: true,
                    removeBottom: true,
                    child: child,
                  ),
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
    final c = context.mf;
    final t = context.type;
    return LayoutBuilder(
      builder: (context, box) {
        final short = box.maxHeight < 760;
        return SingleChildScrollView(
          padding: const EdgeInsetsDirectional.fromSTEB(64, 44, 48, 44),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: (box.maxHeight - 88).clamp(0, double.infinity),
            ),
            child: IntrinsicHeight(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const MfLockup(markSize: 34),
                  const Spacer(),
                  SizedBox(height: short ? 24 : 40),
                  MfRise(
                    child: Padding(
                      // Room for the glow, which overflows the orb.
                      padding: EdgeInsetsDirectional.zero,
                      child: OrbitRings(
                        size: short ? 96 : 124,
                        child: ReactiveOrb(
                          size: short ? 96 : 124,
                          draggable: true,
                          label: context.l10n.onbWelcomeOrbLabel,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: short ? 28 : 44),
                  MfRise(
                    index: 1,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 560),
                      child: Semantics(
                        header: true,
                        child: AuroraText(
                          story.title,
                          style: t.d2.copyWith(
                            fontSize: short ? 36 : 46,
                            height: 1.08,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  MfRise(
                    index: 2,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 500),
                      child: Text(
                        story.body,
                        style: t.bodyLarge.copyWith(color: c.tx2),
                      ),
                    ),
                  ),
                  const Spacer(),
                  SizedBox(height: short ? 24 : 40),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      for (final (i, (icon, text)) in story.points.indexed)
                        MfRise(index: 3 + i, child: _Chip(icon, text)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// A glass pill for a story point; lifts a little under the pointer.
class _Chip extends StatefulWidget {
  const _Chip(this.icon, this.text);
  final IconData icon;
  final String text;

  @override
  State<_Chip> createState() => _ChipState();
}

class _ChipState extends State<_Chip> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedSlide(
        offset: Offset(0, _hover ? -.08 : 0),
        duration: context.motion(const Duration(milliseconds: 200)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: GlassPanel(
            radius: 999,
            blur: 0,
            fill: _hover ? .1 : .06,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                MfIcon(widget.icon, size: 18, color: c.cy),
                const SizedBox(width: 10),
                Flexible(
                  child: Text(
                    widget.text,
                    style: context.type.bodySmall.copyWith(color: c.tx),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
