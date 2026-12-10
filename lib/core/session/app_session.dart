import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../api/api_client.dart';
import '../api/api_providers.dart';

/// Roles. Navigation is role-based: a person only ever sees the destinations
/// their role allows. (Real enforcement happens on the backend — never by
/// hiding buttons.)
enum AppRole { consumer, professional, admin }

/// Light / dark / system.
class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ThemeMode.system;
  void set(ThemeMode m) => state = m;
  void toggle(Brightness current) =>
      state = current == Brightness.dark ? ThemeMode.light : ThemeMode.dark;
}

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);

/// Who is signed in, from the Mettafy API (`/auth/*`, `/me`).
@immutable
class SessionState {
  const SessionState({
    this.signedIn = false,
    this.onboarded = false,
    this.role = AppRole.consumer,
    this.userId,
    this.email = '',
    this.firstName = '',
    this.fullName = '',
    this.initials = '',
    this.mfaEnabled = false,
    this.profile = const {},
    this.status = 'active',
    this.joinedAt,
  });

  factory SessionState.fromJson(Map<String, dynamic> j) => SessionState(
    signedIn: true,
    onboarded: j['onboarded'] as bool? ?? false,
    role: AppRole.values.byName(j['role'] as String),
    userId: j['id'] as String?,
    email: j['email'] as String? ?? '',
    firstName: j['first_name'] as String? ?? '',
    fullName: j['full_name'] as String? ?? '',
    initials: j['initials'] as String? ?? '',
    mfaEnabled: j['mfa_enabled'] as bool? ?? false,
    profile: (j['profile'] as Map?)?.cast<String, dynamic>() ?? const {},
    status: j['status'] as String? ?? 'active',
    joinedAt: DateTime.tryParse(j['created_at'] as String? ?? '')?.toLocal(),
  );

  final bool signedIn;
  final bool onboarded;
  final AppRole role;
  final String? userId;
  final String email;
  final String firstName;
  final String fullName;
  final String initials;
  final bool mfaEnabled;

  /// Onboarding answers and preferences (goals, language, routine times…).
  final Map<String, dynamic> profile;

  /// `active` or `pending_deletion` (the account is due to be deleted).
  final String status;
  bool get deletionPending => status == 'pending_deletion';

  /// When the account was created ("Member since").
  final DateTime? joinedAt;
}

/// Result of the password step.
sealed class SignInOutcome {
  const SignInOutcome();
}

class SignedIn extends SignInOutcome {
  const SignedIn(this.session);
  final SessionState session;
}

/// Professionals and admins: ask for the 6-digit code next.
class CodeRequired extends SignInOutcome {
  const CodeRequired(this.ticket);
  final String ticket;
}

/// The account was deleted and sits in cold storage; the password matched.
/// Offer to bring it back with [SessionNotifier.restoreAccount].
class RestoreAvailable extends SignInOutcome {
  const RestoreAvailable(this.ticket);
  final String ticket;
}

class SessionNotifier extends Notifier<SessionState> {
  ApiClient get _api => ref.read(apiClientProvider);

  @override
  SessionState build() {
    ref.read(apiClientProvider).onSessionExpired = () =>
        state = const SessionState();
    return const SessionState();
  }

  /// Startup: reuse saved tokens if they're still good.
  Future<void> restore() async {
    await _api.tokens.load();
    if (!_api.tokens.hasSession) return;
    try {
      final me = await _api.get('/me') as Map<String, dynamic>;
      state = SessionState.fromJson(me);
    } on ApiException catch (e) {
      if (!e.offline) await _api.tokens.clear();
    }
  }

  Future<SignInOutcome> signIn({
    required String email,
    required String password,
    AppRole role = AppRole.consumer,
  }) async {
    final j =
        await _api.post('/auth/login', {
              'email': email.trim(),
              'password': password,
              'role': role.name,
            })
            as Map<String, dynamic>;
    return _outcome(j);
  }

  Future<SignInOutcome> _outcome(Map<String, dynamic> j) async {
    if (j['restore_available'] == true) {
      return RestoreAvailable(j['restore_ticket'] as String);
    }
    if (j['mfa_required'] == true) {
      return CodeRequired(j['mfa_ticket'] as String);
    }
    return SignedIn(await _accept(j));
  }

  /// Brings a deleted account back from cold storage, everything as it was.
  Future<SignInOutcome> restoreAccount(String ticket) async {
    final j =
        await _api.post('/auth/restore', {'ticket': ticket})
            as Map<String, dynamic>;
    return _outcome(j);
  }

  Future<SessionState> verifyCode(String ticket, String code) async {
    final j =
        await _api.post('/auth/mfa', {'ticket': ticket, 'code': code.trim()})
            as Map<String, dynamic>;
    return _accept(j);
  }

  Future<SessionState> register({
    required String email,
    required String password,
    required String firstName,
  }) async {
    final j =
        await _api.post('/auth/register', {
              'email': email.trim(),
              'password': password,
              'first_name': firstName.trim(),
              'confirm_adult': true,
            })
            as Map<String, dynamic>;
    return _accept(j);
  }

  /// Saves onboarding answers and marks the account ready.
  Future<void> completeOnboarding({
    String? firstName,
    Map<String, dynamic> profile = const {},
  }) async {
    final j =
        await _api.post('/me/onboarding', {
              'first_name': ?firstName,
              'profile': profile,
            })
            as Map<String, dynamic>;
    state = SessionState.fromJson(j);
  }

  /// Merges preference changes into the stored profile.
  Future<void> updateProfile({
    String? firstName,
    String? fullName,
    Map<String, dynamic>? profile,
  }) async {
    final j =
        await _api.patch('/me', {
              'first_name': ?firstName,
              'full_name': ?fullName,
              'profile': ?profile,
            })
            as Map<String, dynamic>;
    state = SessionState.fromJson(j);
  }

  Future<void> refreshMe() async {
    final me = await _api.get('/me') as Map<String, dynamic>;
    state = SessionState.fromJson(me);
  }

  /// `under_age` removes the account at once; otherwise the 30-day
  /// deletion window starts, after which the account moves to cold storage
  /// (restorable by signing in). Either way this device signs out.
  Future<void> deleteAccount({String reason = 'requested'}) async {
    await _api.post('/me/delete', {'reason': reason});
    await signOut();
  }

  Future<void> signOut() async {
    await _api.tokens.clear();
    state = const SessionState();
  }

  Future<SessionState> _accept(Map<String, dynamic> j) async {
    await _api.tokens.save(
      j['access_token'] as String,
      j['refresh_token'] as String,
    );
    state = SessionState.fromJson(j['user'] as Map<String, dynamic>);
    return state;
  }
}

final sessionProvider = NotifierProvider<SessionNotifier, SessionState>(
  SessionNotifier.new,
);
