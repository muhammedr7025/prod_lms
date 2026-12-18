import 'package:exatech_portal/app/app.dart';
import 'package:exatech_portal/core/config/app_config.dart';
import 'package:exatech_portal/core/network/api_exception.dart';
import 'package:exatech_portal/core/providers/core_providers.dart';
import 'package:exatech_portal/features/auth/domain/auth_repository.dart';
import 'package:exatech_portal/features/auth/domain/entities/app_user.dart';
import 'package:exatech_portal/features/auth/presentation/providers/auth_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// In-memory auth: `anjali` / `right-password` signs in with a temporary password.
class _FakeAuth implements AuthRepository {
  bool signedIn = false;

  @override
  Future<bool> hasStoredSession() async => signedIn;

  @override
  Future<AppUser> currentUser() async => const AppUser(
        id: 'u1',
        name: 'Anjali Menon',
        email: 'anjali@example.test',
        initials: 'AM',
        role: PortalRole.student,
        roleLabel: 'Student',
        scopeLabel: 'DM-A',
        institutionName: 'Exatech',
        mustChangePassword: true,
      );

  @override
  Future<void> signInWithPassword({required String identifier, required String password}) async {
    if (password != 'right-password') {
      throw const ApiException(code: 'INVALID_EMAIL_OR_PASSWORD', message: 'Invalid email or password', status: 401);
    }
    signedIn = true;
  }

  @override
  Future<List<DemoPersona>> demoPersonas() async => const [];

  @override
  Future<void> signOut() async => signedIn = false;

  @override
  Future<void> clearLocalSession() async => signedIn = false;

  @override
  Future<void> sendOtp(String phone) async {}
  @override
  Future<void> verifyOtp({required String phone, required String code}) async {}
  @override
  Future<void> demoSignIn(String email) async {}
  @override
  Future<void> changePassword({required String current, required String next}) async {}
  @override
  Future<void> verifyTwoFactor(String code) async {}
}

void main() {
  testWidgets('signed out → sign-in; wrong password shows the API message; then the forced password gate', (tester) async {
    final auth = _FakeAuth();
    await tester.pumpWidget(ProviderScope(
      overrides: [
        appConfigProvider.overrideWithValue(AppConfig(apiBaseUrl: Uri.parse('http://api.test'), webOrigin: 'http://web.test', demo: false)),
        authRepositoryProvider.overrideWithValue(auth),
      ],
      child: const ExatechApp(),
    ));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);

    await tester.tap(find.byKey(const Key('sign-in')));
    await tester.pump();
    expect(find.text('Enter your email, mobile number or admission number'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('identifier')), 'anjali');
    await tester.enterText(find.byKey(const Key('password')), 'nope');
    await tester.tap(find.byKey(const Key('sign-in')));
    await tester.pumpAndSettle();
    expect(find.text('Invalid email or password'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('password')), 'right-password');
    await tester.tap(find.byKey(const Key('sign-in')));
    await tester.pumpAndSettle();
    expect(find.text('Welcome back'), findsNothing);
    expect(find.text('Choose your own password'), findsOneWidget, reason: 'held on the forced password screen');
  });
}
