import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/accessibility/a11y_prefs.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/session/app_session.dart';
import '../../../../core/session/return_to.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../assessment/data/assessment_repository.dart'
    show instrumentProvider;
import '../../../assessment/data/instrument_registry.dart';
import '../../../assessment/presentation/shared/assess_widgets.dart'
    show DomainBands;
import '../../data/onboarding_repository.dart';
import '../../data/onboarding_steps.dart';
import 'aurora.dart';
import 'onboarding_parts.dart';
import '../../../../core/i18n/i18n.dart';

/// Steps 2 and 4–20 of the onboarding flow, driven by [onboardingProvider].
/// Used full-screen on phones and inside the raised card on the web.
class OnboardingStepView extends ConsumerWidget {
  const OnboardingStepView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final st = ref.watch(onboardingProvider);
    final n = ref.read(onboardingProvider.notifier);
    final def = OnboardingSteps.of(st.step);
    final l = context.l10n;

    void back() {
      if (!n.back()) {
        context.go(st.part == null ? Routes.welcome : Routes.home);
      }
    }

    if (st.underage) return _Underage(onBack: back);

    final children = <Widget>[];
    final footer = <Widget>[];
    Object key = st.step;
    var within = 0.0;

    final lastOfPart = st.part?.last == st.step;
    Widget cta({
      String? label,
      VoidCallback? onPressed,
      bool loading = false,
    }) => StepCta(
      label: label ?? (lastOfPart ? l.onbDone : def.cta),
      loading: loading,
      onPressed: onPressed ?? n.next,
    );
    Widget alt(String label, VoidCallback onPressed) =>
        MfButton.ghost(label: label, expand: true, onPressed: onPressed);

    Widget heading() =>
        StepHeading(eye: def.eye, title: def.title, body: def.body);

