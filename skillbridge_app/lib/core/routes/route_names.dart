/// Every route path in one place. Phase 2+ add auth/profile/test routes here.
abstract final class Routes {
  static const String splash = '/';

  // Bottom-navigation tabs
  static const String home = '/home';
  static const String assessments = '/assessments';
  static const String cvBuilder = '/cv';
  static const String profile = '/profile';

  // Developer-only screen to preview the UI kit (debug builds only)
  static const String uiKit = '/dev/ui-kit';
}
