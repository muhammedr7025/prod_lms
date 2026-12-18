// Contract check against a running API (demo mode). Skipped unless LIVE_API is set:
//   flutter test test/live --dart-define=LIVE_API=http://localhost:4300 --dart-define=LIVE_ORIGIN=http://localhost:3300
// Read-only apart from creating and ending two demo sessions.
@Tags(['live'])
library;

import 'package:exatech_portal/core/config/app_config.dart';
import 'package:exatech_portal/core/providers/core_providers.dart';
import 'package:exatech_portal/core/storage/key_value_store.dart';
import 'package:exatech_portal/features/auth/domain/entities/app_user.dart';
import 'package:exatech_portal/features/auth/presentation/providers/auth_providers.dart';
import 'package:exatech_portal/features/auth/presentation/providers/session_state.dart';
import 'package:exatech_portal/features/children/presentation/providers/children_providers.dart';
import 'package:exatech_portal/features/fees/presentation/providers/fees_providers.dart';
import 'package:exatech_portal/features/home/presentation/providers/home_providers.dart';
import 'package:exatech_portal/features/marks/presentation/providers/marks_providers.dart';
import 'package:exatech_portal/features/notes/presentation/providers/notes_providers.dart';
import 'package:exatech_portal/features/tests/presentation/providers/tests_providers.dart';
import 'package:exatech_portal/features/timetable/presentation/providers/timetable_providers.dart';
import 'package:exatech_portal/features/work/presentation/providers/work_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';

const _api = String.fromEnvironment('LIVE_API');
const _origin = String.fromEnvironment('LIVE_ORIGIN');

ProviderContainer _container() => ProviderContainer(overrides: [
      appConfigProvider.overrideWithValue(AppConfig(apiBaseUrl: Uri.parse(_api), webOrigin: _origin.isEmpty ? _api : _origin, demo: true)),
      keyValueStoreProvider.overrideWithValue(InMemoryKeyValueStore()),
    ]);

Future<T> _load<T>(ProviderContainer c, ProviderListenable<Future<T>> p) async {
  final sub = c.listen(p, (_, _) {});
  try {
    return await sub.read();
  } finally {
    sub.close();
  }
}

void main() {
  test('student: demo sign-in, every screen parses, sign out', () async {
    final c = _container();
    addTearDown(c.dispose);
    expect(await _load(c, sessionControllerProvider.future), isA<SignedOut>());
    await c.read(sessionControllerProvider.notifier).demoSignIn('anjali.menon@example.test');
    final s = c.read(sessionControllerProvider).requireValue as SignedIn;
    expect(s.user.role, PortalRole.student);

    final home = await _load(c, portalHomeProvider.future);
    expect(home.student.batchCode, isNotEmpty);
    expect((await _load(c, testsListProvider.future)).footer, isNotEmpty);
    expect((await _load(c, portalFeesProvider.future)).instalments, isNotEmpty);
    expect((await _load(c, portalTimetableProvider().future)).days, hasLength(7));
    await _load(c, portalMarksProvider.future);
    await _load(c, portalNotesProvider.future);
    await _load(c, portalWorkProvider.future);

    await c.read(sessionControllerProvider.notifier).signOut();
    expect(c.read(sessionCookieStoreProvider).hasSession, isFalse);
  }, skip: _api.isEmpty ? 'set --dart-define=LIVE_API=…' : false);

  test('parent: children, per-child home and fees', () async {
    final c = _container();
    addTearDown(c.dispose);
    await _load(c, sessionControllerProvider.future);
    await c.read(sessionControllerProvider.notifier).demoSignIn('suresh.menon@example.test');
    final kids = await _load(c, portalChildrenProvider.future);
    expect(kids.length, greaterThanOrEqualTo(2));
    for (final kid in kids) {
      await c.read(selectedChildProvider.notifier).select(kid.studentId);
      final home = await _load(c, portalHomeProvider.future);
      expect(home.student.studentId, kid.studentId);
      expect((await _load(c, portalFeesProvider.future)).studentId, kid.studentId);
    }
    await c.read(sessionControllerProvider.notifier).signOut();
  }, skip: _api.isEmpty ? 'set --dart-define=LIVE_API=…' : false);
}
