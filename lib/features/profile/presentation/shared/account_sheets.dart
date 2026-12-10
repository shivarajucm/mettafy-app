import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/api/api_client.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/session/app_session.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/profile_repository.dart';

String _msg(Object e) => e is ApiException ? e.message : l10n.profErrorGeneric;

/// Settings → Account → Edit: name.
Future<void> showEditDetails(BuildContext context) => showMfSheet<void>(
  context,
  title: context.l10n.profYourDetails,
  scrollable: true,
  builder: (_) => const _EditDetails(),
);

/// Settings → Account → Change password.
Future<void> showChangePassword(BuildContext context) => showMfSheet<void>(
  context,
  title: context.l10n.profChangePassword,
  scrollable: true,
  builder: (_) => const _ChangePassword(),
);

/// Two-step setup with an authenticator app: the key is shown as text (and
/// can be copied), then the person confirms with a code.
Future<void> showTwoStepSetup(BuildContext context) => showMfSheet<void>(
  context,
  title: context.l10n.profTwoStepSetupTitle,
  scrollable: true,
  builder: (_) => const _TwoStepSetup(),
);

class _EditDetails extends ConsumerStatefulWidget {
  const _EditDetails();

  @override
  ConsumerState<_EditDetails> createState() => _EditDetailsState();
}

class _EditDetailsState extends ConsumerState<_EditDetails> {
  late String _first = ref.read(sessionProvider).firstName;
  late String _full = ref.read(sessionProvider).fullName;
  String? _error;
  bool _busy = false;

  Future<void> _save() async {
    if (_first.trim().isEmpty) {
      return setState(() => _error = context.l10n.profNameRequired);
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref
          .read(sessionProvider.notifier)
          .updateProfile(
            firstName: _first.trim(),
            fullName: _full.trim().isEmpty ? _first.trim() : _full.trim(),
          );
      if (mounted) {
        Navigator.pop(context);
        showMfToast(context, context.l10n.profDetailsSaved);
      }
    } catch (e) {
      if (mounted) setState(() => _error = _msg(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MfTextField(
          label: l.profCallYouLabel,
          initialValue: _first,
          onChanged: (v) => _first = v,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.givenName],
        ),
        const SizedBox(height: 16),
        MfTextField(
          label: l.profFullName,
          helper: l.profFullNameHelper,
          initialValue: _full,
          onChanged: (v) => _full = v,
          error: _error,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _save(),
          autofillHints: const [AutofillHints.name],
        ),
        const SizedBox(height: 8),
        Text(
          l.profChangeEmailNote,
          style: context.type.caption.copyWith(color: context.mf.tx2),
        ),
        const SizedBox(height: 16),
        MfButton(
          label: _busy ? l.profSaveSaving : l.profSave,
          expand: true,
          onPressed: _busy ? null : _save,
        ),
      ],
    );
  }
}

class _ChangePassword extends ConsumerStatefulWidget {
  const _ChangePassword();

  @override
  ConsumerState<_ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends ConsumerState<_ChangePassword> {
  String _current = '';
  String _next = '';
  String _again = '';
  String? _currentError;
  String? _nextError;
  bool _busy = false;

  Future<void> _save() async {
    setState(() {
      final l = context.l10n;
      _currentError = _current.isEmpty ? l.profCurrentPasswordRequired : null;
      _nextError = _next.length < 12
          ? l.profPasswordRule
          : _next != _again
          ? l.profPasswordsDiffer
          : null;
    });
    if (_currentError != null || _nextError != null) return;
    setState(() => _busy = true);
    try {
      await ref
          .read(accountSecurityProvider.notifier)
          .changePassword(_current, _next);
      if (mounted) {
        Navigator.pop(context);
        showMfToast(context, context.l10n.profPasswordChanged);
      }
    } on ApiException catch (e) {
      if (mounted) {
        setState(
          () => e.status == 400
              ? _currentError = e.message
              : _nextError = e.message,
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AutofillGroup(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MfTextField(
            label: l.profCurrentPassword,
            obscure: true,
            error: _currentError,
            onChanged: (v) => _current = v,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.password],
          ),
          const SizedBox(height: 16),
          MfTextField(
            label: l.profNewPassword,
            obscure: true,
            helper: l.profPasswordRule,
            onChanged: (v) => _next = v,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.newPassword],
          ),
          const SizedBox(height: 16),
          MfTextField(
            label: l.profNewPasswordAgain,
            obscure: true,
            error: _nextError,
            onChanged: (v) => _again = v,
            onSubmitted: (_) => _save(),
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.newPassword],
          ),
          const SizedBox(height: 16),
          MfButton(
            label: _busy ? l.profSaveSaving : l.profChangePassword,
            expand: true,
            onPressed: _busy ? null : _save,
          ),
        ],
      ),
    );
  }
}

