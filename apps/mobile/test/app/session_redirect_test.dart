import 'package:exatech_portal/app/session_redirect.dart';
import 'package:exatech_portal/features/auth/domain/entities/app_user.dart';
import 'package:exatech_portal/features/auth/presentation/providers/session_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

AppUser _user(PortalRole role, {bool mustChange = false}) => AppUser(
      id: 'u1',
      name: 'Test Person',
      email: 't@example.test',
      initials: 'TP',
      role: role,
      roleLabel: role.name,
      scopeLabel: '',
      institutionName: 'Exatech',
      mustChangePassword: mustChange,
    );

String? go(AsyncValue<SessionState> s, String location) => sessionRedirect(s, Uri.parse(location));

void main() {
  const signedOut = AsyncData<SessionState>(SignedOut());
  final student = AsyncData<SessionState>(SignedIn(_user(PortalRole.student)));
  final parent = AsyncData<SessionState>(SignedIn(_user(PortalRole.parent)));

  test('waits on the splash while the session is restored', () {
    expect(go(const AsyncLoading(), '/student'), '/splash');
    expect(go(const AsyncLoading(), '/splash'), isNull);
  });

  test('signed out → sign-in, remembering the deep link', () {
    expect(go(signedOut, '/splash'), '/sign-in');
    expect(go(signedOut, '/sign-in'), isNull);
    expect(go(signedOut, '/student/tests/abc'), '/sign-in?from=%2Fstudent%2Ftests%2Fabc');
  });

  test('after sign-in: home, or the remembered link when it suits the role', () {
    expect(go(student, '/sign-in'), '/student');
    expect(go(student, '/sign-in?from=%2Fstudent%2Ftests%2Fabc'), '/student/tests/abc');
    expect(go(parent, '/sign-in?from=%2Fstudent%2Ftests%2Fabc'), '/parent');
    expect(go(parent, '/splash'), '/parent');
  });

  test('each role stays in its own portal', () {
    expect(go(student, '/parent/fees'), '/student');
    expect(go(parent, '/student/notes'), '/parent');
    expect(go(student, '/student/fees'), isNull);
    expect(go(parent, '/parent/fees?child=x'), isNull);
    expect(go(student, '/notifications'), isNull);
    expect(go(student, '/studentish'), isNull, reason: 'prefix match is by segment');
  });

  test('a temporary password holds them on the password screen', () {
    final forced = AsyncData<SessionState>(SignedIn(_user(PortalRole.student, mustChange: true)));
    expect(go(forced, '/student'), '/password');
    expect(go(forced, '/password'), isNull);
  });

  test('pending 2-step verification holds them on the code screen', () {
    final pending = AsyncData<SessionState>(SignedIn(_user(PortalRole.parent), twoFactorPending: true));
    expect(go(pending, '/parent'), '/two-factor');
    expect(go(pending, '/two-factor'), isNull);
    expect(go(parent, '/two-factor'), '/parent');
  });
}
