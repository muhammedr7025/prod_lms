import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_user.freezed.dart';

/// Which portal this account opens. Staff accounts use the web app.
enum PortalRole { student, parent }

/// The signed-in person, as the app needs it.
@freezed
abstract class AppUser with _$AppUser {
  const factory AppUser({
    required String id,
    required String name,
    required String email,
    required String initials,
    required PortalRole role,
    required String roleLabel,
    /// "DM-A" / "2 children"
    required String scopeLabel,
    required String institutionName,
    @Default(false) bool readOnly,
    /// "Viewing as … (read-only)" banner when a Super Admin impersonates.
    String? impersonatedBy,
    @Default(false) bool mustChangePassword,
    @Default(false) bool twoFactorEnabled,
    @Default(false) bool demoMode,
  }) = _AppUser;

  const AppUser._();

  String get firstName => name.split(RegExp(r'\s+')).first;
  bool get isStudent => role == PortalRole.student;
  bool get isParent => role == PortalRole.parent;
}

/// A seeded demo persona (sign-in screen, DEMO builds only).
@freezed
abstract class DemoPersona with _$DemoPersona {
  const factory DemoPersona({required String email, required String name, required String label, required String scope}) = _DemoPersona;
}

/// Signed in with an account that has no student/parent role.
class UnsupportedRoleException implements Exception {
  const UnsupportedRoleException(this.roleLabel);
  final String roleLabel;

  String get message => '$roleLabel accounts use the Exatech web app. This app is for students and parents.';

  @override
  String toString() => message;
}
