import '../../../core/network/api_exception.dart';
import '../../../core/network/session_cookie_store.dart';
import '../domain/auth_repository.dart';
import '../domain/entities/app_user.dart';
import 'auth_remote_data_source.dart';
import 'dtos/me_dto.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._remote, this._cookies, {required this.demoBuild});

  final AuthRemoteDataSource _remote;
  final SessionCookieStore _cookies;
  /// DEMO build flag: only then are demo personas offered.
  final bool demoBuild;

  static const _portalRoles = {'student', 'parent'};

  @override
  Future<bool> hasStoredSession() async {
    await _cookies.load();
    return _cookies.hasSession;
  }

  @override
  Future<AppUser> currentUser() async => mapMe(await _remote.me());

  /// DTO → entity: resolves the portal role and rejects staff accounts.
  static AppUser mapMe(MeDto me) {
    final role = switch (me.membership.roleKey) {
      'student' => PortalRole.student,
      'parent' => PortalRole.parent,
      _ => null,
    };
    if (role == null) throw UnsupportedRoleException(me.membership.roleLabel);
    return AppUser(
      id: me.user.id,
      name: me.user.name,
      email: me.user.email,
      initials: me.user.initials,
      role: role,
      roleLabel: me.membership.roleLabel,
      scopeLabel: me.membership.scopeLabel,
      institutionName: me.institution.name,
      readOnly: me.readOnly,
      impersonatedBy: me.impersonation?.byName,
      mustChangePassword: me.mustChangePassword,
      twoFactorEnabled: me.user.twoFactorEnabled,
      demoMode: me.demoMode,
    );
  }

  @override
  Future<void> signInWithPassword({required String identifier, required String password}) async {
    await _cookies.clear();
    await _remote.passwordLogin(identifier.trim(), password);
  }

  @override
  Future<void> sendOtp(String phone) => _remote.sendOtp(phone);

  @override
  Future<void> verifyOtp({required String phone, required String code}) async {
    await _cookies.clear();
    try {
      await _remote.verifyOtp(phone, code);
    } on ApiException catch (e) {
      if (e.message == 'Invalid OTP') {
        throw ApiException(code: e.code, status: e.status, message: 'That code is not right — check and try again');
      }
      rethrow;
    }
  }

  @override
  Future<void> demoSignIn(String email) async {
    await _cookies.clear();
    await _remote.demoLogin(email);
  }

  @override
  Future<List<DemoPersona>> demoPersonas() async {
    if (!demoBuild) return const [];
    if (!await _remote.serverDemoMode()) return const [];
    final accounts = await _remote.demoAccounts();
    return [
      for (final a in accounts)
        if (_portalRoles.contains(a.roleKey)) DemoPersona(email: a.email, name: a.name, label: a.label, scope: a.scope),
    ];
  }

  @override
  Future<void> changePassword({required String current, required String next}) async {
    try {
      await _remote.changePassword(current, next);
    } on ApiException catch (e) {
      // Better Auth says "Invalid password" for a wrong current password.
      if (RegExp('invalid password', caseSensitive: false).hasMatch(e.message)) {
        throw ApiException(code: e.code, status: e.status, message: 'That is not your current password', fields: const {'current': 'That is not your current password'});
      }
      rethrow;
    }
  }

  @override
  Future<void> verifyTwoFactor(String code) => _remote.verifyTwoFactor(code);

  @override
  Future<void> signOut() async {
    try {
      await _remote.signOut();
    } on ApiException {
      // Offline or already expired: forgetting the cookie locally is enough.
    } finally {
      await _cookies.clear();
    }
  }

  @override
  Future<void> clearLocalSession() => _cookies.clear();
}
