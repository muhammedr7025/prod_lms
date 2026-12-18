import 'package:flutter/foundation.dart';

import '../../domain/entities/app_user.dart';

/// Where the person is in the session lifecycle; drives the router guard.
@immutable
sealed class SessionState {
  const SessionState();
}

class SignedOut extends SessionState {
  const SignedOut({this.notice});

  /// Why they were signed out ("Your session has expired"), shown on sign-in.
  final String? notice;
}

class SignedIn extends SessionState {
  const SignedIn(this.user, {this.twoFactorPending = false});
  final AppUser user;

  /// The account uses 2-step verification and this session has not passed it.
  final bool twoFactorPending;

  SignedIn copyWith({AppUser? user, bool? twoFactorPending}) =>
      SignedIn(user ?? this.user, twoFactorPending: twoFactorPending ?? this.twoFactorPending);
}
