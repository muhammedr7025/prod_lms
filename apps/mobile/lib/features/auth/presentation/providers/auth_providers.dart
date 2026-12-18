import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/network/auth_signals.dart';
import '../../../../core/providers/core_providers.dart';
import '../../data/auth_remote_data_source.dart';
import '../../data/auth_repository_impl.dart';
import '../../domain/auth_repository.dart';
import '../../domain/entities/app_user.dart';
import 'session_state.dart';

part 'auth_providers.g.dart';

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) => AuthRepositoryImpl(
      AuthRemoteDataSource(ref.watch(apiClientProvider)),
      ref.watch(sessionCookieStoreProvider),
      demoBuild: ref.watch(appConfigProvider).demo,
    );

/// The session: restored from the stored cookie at launch, updated by
/// sign-in/out and by session signals from the network layer.
@Riverpod(keepAlive: true)
class SessionController extends _$SessionController {
  AuthRepository get _repo => ref.read(authRepositoryProvider);

  @override
  Future<SessionState> build() async {
    final sub = ref.watch(authSignalsProvider).stream.listen(_onSignal);
    ref.onDispose(sub.cancel);

    if (!await _repo.hasStoredSession()) return const SignedOut();
    try {
      return SignedIn(await _repo.currentUser());
    } on ApiException catch (e) {
      if (e.isOffline || e.isTransient) rethrow; // splash shows "try again"; the cookie is kept
      await _repo.clearLocalSession();
      return SignedOut(notice: e.isSessionEnded ? 'Your session has expired. Sign in again.' : null);
    } on UnsupportedRoleException catch (e) {
      await _repo.signOut();
      return SignedOut(notice: e.message);
    }
  }

  /// Re-reads `/api/me` (after a password change, 2FA, or from the splash retry).
  Future<void> refreshUser() async {
    ref.invalidateSelf();
    try {
      await future;
    } on Object {
      // The provider's state carries the error; the splash screen shows it.
    }
  }

  Future<void> signInWithPassword(String identifier, String password) async {
    await _repo.signInWithPassword(identifier: identifier, password: password);
    await _completeSignIn();
  }

  Future<void> verifyOtp(String phone, String code) async {
    await _repo.verifyOtp(phone: phone, code: code);
    await _completeSignIn();
  }

  Future<void> demoSignIn(String email) async {
    await _repo.demoSignIn(email);
    await _completeSignIn();
  }

  Future<void> changePassword(String current, String next) async {
    await _repo.changePassword(current: current, next: next);
    await _completeSignIn();
  }

  Future<void> verifyTwoFactor(String code) async {
    await _repo.verifyTwoFactor(code);
    final s = state.value;
    if (s is SignedIn) state = AsyncData(s.copyWith(twoFactorPending: false));
  }

  Future<void> signOut({String? notice}) async {
    await _repo.signOut();
    state = AsyncData(SignedOut(notice: notice));
  }

  /// Loads the user after a sign-in call set the cookie. Staff accounts are
  /// signed straight out again with an explanation (thrown to the form).
  Future<void> _completeSignIn() async {
    try {
      state = AsyncData(SignedIn(await _repo.currentUser()));
    } on UnsupportedRoleException {
      await _repo.signOut();
      rethrow;
    }
  }

  void _onSignal(AuthSignal signal) {
    final current = state.value;
    switch (signal) {
      case AuthSignal.sessionEnded:
        if (current is SignedIn) {
          unawaited(_repo.clearLocalSession());
          state = const AsyncData(SignedOut(notice: 'Your session has expired. Sign in again.'));
        }
      case AuthSignal.passwordChangeRequired:
        if (current is SignedIn && !current.user.mustChangePassword) {
          state = AsyncData(current.copyWith(user: current.user.copyWith(mustChangePassword: true)));
        }
      case AuthSignal.twoFactorRequired:
        if (current is SignedIn && !current.twoFactorPending) state = AsyncData(current.copyWith(twoFactorPending: true));
    }
  }
}

/// The signed-in user, or null.
@riverpod
AppUser? currentUser(Ref ref) {
  final s = ref.watch(sessionControllerProvider).value;
  return s is SignedIn ? s.user : null;
}

/// Demo personas for the sign-in screen (DEMO builds against a demo server).
@riverpod
Future<List<DemoPersona>> demoPersonas(Ref ref) => ref.watch(authRepositoryProvider).demoPersonas();
