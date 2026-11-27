import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/assessment/screens/assessments_tab_screen.dart';
import '../../features/cv_builder/screens/cv_tab_screen.dart';
import '../../features/dashboard/screens/home_tab_screen.dart';
import '../../features/dev/screens/ui_kit_screen.dart';
import '../../features/settings/screens/profile_tab_screen.dart';
import '../../features/shell/screens/main_shell.dart';
import '../../features/splash/screens/splash_screen.dart';
import 'route_names.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

/// App router. StatefulShellRoute keeps each tab's own navigation stack and
/// scroll position alive when switching tabs (no duplicate screens).
///
/// Phase 2 adds a `redirect` that reads the Firebase auth state + profile
/// completion and sends the user to Login / Profile Setup / Home.
final appRouterProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: Routes.splash,
    debugLogDiagnostics: kDebugMode,
    routes: [
      GoRoute(
        path: Routes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      if (kDebugMode)
        GoRoute(
          path: Routes.uiKit,
          parentNavigatorKey: _rootNavigatorKey,
          builder: (context, state) => const UiKitScreen(),
        ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(
              path: Routes.home,
              builder: (context, state) => const HomeTabScreen(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: Routes.assessments,
              builder: (context, state) => const AssessmentsTabScreen(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: Routes.cvBuilder,
              builder: (context, state) => const CvTabScreen(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: Routes.profile,
              builder: (context, state) => const ProfileTabScreen(),
            ),
          ]),
        ],
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Page not found')),
      body: Center(child: Text('No page at ${state.uri.path}')),
    ),
  );
  ref.onDispose(router.dispose);
  return router;
});
