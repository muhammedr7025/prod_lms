import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/routing/routes.dart';
import '../features/auth/presentation/providers/session_state.dart';

/// The router guard, as a pure function of the session and the location.
///
/// * Checking the stored session (or it failed with no previous value) → splash.
/// * Signed out → sign-in (remembering where they were going in `?from=`).
/// * Temporary password → the forced password screen; 2FA pending → code screen.
/// * Students stay under `/student`, parents under `/parent`.
String? sessionRedirect(AsyncValue<SessionState> session, Uri uri) {
  final path = uri.path;
  final s = session.value;
  if (s == null) return path == Routes.splash ? null : Routes.splash;

  switch (s) {
    case SignedOut():
      if (path == Routes.signIn) return null;
      final from = _isPortalPath(path) ? uri.toString() : null;
      return Uri(path: Routes.signIn, queryParameters: from == null ? null : {'from': from}).toString();
    case SignedIn(:final user, :final twoFactorPending):
      if (user.mustChangePassword) return path == Routes.forcedPassword ? null : Routes.forcedPassword;
      if (twoFactorPending) return path == Routes.twoFactor ? null : Routes.twoFactor;
      final home = user.isStudent ? Routes.student : Routes.parent;
      bool allowed(String p) => user.isStudent ? _under(p, Routes.student) : _under(p, Routes.parent);
      if (path == Routes.signIn) {
        final from = uri.queryParameters['from'];
        return from != null && allowed(Uri.parse(from).path) ? from : home;
      }
      if (path == '/' || path == Routes.splash || Routes.gates.contains(path)) return home;
      if (_isPortalPath(path) && !allowed(path)) return home;
      return null;
  }
}

bool _under(String path, String root) => path == root || path.startsWith('$root/');

bool _isPortalPath(String path) => _under(path, Routes.student) || _under(path, Routes.parent);
