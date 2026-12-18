import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../core/routing/routes.dart';
import '../core/widgets/exa_button.dart';
import '../features/alerts/presentation/screens/alerts_screen.dart';
import '../features/attendance/presentation/screens/attendance_screen.dart';
import '../features/auth/presentation/providers/auth_providers.dart';
import '../features/auth/presentation/screens/change_password_screen.dart';
import '../features/auth/presentation/screens/sign_in_screen.dart';
import '../features/auth/presentation/screens/splash_screen.dart';
import '../features/auth/presentation/screens/two_factor_screen.dart';
import '../features/fees/presentation/screens/fees_screen.dart';
import '../features/home/presentation/screens/parent_home_screen.dart';
import '../features/home/presentation/screens/student_home_screen.dart';
import '../features/marks/presentation/screens/marks_screen.dart';
import '../features/notes/presentation/screens/notes_screen.dart';
import '../features/notifications/presentation/screens/notifications_screen.dart';
import '../features/shell/presentation/screens/portal_shell.dart';
import '../features/shell/presentation/widgets/portal_destinations.dart';
import '../features/tests/presentation/screens/test_screen.dart';
import '../features/tests/presentation/screens/tests_list_screen.dart';
import '../features/timetable/presentation/screens/timetable_screen.dart';
import '../features/work/presentation/screens/work_screen.dart';
import 'session_redirect.dart';

part 'router.g.dart';

final _rootKey = GlobalKey<NavigatorState>(debugLabel: 'root');

/// The app's router. Created once; re-evaluates its guard whenever the session changes.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final refresh = ValueNotifier<int>(0);
  ref.listen(sessionControllerProvider, (_, _) => refresh.value++);

  final router = GoRouter(
    navigatorKey: _rootKey,
    initialLocation: Routes.splash,
    refreshListenable: refresh,
    redirect: (context, state) => sessionRedirect(ref.read(sessionControllerProvider), state.uri),
    errorBuilder: (context, state) => const _NotFoundScreen(),
    routes: [
      GoRoute(path: Routes.splash, builder: (_, _) => const SplashScreen()),
      GoRoute(path: Routes.signIn, builder: (_, _) => const SignInScreen()),
      GoRoute(path: Routes.forcedPassword, builder: (_, _) => const ChangePasswordScreen(forced: true)),
      GoRoute(path: Routes.twoFactor, builder: (_, _) => const TwoFactorScreen()),
      GoRoute(path: Routes.changePassword, builder: (_, _) => const ChangePasswordScreen(forced: false)),
      GoRoute(path: Routes.notifications, builder: (_, _) => const NotificationsScreen()),
      _portalShell(studentDestinations, {
        Routes.student: (_, _) => const StudentHomeScreen(),
        Routes.studentTimetable: (_, _) => const TimetableScreen(),
        Routes.studentNotes: (_, _) => const NotesScreen(),
        Routes.studentWork: (_, _) => const WorkScreen(),
        Routes.studentTests: (_, _) => const TestsListScreen(),
        Routes.studentMarks: (_, _) => const MarksScreen(),
        Routes.studentFees: (_, _) => const FeesScreen(),
      }, subRoutes: {
        // Taking a test covers the shell (no bottom navigation to wander off with).
        Routes.studentTests: [
          GoRoute(
            path: ':id',
            parentNavigatorKey: _rootKey,
            builder: (_, state) => TestScreen(testId: state.pathParameters['id']!),
          ),
        ],
      }),
      _portalShell(parentDestinations, {
        Routes.parent: (_, _) => const ParentHomeScreen(),
        Routes.parentAttendance: (_, _) => const AttendanceScreen(),
        Routes.parentMarks: (_, _) => const MarksScreen(),
        Routes.parentFees: (_, _) => const FeesScreen(),
        Routes.parentAlerts: (_, _) => const AlertsScreen(),
      }),
    ],
  );
  ref.onDispose(() {
    router.dispose();
    refresh.dispose();
  });
  return router;
}

/// One `StatefulShellRoute` (a branch per destination, each with its own stack).
StatefulShellRoute _portalShell(
  List<PortalDestination> destinations,
  Map<String, GoRouterWidgetBuilder> screens, {
  Map<String, List<RouteBase>> subRoutes = const {},
}) {
  assert(destinations.length == screens.length, 'one screen per destination');
  return StatefulShellRoute.indexedStack(
    builder: (context, state, shell) => PortalShell(navigationShell: shell, destinations: destinations, childParam: state.uri.queryParameters['child']),
    branches: [
      for (final d in destinations)
        StatefulShellBranch(
          routes: [GoRoute(path: d.path, builder: screens[d.path], routes: subRoutes[d.path] ?? const [])],
        ),
    ],
  );
}

class _NotFoundScreen extends StatelessWidget {
  const _NotFoundScreen();

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('This page is not in the app', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 12),
                ExaButton.primary(label: 'Go home', onPressed: () => context.go('/')),
              ],
            ),
          ),
        ),
      );
}
