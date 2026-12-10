import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../app/router/routes.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/responsive/breakpoints.dart';
import '../../../core/api/api_client.dart';
import '../../../core/session/app_session.dart';
import '../../../core/session/return_to.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/onboarding_steps.dart';
import 'shared/aurora.dart';
import 'shared/onboarding_parts.dart';
import 'web/onboarding_split.dart';
import '../../../core/i18n/i18n.dart';

/// Routes `/sign-in`, `/pro/sign-in`, `/admin/sign-in`.
///
/// [role] null = a person using Mettafy (board step 03 Log in);
/// 'professional' or 'admin' = workspace sign-in, always followed by a
/// two-step verification code.
class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key, this.role});

  final String? role;

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

enum _Phase { credentials, verify }

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _code = TextEditingController();

  _Phase _phase = _Phase.credentials;
  bool _attempted = false;
  bool _codeAttempted = false;
  bool _recovery = false;
  bool _busy = false;

  /// Bumped on every refused attempt; the form shakes when it changes.
  int _fails = 0;
  Object? get _shake => _fails == 0 ? null : _fails;
  final _typed = <TextEditingController, String>{};

  AppRole get _role => switch (widget.role) {
    'professional' => AppRole.professional,
    'admin' => AppRole.admin,
    _ => AppRole.consumer,
  };
  bool get _workspace => _role != AppRole.consumer;

  @override
  void initState() {
    super.initState();
    for (final c in [_email, _password, _code]) {
      c.addListener(_changed);
    }
  }

  void _changed() {
    // The orb answers typing (not cursor moves).
    for (final c in [_email, _password, _code]) {
      if (_typed[c] != c.text) {
        _typed[c] = c.text;
        pulseOrb(soft: true);
      }
    }
    if (_attempted || _codeAttempted) setState(() {});
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _code.dispose();
    super.dispose();
  }

  String? get _emailError {
    if (!_attempted) return null;
    final e = _email.text.trim();
    if (e.isEmpty) return l10n.onbEmailRequired;
    if (!e.contains('@')) return l10n.onbSignInEmailInvalid;
    return null;
  }

  String? get _passwordError =>
      _attempted && _password.text.isEmpty ? l10n.onbPasswordRequired : null;

  String? get _codeError {
    if (!_codeAttempted) return null;
    final v = _code.text.trim();
    if (_recovery) {
      return v.length < 8 ? l10n.onbRecoveryCodeError : null;
    }
    return RegExp(r'^\d{6}$').hasMatch(v) ? null : l10n.onbCodeError;
  }

  /// The server's answer when it refuses ("Email or password is not right").
  String? _serverError;

  /// Proof the password step passed; exchanged for tokens with the code.
  String? _ticket;

  Future<void> _submitCredentials() async {
    setState(() {
      _attempted = true;
      _serverError = null;
    });
    if (_emailError != null || _passwordError != null) {
      setState(() => _fails++);
      return;
    }
    setState(() => _busy = true);
    try {
      final outcome = await ref
          .read(sessionProvider.notifier)
          .signIn(email: _email.text, password: _password.text, role: _role);
      if (!mounted) return;
      await _handle(outcome);
    } on ApiException catch (e) {
      if (mounted) {
        setState(() {
          _serverError = e.message;
          _fails++;
        });
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _handle(SignInOutcome outcome) async {
    switch (outcome) {
      case CodeRequired(:final ticket):
        setState(() {
          _ticket = ticket;
          _phase = _Phase.verify;
        });
      case SignedIn():
        _finish();
      case RestoreAvailable(:final ticket):
        final l = context.l10n;
        final yes = await showMfConfirm(
          context,
          title: l.accountRestoreTitle,
          body: l.accountRestoreBody,
          confirm: l.accountRestoreAction,
          cancel: l.accountRestoreNotNow,
        );
        if (!mounted) return;
        if (yes != true) {
          setState(() => _serverError = l.accountRestoreDeclined);
          return;
        }
        final next = await ref
            .read(sessionProvider.notifier)
            .restoreAccount(ticket);
        if (mounted) await _handle(next);
    }
  }

  Future<void> _submitCode() async {
    setState(() {
      _codeAttempted = true;
      _serverError = null;
    });
    if (_codeError != null || _ticket == null) {
      setState(() => _fails++);
      return;
    }
    setState(() => _busy = true);
    try {
      await ref.read(sessionProvider.notifier).verifyCode(_ticket!, _code.text);
      if (mounted) _finish();
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _serverError = e.message;
        _fails++;
      });
      if (e.unauthorised && e.message.contains('timed out')) _back();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _finish() {
    final s = ref.read(sessionProvider);
    final next = s.role == AppRole.consumer && !s.onboarded
        ? null // onboarding first; it continues to the remembered place
        : ReturnTo.take(s.role);
    context.go(
      next ??
          switch (s.role) {
            AppRole.professional => Routes.pro,
            AppRole.admin => Routes.admin,
            AppRole.consumer => s.onboarded ? Routes.home : Routes.onboarding,
          },
    );
  }

  void _back() {
    if (_phase == _Phase.verify) {
      setState(() {
        _phase = _Phase.credentials;
        _code.clear();
        _codeAttempted = false;
        _recovery = false;
      });
      return;
    }
    context.go(Routes.welcome);
  }

  void _forgot() =>
      showMfToast(context, context.l10n.onbForgotToast, icon: Symbols.mail);

  @override
  Widget build(BuildContext context) {
    final frame = _phase == _Phase.credentials ? _credentials() : _verify();
    final wide = context.isWide;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: wide ? OnboardingSplit(story: _story, child: frame) : frame,
    );
  }

  SplitStory get _story => switch (_role) {
    AppRole.professional => SplitStory(
      title: l10n.onbProStoryTitle,
      body: l10n.onbProStoryBody,
      points: [
        (Symbols.verified_user, l10n.onbStoryPointTwoStep),
        (Symbols.visibility, l10n.onbProStoryPointClients),
        (Symbols.history, l10n.onbProStoryPointRecorded),
      ],
    ),
    AppRole.admin => SplitStory(
      title: l10n.onbAdminStoryTitle,
      body: l10n.onbAdminStoryBody,
      points: [
        (Symbols.verified_user, l10n.onbStoryPointTwoStep),
        (Symbols.shield_person, l10n.onbAdminStoryPointRoles),
        (Symbols.history, l10n.onbAdminStoryPointAudit),
      ],
    ),
    AppRole.consumer => SplitStory(
      title: l10n.onbLoginTitle,
      body: l10n.onbSignInStoryBody,
    ),
  };

  Widget _credentials() {
    final def = OnboardingSteps.of(OnboardingSteps.login);
    final l = context.l10n;
    final (eye, title, body) = switch (_role) {
      AppRole.professional => (
        l.onbProSignInEye,
        l.onbProSignInTitle,
        l.onbProSignInBody,
      ),
      AppRole.admin => (
        l.onbAdminSignInEye,
        l.onbAdminSignInTitle,
        l.onbAdminSignInBody,
      ),
      AppRole.consumer => (def.eye, def.title, def.body),
    };

    return OnboardingFrame(
      orb: false,
      // Signing in is not part of the new-member flow, so no "Step x of y"
      // progress; the body heading already says "Log in".
      title: _workspace
          ? (_role == AppRole.admin ? l.onbAdminSignInLink : l.onbProSignInLink)
          : null,
      onBack: _back,
      contentKey: 'credentials',
      footer: [
        StepCta(
          label: _workspace ? l.onbContinue : def.cta,
          loading: _busy,
          onPressed: _submitCredentials,
        ),
        if (!_workspace)
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 2,
            children: [
              Text(
                l.onbNewToMettafy,
                style: context.type.bodySmall.copyWith(
                  color: MfColors.light.tx2,
                ),
              ),
              MfButton.ghost(
                label: l.onbCreateAnAccount,
                size: MfButtonSize.regular,
                onPressed: () => context.go(Routes.onboarding),
              ),
            ],
          ),
      ],
      children: [
        if (!context.isWide)
          Center(
            child: OrbitRings(
              size: 84,
              child: ReactiveOrb(
                size: 84,
                state: _busy ? MfOrbState.thinking : MfOrbState.idle,
                draggable: true,
              ),
            ),
          ),
        StepHeading(eye: eye, title: title, body: body),
        if (_serverError != null)
          Semantics(
            liveRegion: true,
            child: MfErrorBanner(
              title: l.onbSignInErrorTitle,
              body: _serverError!,
              icon: Symbols.error,
            ),
          ),
        ShakeOnChange(
          trigger: _shake,
          child: AutofillGroup(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                MfTextField(
                  label: _workspace ? l.onbWorkEmailLabel : l.onbEmailLabel,
                  hint: l.onbEmailHint,
                  controller: _email,
                  error: _emailError,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.email],
                ),
                const SizedBox(height: 16),
                MfTextField(
                  label: l.onbPasswordLabel,
                  hint: l.onbSignInPasswordHint,
                  controller: _password,
                  error: _passwordError,
                  obscure: true,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _submitCredentials(),
                  autofillHints: const [AutofillHints.password],
                ),
                // Where people look for it: right under the password.
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: MfButton.ghost(
                    label: def.alt!,
                    size: MfButtonSize.regular,
                    onPressed: _forgot,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (_workspace)
          WhyCard(l.onbWorkspaceAccountsNote, icon: Symbols.badge),
      ],
    );
  }

  Widget _verify() {
    final l = context.l10n;
    return OnboardingFrame(
      orb: false,
      title: l.onbTwoStepTitle,
      onBack: _back,
      contentKey: _recovery ? 'recovery' : 'verify',
      footer: [
        StepCta(
          label: l.onbVerifyAndSignIn,
          loading: _busy,
          onPressed: _submitCode,
        ),
        MfButton.ghost(
          label: _recovery ? l.onbUseAuthenticator : l.onbUseRecoveryCode,
          expand: true,
          onPressed: () => setState(() {
            _recovery = !_recovery;
            _code.clear();
            _codeAttempted = false;
          }),
        ),
      ],
      children: [
        if (!context.isWide)
          Center(
            child: ReactiveOrb(
              size: 84,
              state: _busy ? MfOrbState.thinking : MfOrbState.listening,
            ),
          ),
        if (_serverError != null)
          Semantics(
            liveRegion: true,
            child: MfErrorBanner(
              title: l.onbSignInErrorTitle,
              body: _serverError!,
              icon: Symbols.error,
            ),
          ),
        StepHeading(
          eye: l.onbSecondStepEye,
          title: _recovery ? l.onbRecoveryTitle : l.onbCodeTitle,
          body: _recovery ? l.onbRecoveryBody : l.onbCodeBody,
        ),
        ShakeOnChange(
          trigger: _shake,
          child: MfTextField(
            key: ValueKey(_recovery),
            label: _recovery ? l.onbRecoveryCodeLabel : l.onbCodeLabel,
            hint: _recovery ? 'xxxx-xxxx' : '000000',
            controller: _code,
            error: _codeError,
            autofocus: true,
            keyboardType: _recovery ? TextInputType.text : TextInputType.number,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _submitCode(),
            autofillHints: _recovery ? null : const [AutofillHints.oneTimeCode],
          ),
        ),
        WhyCard(
          _role == AppRole.admin ? l.onbAdminTwoStepNote : l.onbProTwoStepNote,
          icon: Symbols.shield,
        ),
      ],
    );
  }
}
