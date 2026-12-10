import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../core/i18n/i18n.dart';
import '../../../core/session/app_session.dart';
import '../../billing/data/billing_api.dart';
import 'privacy_api.dart';

export '../../../core/i18n/i18n.dart' show AppLanguage, languageProvider;

/// The person's account summary shown on Profile and Settings → Account,
/// from the signed-in session (`/me`).
@immutable
class ProfileSummary {
  const ProfileSummary({
    required this.email,
    required this.phone,
    required this.memberSince,
    required this.ageConfirmed,
  });

  final String email;

  /// Empty when none was added.
  final String phone;

  /// Null until `/me` returns when the account was made.
  final DateTime? memberSince;
  final bool ageConfirmed;
}

final profileProvider = Provider<ProfileSummary>((ref) {
  final s = ref.watch(sessionProvider);
  final since = s.profile['member_since'] ?? s.profile['created_at'];
  return ProfileSummary(
    email: s.email,
    phone: s.profile['phone'] as String? ?? '',
    memberSince: since is String ? DateTime.tryParse(since)?.toLocal() : null,
    // Registration refuses anyone who does not confirm they are 18 or over.
    ageConfirmed: s.signedIn,
  );
});

/// A wellbeing goal chosen in onboarding (MOB / Onboarding / 07 Goals).
/// The enum name is the key stored in `profile["goals"]`.
enum WellbeingGoal {
  sleep(Symbols.bedtime),
  calm(Symbols.spa),
  stress(Symbols.speed),
  mood(Symbols.mood),
  focus(Symbols.center_focus_strong),
  habit(Symbols.event_repeat);

  const WellbeingGoal(this.icon);
  final IconData icon;

  String get label => switch (this) {
    WellbeingGoal.sleep => l10n.profGoalSleep,
    WellbeingGoal.calm => l10n.profGoalCalm,
    WellbeingGoal.stress => l10n.profGoalStress,
    WellbeingGoal.mood => l10n.profGoalMood,
    WellbeingGoal.focus => l10n.profGoalFocus,
    WellbeingGoal.habit => l10n.profGoalHabit,
  };
}

/// Goals from the profile; edits are saved with `PATCH /me` (optimistic,
/// rolled back and rethrown on failure).
class GoalsNotifier extends Notifier<Set<WellbeingGoal>> {
  @override
  Set<WellbeingGoal> build() {
    final raw = ref.watch(sessionProvider.select((s) => s.profile['goals']));
    return {
      for (final g in (raw is List ? raw : const []))
        for (final w in WellbeingGoal.values)
          if (w.name == '$g') w,
    };
  }

  Future<void> toggle(WellbeingGoal g) async {
    final before = state;
    final next = before.contains(g) ? ({...before}..remove(g)) : {...before, g};
    state = next;
    try {
      await ref
          .read(sessionProvider.notifier)
          .updateProfile(
            profile: {
              'goals': [
                for (final w in WellbeingGoal.values)
                  if (next.contains(w)) w.name,
              ],
            },
          );
    } catch (_) {
      if (ref.mounted) state = before;
      rethrow;
    }
  }
}

final goalsProvider = NotifierProvider<GoalsNotifier, Set<WellbeingGoal>>(
  GoalsNotifier.new,
);

/// Free or Mettafy Pro (blueprint §18.2), from `GET /billing/me`. Safety
/// support is outside both.
enum Plan { free, premium }

/// The current plan; Free until billing says otherwise.
final planProvider = Provider<Plan>(
  (ref) => ref.watch(isProProvider) ? Plan.premium : Plan.free,
);

// App language: lib/core/i18n (re-exported below).

/// Sign-in and security preferences (Settings → Account). Two-step comes
/// from the account; the other two are this device's choices.
@immutable
class AccountSecurity {
  const AccountSecurity({
    this.twoStep = false,
    this.appLock = true,
    this.blurPreview = true,
  });

  final bool twoStep;

  /// Locks the app after inactivity (Handoff · privacy in the UI).
  final bool appLock;

  /// Blurs the preview in the task switcher.
  final bool blurPreview;

  AccountSecurity copyWith({bool? twoStep, bool? appLock, bool? blurPreview}) =>
      AccountSecurity(
        twoStep: twoStep ?? this.twoStep,
        appLock: appLock ?? this.appLock,
        blurPreview: blurPreview ?? this.blurPreview,
      );
}

class AccountSecurityNotifier extends Notifier<AccountSecurity> {
  bool _appLock = true;
  bool _blur = true;

  @override
  AccountSecurity build() => AccountSecurity(
    twoStep: ref.watch(sessionProvider.select((s) => s.mfaEnabled)),
    appLock: _appLock,
    blurPreview: _blur,
  );

  void update(AccountSecurity Function(AccountSecurity) f) {
    final next = f(state);
    _appLock = next.appLock;
    _blur = next.blurPreview;
    state = next.copyWith(twoStep: state.twoStep);
  }

  Future<void> changePassword(String current, String next) =>
      ref.read(privacyApiProvider).changePassword(current, next);

  /// `{secret, otpauth_uri}` for an authenticator app.
  Future<Map<String, dynamic>> startTwoStep() =>
      ref.read(privacyApiProvider).startTwoStep();

  Future<void> confirmTwoStep(String code) async {
    await ref.read(privacyApiProvider).confirmTwoStep(code);
    await ref.read(sessionProvider.notifier).refreshMe();
  }
}

final accountSecurityProvider =
    NotifierProvider<AccountSecurityNotifier, AccountSecurity>(
      AccountSecurityNotifier.new,
    );

@immutable
class SignedInDevice {
  const SignedInDevice(
    this.name,
    this.detail,
    this.icon, {
    this.current = false,
  });
  final String name;
  final String detail;
  final IconData icon;
  final bool current;
}

/// Only this device for now: the server does not list sessions yet.
final devicesProvider = Provider<List<SignedInDevice>>((ref) {
  ref.watch(languageProvider);
  final (name, icon) = kIsWeb
      ? (l10n.profDeviceBrowser, Symbols.language)
      : switch (defaultTargetPlatform) {
          TargetPlatform.android => (l10n.profDevicePhone, Symbols.smartphone),
          TargetPlatform.iOS => (l10n.profDeviceIos, Symbols.smartphone),
          TargetPlatform.windows => (
            l10n.profDeviceWindows,
            Symbols.desktop_windows,
          ),
          TargetPlatform.macOS => (l10n.profDeviceMac, Symbols.laptop_mac),
          _ => (l10n.profDeviceOther, Symbols.devices),
        };
  return [SignedInDevice(name, l10n.profDeviceActiveNow, icon, current: true)];
});
