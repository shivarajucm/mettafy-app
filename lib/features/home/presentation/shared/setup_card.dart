import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/session/app_session.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../onboarding/data/onboarding_repository.dart';
import '../../../onboarding/presentation/shared/aurora.dart'
    show auroraGradient;

/// "Not now" hides the card until the app is next opened.
class _Hidden extends Notifier<bool> {
  @override
  bool build() => false;
  void hide() => state = true;
}

final _setupHiddenProvider = NotifierProvider<_Hidden, bool>(_Hidden.new);

/// Home · "Make Mettafy yours": the parts of setting up that used to be a
/// long onboarding, done in any order, each saved on its own. Turns into a
/// short "You're all set" once everything is done, then goes away.
/// Whether [SetupCard] shows (the web lays out its rows from this).
bool setupCardShows(WidgetRef ref) {
  if (ref.watch(_setupHiddenProvider)) return false;
  final status = SetupStatus.of(ref.watch(sessionProvider).profile);
  final offered = ref.read(onboardingProvider.notifier).checkOffered;
  final parts = [
    SetupPart.about,
    if (offered || status.parts.containsKey(SetupPart.check.name))
      SetupPart.check,
    SetupPart.routine,
  ];
  return !(parts.every(status.done) && status.acknowledged);
}

class SetupCard extends ConsumerWidget {
  const SetupCard({super.key, this.wide = false});
  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionProvider);
    if (ref.watch(_setupHiddenProvider)) return const SizedBox.shrink();
    final status = SetupStatus.of(session.profile);
    // The check only appears when the server offers it (clinical sign-off).
    final offered = ref.read(onboardingProvider.notifier).checkOffered;
    final parts = [
      SetupPart.about,
      if (offered || status.parts.containsKey(SetupPart.check.name))
        SetupPart.check,
      SetupPart.routine,
    ];
    final done = parts.where(status.done).length;
    if (done == parts.length && status.acknowledged) {
      return const SizedBox.shrink();
    }
    final l = context.l10n;
    final c = context.mf;
    final t = context.type;
    final allDone = done == parts.length;

    final notNow = MfButton.ghost(
      label: l.setupNotNow,
      onPressed: ref.read(_setupHiddenProvider.notifier).hide,
    );

    final header = Row(
      children: [
        _Ring(value: done / parts.length, label: '$done/${parts.length}'),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                header: true,
                child: Text(
                  allDone ? l.setupDoneTitle : l.setupCardTitle,
                  style: t.h3,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                allDone ? l.setupDoneBody : l.setupProgress(done, parts.length),
                style: t.bodySmall.copyWith(color: c.tx2),
              ),
            ],
          ),
        ),
        if (wide && !allDone) notNow,
      ],
    );

    final body = allDone
        ? Align(
            alignment: AlignmentDirectional.centerEnd,
            child: MfButton.soft(
              label: l.setupGotIt,
              onPressed: () async {
                try {
                  await ref
                      .read(sessionProvider.notifier)
                      .updateProfile(
                        profile: {
                          'setup': {
                            ...?(session.profile['setup'] as Map?)
                                ?.cast<String, dynamic>(),
                            'acknowledged': true,
                          },
                        },
                      );
                } on ApiException catch (e) {
                  if (context.mounted) {
                    showMfToast(context, e.message, icon: Symbols.error);
                  }
                }
              },
            ),
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l.setupCardBody, style: t.bodySmall.copyWith(color: c.tx2)),
              const SizedBox(height: 12),
              if (wide)
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final (i, p) in parts.indexed) ...[
                        if (i > 0) const SizedBox(width: 12),
                        Expanded(
                          child: _PartRow(
                            part: p,
                            status: status.parts[p.name],
                          ),
                        ),
                      ],
                    ],
                  ),
                )
              else
                for (final (i, p) in parts.indexed) ...[
                  if (i > 0) const SizedBox(height: 8),
                  _PartRow(part: p, status: status.parts[p.name]),
                ],
              if (!wide) ...[
                const SizedBox(height: 4),
                Align(alignment: AlignmentDirectional.centerEnd, child: notNow),
              ],
            ],
          );

    return Padding(
      padding: const EdgeInsetsDirectional.only(top: 16),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(MfRadius.card + 4),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF0EDFF), Color(0xFFFFFFFF), Color(0xFFE7F7FC)],
          ),
          border: Border.all(color: c.bd),
          boxShadow: context.sh2,
        ),
        child: Padding(
          padding: EdgeInsets.all(wide ? 24 : 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [header, const SizedBox(height: 16), body],
          ),
        ),
      ),
    );
  }
}