class _TwoStepSetup extends ConsumerStatefulWidget {
  const _TwoStepSetup();

  @override
  ConsumerState<_TwoStepSetup> createState() => _TwoStepSetupState();
}

class _TwoStepSetupState extends ConsumerState<_TwoStepSetup> {
  String? _secret;
  String? _loadError;
  String _code = '';
  String? _codeError;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    setState(() => _loadError = null);
    try {
      final j = await ref.read(accountSecurityProvider.notifier).startTwoStep();
      if (mounted) setState(() => _secret = j['secret'] as String);
    } catch (e) {
      if (mounted) setState(() => _loadError = _msg(e));
    }
  }

  /// "ABCD EFGH IJKL …" — easier to type into an app.
  String get _grouped => [
    for (var i = 0; i < _secret!.length; i += 4)
      _secret!.substring(i, (i + 4).clamp(0, _secret!.length)),
  ].join(' ');

  Future<void> _confirm() async {
    if (_code.trim().length < 6) {
      return setState(() => _codeError = context.l10n.profCodeRequired);
    }
    setState(() {
      _busy = true;
      _codeError = null;
    });
    try {
      await ref.read(accountSecurityProvider.notifier).confirmTwoStep(_code);
      if (mounted) {
        Navigator.pop(context);
        showMfToast(context, context.l10n.profTwoStepOn);
      }
    } catch (e) {
      if (mounted) setState(() => _codeError = _msg(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final l = context.l10n;
    if (_loadError != null) {
      return MfErrorBanner(
        title: l.profTwoStepLoadError,
        body: _loadError!,
        onRetry: _start,
      );
    }
    if (_secret == null) {
      return const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          MfSkeleton(height: 16),
          SizedBox(height: 12),
          MfSkeleton(height: 48),
        ],
      );
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.profTwoStepStep1, style: t.bodySmall),
        const SizedBox(height: 12),
        MfCard(
          variant: MfCardVariant.soft,
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.profSetupKeyCaption,
                      style: t.caption.copyWith(color: c.tx2),
                    ),
                    const SizedBox(height: 4),
                    SelectableText(
                      _grouped,
                      semanticsLabel: l.profSetupKeyLabel(_grouped),
                      style: t.cardTitle.tabular,
                    ),
                  ],
                ),
              ),
              MfIconButton(
                icon: Symbols.content_copy,
                label: l.profCopySetupKey,
                onPressed: () async {
                  await Clipboard.setData(ClipboardData(text: _secret!));
                  if (context.mounted) showMfToast(context, l.profKeyCopied);
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(l.profTwoStepTimeBased, style: t.caption.copyWith(color: c.tx2)),
        const SizedBox(height: 16),
        Text(l.profTwoStepStep2, style: t.bodySmall),
        const SizedBox(height: 8),
        MfTextField(
          label: l.profCode,
          keyboardType: TextInputType.number,
          error: _codeError,
          onChanged: (v) => _code = v,
          onSubmitted: (_) => _confirm(),
          textInputAction: TextInputAction.done,
          autofillHints: const [AutofillHints.oneTimeCode],
        ),
        const SizedBox(height: 16),
        MfButton(
          label: _busy ? l.profChecking : l.profTurnOn,
          expand: true,
          onPressed: _busy ? null : _confirm,
        ),
      ],
    );
  }
}
