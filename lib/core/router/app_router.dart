import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// ─── Route names ─────────────────────────────────────────────────────────────
abstract class AppRoutes {
  // Onboarding / Auth
  static const splash       = 'splash';
  static const onboarding   = 'onboarding';
  static const assessment   = 'assessment';
  static const login        = 'login';
  static const register     = 'register';
  static const forgotPw     = 'forgot-password';

  // Main shell
  static const dashboard    = 'dashboard';
  static const rhythm       = 'rhythm';
  static const rhythmSession = 'rhythm-session';
  static const prayer       = 'prayer';
  static const prayerDetail = 'prayer-detail';
  static const journal      = 'journal';
  static const journalEntry = 'journal-entry';
  static const profile      = 'profile';
  static const settings     = 'settings';
}

// ─── Route paths ─────────────────────────────────────────────────────────────
abstract class AppPaths {
  static const splash        = '/';
  static const onboarding    = '/onboarding';
  static const assessment    = '/onboarding/assessment';
  static const login         = '/auth/login';
  static const register      = '/auth/register';
  static const forgotPw      = '/auth/forgot-password';
  static const dashboard     = '/home';
  static const rhythm        = '/rhythm';
  static const rhythmSession = '/rhythm/session';
  static const prayer        = '/prayer';
  static const prayerDetail  = '/prayer/:id';
  static const journal       = '/journal';
  static const journalEntry  = '/journal/:id';
  static const profile       = '/profile';
  static const settings      = '/settings';
}

// ─── Router ──────────────────────────────────────────────────────────────────
final appRouter = GoRouter(
  initialLocation: AppPaths.splash,
  debugLogDiagnostics: false,
  routes: [
    GoRoute(
      path: AppPaths.splash,
      name: AppRoutes.splash,
      builder: (context, state) => const _StubScreen(label: 'Splash'),
    ),
    GoRoute(
      path: AppPaths.onboarding,
      name: AppRoutes.onboarding,
      builder: (context, state) => const _StubScreen(label: 'Onboarding'),
      routes: [
        GoRoute(
          path: 'assessment',
          name: AppRoutes.assessment,
          builder: (context, state) =>
              const _StubScreen(label: 'Assessment'),
        ),
      ],
    ),
    GoRoute(
      path: AppPaths.login,
      name: AppRoutes.login,
      builder: (context, state) => const _StubScreen(label: 'Login'),
    ),
    GoRoute(
      path: AppPaths.register,
      name: AppRoutes.register,
      builder: (context, state) => const _StubScreen(label: 'Register'),
    ),
    GoRoute(
      path: AppPaths.forgotPw,
      name: AppRoutes.forgotPw,
      builder: (context, state) =>
          const _StubScreen(label: 'Forgot Password'),
    ),
    GoRoute(
      path: AppPaths.dashboard,
      name: AppRoutes.dashboard,
      builder: (context, state) => const _StubScreen(label: 'Dashboard'),
    ),
    GoRoute(
      path: AppPaths.rhythm,
      name: AppRoutes.rhythm,
      builder: (context, state) => const _StubScreen(label: 'Rhythm'),
      routes: [
        GoRoute(
          path: 'session',
          name: AppRoutes.rhythmSession,
          builder: (context, state) =>
              const _StubScreen(label: 'Rhythm Session'),
        ),
      ],
    ),
    GoRoute(
      path: AppPaths.prayer,
      name: AppRoutes.prayer,
      builder: (context, state) => const _StubScreen(label: 'Prayer'),
      routes: [
        GoRoute(
          path: ':id',
          name: AppRoutes.prayerDetail,
          builder: (context, state) =>
              _StubScreen(label: 'Prayer #${state.pathParameters['id']}'),
        ),
      ],
    ),
    GoRoute(
      path: AppPaths.journal,
      name: AppRoutes.journal,
      builder: (context, state) => const _StubScreen(label: 'Journal'),
      routes: [
        GoRoute(
          path: ':id',
          name: AppRoutes.journalEntry,
          builder: (context, state) =>
              _StubScreen(label: 'Journal #${state.pathParameters['id']}'),
        ),
      ],
    ),
    GoRoute(
      path: AppPaths.profile,
      name: AppRoutes.profile,
      builder: (context, state) => const _StubScreen(label: 'Profile'),
    ),
    GoRoute(
      path: AppPaths.settings,
      name: AppRoutes.settings,
      builder: (context, state) => const _StubScreen(label: 'Settings'),
    ),
  ],
);

/// Temporary stub screen used during Phase 0.
/// Replace each instance with its real screen widget in Phase 1.
class _StubScreen extends StatelessWidget {
  const _StubScreen({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          label,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}
