// Renders every portal screen from real API fixtures at phone and tablet
// sizes and with large text, and fails on any layout overflow or exception.
//
// To look at the screens: SHOTS_DIR=/some/dir flutter test test/widgets/screens_render_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:dio/dio.dart';
import 'package:exatech_portal/app/app.dart';
import 'package:exatech_portal/app/router.dart';
import 'package:exatech_portal/core/config/app_config.dart';
import 'package:exatech_portal/core/network/api_client.dart';
import 'package:exatech_portal/core/network/session_cookie_store.dart';
import 'package:exatech_portal/core/providers/core_providers.dart';
import 'package:exatech_portal/core/storage/key_value_store.dart';
import 'package:exatech_portal/features/shell/presentation/widgets/portal_bottom_nav.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/fixture_server.dart';

const _student = [
  '/student',
  '/student/timetable',
  '/student/notes',
  '/student/work',
  '/student/tests',
  '/student/tests/01a287e4-e9d3-76fb-bfbb-26754a04debc',
  '/student/tests/01a287e4-e9da-7db2-a306-52d517011638',
  '/student/tests/in-progress-demo',
  '/student/marks',
  '/student/fees',
  '/notifications',
];
const _parent = ['/parent', '/parent/attendance', '/parent/marks', '/parent/fees', '/parent/alerts', '/notifications'];

const _sizes = {'phone': Size(360, 740), 'small': Size(320, 640), 'tablet': Size(1100, 820)};

final _shots = Platform.environment['SHOTS_DIR'];

Future<void> _loadFonts() async {
  Future<void> family(String name, List<String> files) async {
    final loader = FontLoader(name);
    for (final f in files) {
      loader.addFont(Future.value(ByteData.sublistView(File(f).readAsBytesSync())));
    }
    await loader.load();
  }

  await family('Barlow', ['assets/fonts/Barlow-Regular.ttf', 'assets/fonts/Barlow-Medium.ttf', 'assets/fonts/Barlow-SemiBold.ttf']);
  await family('BarlowCondensed', [
    'assets/fonts/BarlowCondensed-Medium.ttf',
    'assets/fonts/BarlowCondensed-SemiBold.ttf',
    'assets/fonts/BarlowCondensed-Bold.ttf',
  ]);
  final icons = File('${Platform.environment['FLUTTER_ROOT'] ?? '/var/tmp/flutter'}/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf');
  if (icons.existsSync()) await family('MaterialIcons', [icons.path]);
}

Future<void> _render(WidgetTester tester, {required String role, required String location, required Size size, double textScale = 1}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  tester.platformDispatcher.accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(disableAnimations: true);
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearAllTestValues);

  final kv = InMemoryKeyValueStore();
  await kv.write(SessionCookieStore.storageKey, '[{"n":"exa.session_token","v":"fixture","e":null}]');
  final server = FixtureServer(role);
  final container = ProviderContainer(overrides: [
    appConfigProvider.overrideWithValue(AppConfig(apiBaseUrl: Uri.parse('http://api.test'), webOrigin: 'http://web.test', demo: false)),
    keyValueStoreProvider.overrideWithValue(kv),
    apiClientProvider.overrideWithValue(ApiClient(Dio(BaseOptions(baseUrl: 'http://api.test'))..httpClientAdapter = server)),
  ]);
  addTearDown(container.dispose);

  await tester.pumpWidget(UncontrolledProviderScope(container: container, child: const RepaintBoundary(child: ExatechApp())));
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
  container.read(appRouterProvider).go(location);
  for (var i = 0; i < 20; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }

  expect(tester.takeException(), isNull, reason: '$location rendered without errors');
  expect(find.byType(ErrorWidget), findsNothing);
  final router = container.read(appRouterProvider);
  expect(router.routeInformationProvider.value.uri.path, location, reason: 'not redirected away');
  expect(server.requests.where((r) => r.startsWith('GET')), isNotEmpty);
  final nav = find.byType(PortalBottomNav);
  if (nav.evaluate().isNotEmpty) {
    expect(tester.getTopLeft(nav).dy, greaterThan(size.height * 0.75), reason: 'bottom navigation sits at the bottom');
  }

  final dir = _shots;
  if (dir != null) {
    final boundary = tester.renderObject<RenderRepaintBoundary>(find.byType(RepaintBoundary).first);
    await tester.runAsync(() async {
      final image = await boundary.toImage();
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      final name = '${role}_${location.replaceAll('/', '_')}_${size.width.toInt()}x${size.height.toInt()}@$textScale.png';
      File('$dir/$name').writeAsBytesSync(png!.buffer.asUint8List());
    });
  }
}

void main() {
  setUpAll(_loadFonts);

  for (final (role, locations) in [('student', _student), ('parent', _parent)]) {
    group(role, () {
      for (final location in locations) {
        for (final MapEntry(key: label, value: size) in _sizes.entries) {
          testWidgets('$location · $label', (tester) => _render(tester, role: role, location: location, size: size));
        }
        testWidgets('$location · phone, text ×1.6', (tester) => _render(tester, role: role, location: location, size: _sizes['phone']!, textScale: 1.6));
      }
    });
  }
}