class _PartRow extends StatelessWidget {
  const _PartRow({required this.part, required this.status});
  final SetupPart part;
  final String? status;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.mf;
    final (icon, title, time) = switch (part) {
      SetupPart.about => (
        Symbols.person,
        l.onbChapterAboutYou,
        l.setupAboutTime,
      ),
      SetupPart.check => (
        Symbols.monitor_heart,
        l.onbChapterCheck,
        l.setupCheckTime,
      ),
      SetupPart.routine => (
        Symbols.wb_twilight,
        l.onbChapterPlan,
        l.setupRoutineTime,
      ),
    };
    final done = status == 'done';
    final paused = status == 'paused';
    return MfPressable(
      onTap: () => context.go(Routes.setup(part.name)),
      semanticLabel: done
          ? '$title, ${l.onbDone}'
          : paused
          ? '$title, ${l.onbContinue}'
          : '$title, $time',
      borderRadius: BorderRadius.circular(16),
      pressScale: .98,
      builder: (context, s, child) => AnimatedContainer(
        duration: MfMotion.micro,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white.withValues(alpha: s.hovered ? 1 : .78),
          border: Border.all(
            color: s.focused ? c.pri : c.bd,
            width: s.focused ? 2 : 1,
          ),
        ),
        child: child,
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(11),
              gradient: done ? auroraGradient : null,
              color: done ? null : c.slav,
            ),
            alignment: Alignment.center,
            child: MfIcon(
              done ? Symbols.check : icon,
              size: 20,
              color: done ? Colors.white : c.pri,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: context.type.cardTitle),
                Text(
                  done ? l.onbDone : time,
                  style: context.type.caption.copyWith(color: c.tx2),
                ),
              ],
            ),
          ),
          if (paused)
            Text(
              l.onbContinue,
              style: context.type.label.copyWith(color: c.pri),
            )
          else
            MfIcon(Symbols.chevron_right, size: 20, color: c.tx3),
        ],
      ),
    );
  }
}

/// Progress ring in the brand gradient, animating to its value.
class _Ring extends StatelessWidget {
  const _Ring({required this.value, required this.label});
  final double value;
  final String label;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: TweenAnimationBuilder<double>(
      tween: Tween(end: value),
      duration: context.motion(const Duration(milliseconds: 900)),
      curve: Curves.easeOutCubic,
      builder: (context, v, _) => SizedBox(
        width: 56,
        height: 56,
        child: CustomPaint(
          painter: _RingPainter(v, context.mf.slav),
          child: Center(
            child: Text(
              label,
              style: context.type.label.copyWith(
                fontWeight: FontWeight.w700,
                color: context.mf.pri,
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.v, this.track);
  final double v;
  final Color track;

  @override
  void paint(Canvas canvas, Size size) {
    final r = Rect.fromLTWH(3, 3, size.width - 6, size.height - 6);
    canvas.drawArc(
      r,
      0,
      math.pi * 2,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6
        ..color = track,
    );
    if (v <= 0) return;
    canvas.drawArc(
      r,
      -math.pi / 2,
      math.pi * 2 * v,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6
        ..strokeCap = StrokeCap.round
        ..shader = auroraGradient.createShader(r),
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter old) => old.v != v;
}