    switch (st.step) {
      // ── 02 Account creation ─────────────────────────────────────────────
      case OnboardingSteps.account:
        children.add(heading());
        if (st.accountError != null) {
          children.add(
            Semantics(
              liveRegion: true,
              child: MfErrorBanner(
                title: l.onbAccountErrorTitle,
                body: st.accountError!,
                icon: Symbols.error,
              ),
            ),
          );
        }
        children.add(
          ShakeOnChange(
            trigger:
                st.accountError ??
                st.nameError ??
                st.emailError ??
                st.passwordError,
            child: const _AccountForm(),
          ),
        );
        footer
          ..add(cta(loading: st.busy, onPressed: n.createAccount))
          ..add(alt(l.onbHaveAccount, () => context.go(Routes.signIn)));

      // ── Get started · 18 or over? (before any account exists) ──────────
      case OnboardingSteps.age:
        children
          ..add(heading())
          ..add(_options(st, n, def));
        if (st.accountError != null) {
          children.add(
            Semantics(
              liveRegion: true,
              child: MfErrorBanner(
                title: l.onbAccountErrorTitle,
                body: st.accountError!,
                icon: Symbols.error,
              ),
            ),
          );
        }
        children.add(const Center(child: _LanguageSwitch()));
        footer.add(cta(loading: st.busy));

      // ── 05 Language + comfort and access ───────────────────────────────
      case OnboardingSteps.language:
        children
          ..add(heading())
          ..add(const MfLanguageList())
          ..add(const _AccessPrefs());
        footer.add(cta());

      // ── 13 Assessment introduction ──────────────────────────────────────
      case OnboardingSteps.assessIntro:
        children
          ..add(heading())
          ..add(StepItems(items: def.items));
        footer
          ..add(cta())
          ..add(alt(def.alt!, n.deferCheck));

      // ── 14 Consent and privacy ──────────────────────────────────────────
      case OnboardingSteps.consent:
        final ok = st.requiredConsentsGiven || st.checkDeferred;
        children
          ..add(heading())
          ..add(_options(st, n, def))
          ..add(const _MediaConsentCard())
          ..add(WhyCard(def.why!));
        footer.add(cta(onPressed: ok ? n.next : null));
        if (!ok) {
          footer.add(
            Text(
              l.onbConsentNeeded,
              textAlign: TextAlign.center,
              style: context.type.caption.copyWith(color: MfColors.light.tx2),
            ),
          );
          footer.add(
            alt(l.onbContinueWithoutCheck, () {
              n.deferCheck();
              n.next();
            }),
          );
        }

      // ── 15 Initial assessment (one question at a time) ──────────────────
      case OnboardingSteps.question:
        final ins =
            ref.watch(instrumentProvider(OnboardingNotifier.checkInstrument)) ??
            InstrumentRegistry.wellbeing;
        final total = ins.count;
        final q = st.question.clamp(0, total - 1);
        final item = ins.questions[q];
        final options = ins.optionsFor(q);
        final a = st.answerFor(q);
        key = 'q$q';
        within = q / total;
        children
          ..add(
            StepHeading(
              eye: l.onbQuestionOf(q + 1, total),
              title: item.text,
              body: item.topic == null
                  ? ''
                  : l.assessQuestionAbout(item.topic!),
            ),
          )
          ..add(
            StepOptions(
              options: [
                for (final o in options)
                  StepOption(o.label, Symbols.radio_button_unchecked),
              ],
              selected: [for (final o in options) o.value == a],
              multi: false,
              icons: false,
              onTap: (i) => n.answer(options[i].value),
            ),
          );
        footer
          ..add(
            cta(
              label: a == null
                  ? l.onbSkipQuestion
                  : q == total - 1
                  ? l.onbFinishCheck
                  : def.cta,
            ),
          )
          ..add(
            alt(def.alt!, () async {
              final error = await n.pauseCheck();
              if (context.mounted) {
                showMfToast(context, error ?? l.onbCheckPausedToast);
              }
            }),
          );

      // ── 16 Assessment progress ──────────────────────────────────────────
      case OnboardingSteps.analysing:
        children
          ..add(heading())
          ..add(const _Analysing());
        footer.add(cta(loading: !st.profileReady));

      // ── 17 Starting picture: the scored check's own areas ──────────────
      case OnboardingSteps.profile:
        children.add(heading());
        final record = st.checkRecord;
        if (record != null && record.result.domains.isNotEmpty) {
          children.add(
            GlassPanel(
              radius: 18,
              blur: 0,
              padding: const EdgeInsets.all(16),
              child: DomainBands(domains: record.result.domains),
            ),
          );
        } else {
          children.add(
            MfErrorBanner(
              title: l.onbProfileUnavailable,
              body: st.checkError,
              icon: Symbols.info,
            ),
          );
        }
        footer.add(cta());

      // ── 18 Where to begin: the goals the person chose ───────────────────
      case OnboardingSteps.recommendations:
        final goals = OnboardingSteps.of(OnboardingSteps.goals).options;
        final picked = st.picksFor(OnboardingSteps.goals);
        final items = [
          for (var i = 0; i < goals.length && i < picked.length; i++)
            if (picked[i])
              StepItem(goals[i].icon, goals[i].label, l.onbRecsGoalBody),
        ];
        children.add(heading());
        if (items.isEmpty) {
          children.add(WhyCard(l.onbRecsNoGoals, icon: Symbols.spa));
        } else {
          children.add(StepItems(items: items));
        }
        footer.add(cta());

      // ── 19 First daily routine ──────────────────────────────────────────
      case OnboardingSteps.routine:
        final mins = st.routineMinutes;
        final kept = st.routine.where((r) => r).length;
        children
          ..add(
            StepHeading(
              eye: def.eye,
              title: kept == 0 ? l.onbRoutineLighter : l.onbRoutineTitle(mins),
              body: def.body,
            ),
          )
          ..add(
            StepItems(
              items: [
                for (var i = 0; i < def.items.length; i++)
                  if (st.routine[i]) def.items[i],
              ],
            ),
          );
        if (kept == 0) {
          children.add(WhyCard(l.onbRoutineEmpty, icon: Symbols.spa));
        }
        footer
          ..add(cta())
          ..add(alt(def.alt!, () => _editRoutine(context)));

      // ── 20 Completion ───────────────────────────────────────────────────
      case OnboardingSteps.done:
        final name = st.firstName.trim().isEmpty
            ? ref.read(sessionProvider).firstName
            : st.firstName.trim();
        children
          ..add(
            const Padding(
              padding: EdgeInsetsDirectional.only(top: 8),
              child: Center(child: HaloOrb(size: 112)),
            ),
          )
          ..add(
            StepHeading(
              eye: def.eye,
              title: l.onbDoneTitle(name),
              body: def.body,
            ),
          );
        footer.add(
          StepCta(
            label: l.onbGoHome,
            loading: st.busy,
            onPressed: () async {
              // Comfort choices from step 5: larger text, reduce motion,
              // captions. They become the app-wide accessibility settings.
              final access = ref.read(onboardingProvider).access;
              ref
                  .read(a11yPrefsProvider.notifier)
                  .update(
                    (p) => p.copyWith(
                      textScale: access[0] ? 1.15 : 1.0,
                      reduceMotion: access[1],
                      captions: access[2],
                    ),
                  );
              try {
                // Consents from step 14 and every answer as the profile.
                await n.finish(firstName: name);
              } on ApiException catch (e) {
                if (context.mounted) {
                  showMfToast(context, e.message, icon: Symbols.error);
                }
                return;
              }
              if (context.mounted) {
                context.go(ReturnTo.take(AppRole.consumer) ?? Routes.home);
              }
            },
          ),
        );

      // ── Generic choice / info steps ─────────────────────────────────────
      default:
        children.add(heading());
        if (def.kind == StepKind.choice) children.add(_options(st, n, def));
        if (def.kind == StepKind.info) {
          children.add(StepItems(items: def.items));
        }
        if (def.why != null) children.add(WhyCard(def.why!));
        footer.add(cta());
        if (def.alt != null) footer.add(alt(def.alt!, n.next));
    }

