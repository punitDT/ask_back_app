import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:ask_back_app/features/onboarding/onboarding_screen.dart';
import 'package:ask_back_app/features/connect/connect_screen.dart';
import 'package:ask_back_app/features/today/today_screen.dart';
import 'package:ask_back_app/features/ideas/ideas_screen.dart';
import 'package:ask_back_app/features/plan/plan_screen.dart';
import 'package:ask_back_app/features/insights/insights_screen.dart';
import 'package:ask_back_app/features/account/account_screen.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/today',
      builder: (context, state) => const TodayScreen(),
      pageBuilder: (context, state) => NoTransitionPage(
        child: TodayScreen(),
      ),
    ),
    GoRoute(
      path: '/ideas',
      builder: (context, state) => const IdeasScreen(),
      pageBuilder: (context, state) => NoTransitionPage(
        child: IdeasScreen(),
      ),
    ),
    GoRoute(
      path: '/plan',
      builder: (context, state) => const PlanScreen(),
      pageBuilder: (context, state) => NoTransitionPage(
        child: PlanScreen(),
      ),
    ),
    GoRoute(
      path: '/insights',
      builder: (context, state) => const InsightsScreen(),
      pageBuilder: (context, state) => NoTransitionPage(
        child: InsightsScreen(),
      ),
    ),
    GoRoute(
      path: '/account',
      builder: (context, state) => const AccountScreen(),
      pageBuilder: (context, state) => NoTransitionPage(
        child: AccountScreen(),
      ),
    ),
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
      pageBuilder: (context, state) => NoTransitionPage(
        child: OnboardingScreen(),
      ),
    ),
    GoRoute(
      path: '/connect',
      builder: (context, state) => const ConnectScreen(),
      pageBuilder: (context, state) => NoTransitionPage(
        child: ConnectScreen(),
      ),
    ),
  ],
  initialLocation: '/onboarding',
);

class NoTransitionPage<T> extends MaterialPage<T> {
  const NoTransitionPage({required Widget child, Duration? transitionDuration})
      : super(
          child: child,
          transitionDuration: transitionDuration ?? Duration.zero,
          reverseTransitionDuration: transitionDuration == null ? Duration.zero : Duration.zero,
        );
}
