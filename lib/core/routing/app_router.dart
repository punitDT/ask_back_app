import 'package:go_router/go_router.dart';
import 'package:ask_back_app/features/onboarding/onboarding_screen.dart';
import 'package:ask_back_app/features/connect/connect_screen.dart';
import 'package:ask_back_app/features/today/today_screen.dart';
import 'package:ask_back_app/features/ideas/ideas_screen.dart';
import 'package:ask_back_app/features/plan/plan_screen.dart';
import 'package:ask_back_app/features/insights/insights_screen.dart';
import 'package:ask_back_app/features/account/account_screen.dart';

final routerGoRouter = GoRouter(
  routes: [
    // Shell tabs
    GoRoute(
      path: '/today',
      builder: (context, state) => const TodayScreen(),
      pageBuilder: (context, state) => const NoTransitionPage(
        child: TodayScreen(),
      ),
    ),
    GoRoute(
      path: '/ideas',
      builder: (context, state) => const IdeasScreen(),
      pageBuilder: (context, state) => const NoTransitionPage(
        child: IdeasScreen(),
      ),
    ),
    GoRoute(
      path: '/plan',
      builder: (context, state) => const PlanScreen(),
      pageBuilder: (context, state) => const NoTransitionPage(
        child: PlanScreen(),
      ),
    ),
    GoRoute(
      path: '/insights',
      builder: (context, state) => const InsightsScreen(),
      pageBuilder: (context, state) => const NoTransitionPage(
        child: InsightsScreen(),
      ),
    ),
    GoRoute(
      path: '/account',
      builder: (context, state) => const AccountScreen(),
      pageBuilder: (context, state) => const NoTransitionPage(
        child: AccountScreen(),
      ),
    ),
    // Modal/stack screens (non-tab)
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
      pageBuilder: (context, state) => const NoTransitionPage(
        child: OnboardingScreen(),
      ),
    ),
    GoRoute(
      path: '/connect',
      builder: (context, state) => const ConnectScreen(),
      pageBuilder: (context, state) => const NoTransitionPage(
        child: ConnectScreen(),
      ),
    ),
    // Initial route - onboarding splash
  ],
  initialLocation: '/onboarding',
  refreshListenable: () {}, // ref for riverpod refresh if needed
);

class NoTransitionPage<T> extends TransitionPage<T> {
  const NoTransitionPage({required Widget child})
      : super(
          child: child,
          transitionDuration: Duration.zero,
          reverseTransitionDuration: Duration.zero,
          alignment: 0.0,
        );
}