    return OnboardingFrame(
      progress: _progress(context, st, within),
      orb:
          st.step != OnboardingSteps.analysing &&
          st.step != OnboardingSteps.done,
      onBack: n.canGoBack ? back : null,
      onSkip: def.skippable ? n.skip : null,
      contentKey: key,
      footer: footer,
      children: children,
    );
  }

  /// Get started (age, account) or the open Home setup part.
  static FlowProgress _progress(
    BuildContext context,
    OnboardingState st,
    double within,
  ) {
    final l = context.l10n;
    final part = st.part;
    if (part == null) {
      return FlowProgress(
        label: l.onbChapterAccount,
        steps: 2,
        at: st.step == OnboardingSteps.account ? 1 : 0,
      );
    }
    return FlowProgress(
      label: switch (part) {
        SetupPart.about => l.onbChapterAboutYou,
        SetupPart.check => l.onbChapterCheck,
        SetupPart.routine => l.onbChapterPlan,
      },
      steps: part.last - part.first + 1,
      at: (st.step - part.first).clamp(0, part.last - part.first),
      within: st.step == OnboardingSteps.question ? within : 0,
    );
  }

  static Widget _options(
    OnboardingState st,
    OnboardingNotifier n,
    OnboardingStep def,
  ) => StepOptions(
    options: def.options,
    selected: st.picksFor(def.number),
    multi: def.multi,
    onTap: (i) => n.pick(def.number, i),
  );

  static void _editRoutine(BuildContext context) {
    final items = OnboardingSteps.of(OnboardingSteps.routine).items;
    showMfSheet<void>(
      context,
      title: context.l10n.onbEditRoutineTitle,
      scrollable: true,
      builder: (ctx) => Consumer(
        builder: (ctx, ref, _) {
          final st = ref.watch(onboardingProvider);
          final n = ref.read(onboardingProvider.notifier);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                ctx.l10n.onbEditRoutineBody,
                style: ctx.type.bodySmall.copyWith(color: ctx.mf.tx2),
              ),
              const SizedBox(height: 8),
              for (var i = 0; i < items.length; i++)
                MfToggleRow(
                  title: items[i].title,
                  description: items[i].body,
                  icon: items[i].icon,
                  value: st.routine[i],
                  onChanged: (v) => n.setRoutineItem(i, v),
                ),
              const SizedBox(height: 16),
              MfButton(
                label: ctx.l10n.onbDone,
                expand: true,
                onPressed: () => Navigator.of(ctx).pop(),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Step 2 fields. Values live in the notifier; errors appear after the
/// first attempt to continue.
class _AccountForm extends ConsumerWidget {
  const _AccountForm();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final st = ref.watch(onboardingProvider);
    final n = ref.read(onboardingProvider.notifier);
    final l = context.l10n;
    return AutofillGroup(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MfTextField(
            label: l.onbFirstNameLabel,
            hint: l.onbFirstNameHint,
            initialValue: st.firstName,
            error: st.nameError,
            onChanged: (v) {
              pulseOrb(soft: true);
              n.setFirstName(v);
            },
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.givenName],
          ),
          const SizedBox(height: 16),
          MfTextField(
            label: l.onbEmailLabel,
            hint: l.onbEmailHint,
            initialValue: st.email,
            error: st.emailError,
            onChanged: (v) {
              pulseOrb(soft: true);
              n.setEmail(v);
            },
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.email],
          ),
          const SizedBox(height: 16),
          MfTextField(
            label: l.onbPasswordLabel,
            hint: l.onbPasswordHint,
            initialValue: st.password,
            obscure: true,
            helper: l.onbPasswordHelper,
            error: st.passwordError,
            onChanged: (v) {
              pulseOrb(soft: true);
              n.setPassword(v);
            },
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => n.createAccount(),
            autofillHints: const [AutofillHints.newPassword],
          ),
          const SizedBox(height: 10),
          PasswordMeter(st.password),
        ],
      ),
    );
  }
}

