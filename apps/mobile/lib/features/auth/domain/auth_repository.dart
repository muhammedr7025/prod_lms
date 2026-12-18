import 'entities/app_user.dart';

/// Session lifecycle against Better Auth (`/api/auth/*`) and `/api/me`.
/// Implementations throw `ApiException` (server/network) or
/// [UnsupportedRoleException] (a staff account).
abstract interface class AuthRepository {
  /// A session cookie is stored on the device (it may still be revoked).
  Future<bool> hasStoredSession();

  /// `GET /api/me`, mapped to the portal user.
  Future<AppUser> currentUser();

  Future<void> signInWithPassword({required String identifier, required String password});
  Future<void> sendOtp(String phone);
  Future<void> verifyOtp({required String phone, required String code});
  Future<void> demoSignIn(String email);

  /// Demo personas for the portal roles (empty when the server is not in demo mode).
  Future<List<DemoPersona>> demoPersonas();

  Future<void> changePassword({required String current, required String next});
  Future<void> verifyTwoFactor(String code);

  /// Signs out on the server (best effort) and forgets the local session.
  Future<void> signOut();

  /// Forgets the local session only (after the server said it ended).
  Future<void> clearLocalSession();
}
