import 'app_session.dart';

/// Where a signed-out visitor was heading when the router sent them to
/// Welcome — for example "Book a session" on the public website opens
/// `/app/#/care`. Sign-in and onboarding continue there instead of Home.
///
/// Kept for this page load only (a reload starts fresh) and handed out once.
abstract final class ReturnTo {
  static String? _location;

  /// Called by the router guard for a protected route it redirects away from.
  static void remember(String location) => _location = location;

  static void clear() => _location = null;

  /// The remembered location if [role] may open it, else null. Clears it.
  static String? take(AppRole role) {
    final to = _location;
    _location = null;
    if (to == null) return null;
    final path = Uri.parse(to).path;
    final inPro = path == '/pro' || path.startsWith('/pro/');
    final inAdmin = path == '/admin' || path.startsWith('/admin/');
    return switch (role) {
      AppRole.professional => inPro ? to : null,
      AppRole.admin => inAdmin ? to : null,
      AppRole.consumer => !inPro && !inAdmin ? to : null,
    };
  }
}