/// Step 5 · accessibility preferences (blueprint §4.1).
class _AccessPrefs extends ConsumerWidget {
  const _AccessPrefs();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final st = ref.watch(onboardingProvider);
    final n = ref.read(onboardingProvider.notifier);
    final access = OnboardingSteps.access;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MfSectionHeader(context.l10n.onbAccessTitle),
        const SizedBox(height: 4),
        Text(
          context.l10n.onbAccessBody,
          style: context.type.bodySmall.copyWith(color: context.mf.tx2),
        ),
        const SizedBox(height: 8),
        GlassPanel(
          radius: 18,
          blur: 0,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Column(
            children: [
              for (var i = 0; i < access.length; i++) ...[
                if (i > 0) const MfDivider(),
                MfToggleRow(
                  title: access[i].$1,
                  description: access[i].$2,
                  icon: access[i].$3,
                  value: st.access[i],
                  onChanged: (v) => n.setAccess(i, v),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// Step 14 · the separate, revocable consent for voice and video check-ins.
class _MediaConsentCard extends ConsumerWidget {
  const _MediaConsentCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final on = ref.watch(onboardingProvider.select((s) => s.mediaConsent));
    final c = context.mf;
    return GlassPanel(
      radius: 18,
      blur: 0,
      padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MfToggleRow(
            title: context.l10n.onbMediaConsentTitle,
            description: context.l10n.onbMediaConsentNote,
            icon: Symbols.mic,
            value: on,
            onChanged: (v) =>
                ref.read(onboardingProvider.notifier).setMediaConsent(v),
          ),
          Text(
            context.l10n.onbMediaConsentBody,
            style: context.type.bodySmall.copyWith(color: c.tx2),
          ),
        ],
      ),
    );
  }
}

/// Step 16 · thinking orb, typing dots and a progress bar that fills while
/// the answers are put together, then the CTA unlocks.
class _Analysing extends ConsumerStatefulWidget {
  const _Analysing();

  @override
  ConsumerState<_Analysing> createState() => _AnalysingState();
}

class _AnalysingState extends ConsumerState<_Analysing> {
  static const _wait = Duration(milliseconds: 2400);

  @override
  void initState() {
    super.initState();
    // Scores the check on the server; the CTA unlocks when it answers.
    if (!ref.read(onboardingProvider).profileReady) {
      Future.microtask(
        () => ref.read(onboardingProvider.notifier).submitCheck(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final ready = ref.watch(onboardingProvider.select((s) => s.profileReady));
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: 48),
      child: Column(
        children: [
          ExcludeSemantics(
            child: ReactiveOrb(
              size: 120,
              state: ready ? MfOrbState.idle : MfOrbState.thinking,
            ),
          ),
          const SizedBox(height: 20),
          Semantics(
            liveRegion: true,
            label: ready
                ? context.l10n.onbAnalysingReadyLabel
                : context.l10n.onbAnalysingWorking,
            child: SizedBox(
              height: 20,
              child: ready
                  ? Text(
                      context.l10n.onbAnalysingReady,
                      style: context.type.label.copyWith(color: context.mf.tx2),
                    )
                  : const MfTypingDots(),
            ),
          ),
          const SizedBox(height: 20),
          const SizedBox(height: 8),
          SizedBox(
            width: 200,
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: .08, end: 1),
              duration: context.reduceMotion ? MfMotion.reducedFade : _wait,
              curve: MfMotion.standard,
              builder: (context, v, _) =>
                  MfProgressBar(value: ready ? 1 : v * .96),
            ),
          ),
        ],
      ),
    );
  }
}

/// Step 4 · "No, I am under 18" — a calm stop, with support kept in reach.
class _Underage extends ConsumerWidget {
  const _Underage({required this.onBack});
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final n = ref.read(onboardingProvider.notifier);
    final l = context.l10n;
    return OnboardingFrame(
      progress: FlowProgress(label: l.onbChapterAccount, steps: 2, at: 0),
      orb: false,
      onBack: onBack,
      contentKey: 'underage',
      footer: [
        StepCta(
          label: l.onbUnderageBackToStart,
          onPressed: () {
            // Step 2 already created the account; don't stay signed in.
            ref.read(sessionProvider.notifier).signOut();
            n.reset();
            context.go(Routes.welcome);
          },
        ),
        MfButton.ghost(
          label: l.onbUnderageWrongAnswer,
          expand: true,
          onPressed: n.clearUnderage,
        ),
      ],
      children: [
        const Padding(
          padding: EdgeInsetsDirectional.only(top: 16),
          child: Center(
            child: MfIconTile(Symbols.favorite, size: MfTileSize.large),
          ),
        ),
        StepHeading(
          eye: l.onbAgeEye,
          title: l.onbUnderageTitle,
          body: l.onbUnderageBody,
        ),
        MfBanner(
          icon: Symbols.support,
          tone: MfTone.coral,
          title: l.onbUnderageSupportTitle,
          body: l.onbUnderageSupportBody,
          action: MfButton.soft(
            label: l.onbGetHelp,
            onPressed: () => context.go(Routes.crisis),
          ),
        ),
      ],
    );
  }
}

/// Get started · the language, in its own name, as a small pill. Opens the
/// full list in a sheet; the app switches straight away.
class _LanguageSwitch extends ConsumerWidget {
  const _LanguageSwitch();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(languageProvider);
    final c = context.mf;
    return MfPressable(
      semanticLabel: '${context.l10n.onbLanguageEye}: ${lang.native}',
      borderRadius: BorderRadius.circular(999),
      onTap: () => showMfSheet<void>(
        context,
        title: context.l10n.onbLanguageTitle,
        scrollable: true,
        builder: (_) => const MfLanguageList(),
      ),
      builder: (context, s, child) => AnimatedContainer(
        duration: MfMotion.micro,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999),
          color: Colors.white.withValues(alpha: s.hovered ? .95 : .7),
          border: Border.all(
            color: s.focused ? c.pri : c.bd,
            width: s.focused ? 2 : 1,
          ),
        ),
        child: child,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          MfIcon(Symbols.translate, size: 18, color: c.pri),
          const SizedBox(width: 8),
          Text(lang.native, style: context.type.label.copyWith(color: c.tx)),
          const SizedBox(width: 4),
          MfIcon(Symbols.expand_more, size: 18, color: c.tx2),
        ],
      ),
    );
  }
}
