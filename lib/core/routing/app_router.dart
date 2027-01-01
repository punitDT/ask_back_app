import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:ask_back_app/features/onboarding/onboarding_screen.dart';
import 'package:ask_back_app/features/connect/connect_screen.dart';
import 'package:ask_back_app/features/today/today_screen.dart';
import 'package:ask_back_app/features/ideas/ideas_screen.dart';
import 'package:ask_back_app/features/plan/plan_screen.dart';
import 'package:ask_back_app/features/insights/insights_screen.dart';
import 'package:ask_back_app/features/account/account_screen.dart';
import 'package:ask_back_app/features/collab/collab_screen.dart';
import 'package:ask_back_app/features/share_card/share_card_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/onboarding',
  routes: [
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: '/connect',
      builder: (context, state) => const ConnectScreen(),
    ),
    GoRoute(
      path: '/collab',
      builder: (context, state) => const CollabScreen(),
    ),
    GoRoute(
      path: '/share-card',
      builder: (context, state) => const ShareCardScreen(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          AppShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(routes: [
          GoRoute(path: '/today', builder: (context, state) => const TodayScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/ideas', builder: (context, state) => const IdeasScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/plan', builder: (context, state) => const PlanScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/insights', builder: (context, state) => const InsightsScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/account', builder: (context, state) => const AccountScreen()),
        ]),
      ],
    ),
  ],
);

class AppShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const AppShell({super.key, required this.navigationShell});

  void _onTap(int index) {
    navigationShell.goBranch(index, initialLocation: index == navigationShell.currentIndex);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: navigationShell),
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: _onTap,
        height: 68.h,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.today_outlined), selectedIcon: Icon(Icons.today), label: 'Today'),
          NavigationDestination(icon: Icon(Icons.lightbulb_outline), selectedIcon: Icon(Icons.lightbulb), label: 'Ideas'),
          NavigationDestination(icon: Icon(Icons.event_note_outlined), selectedIcon: Icon(Icons.event_note), label: 'Plan'),
          NavigationDestination(icon: Icon(Icons.insights_outlined), selectedIcon: Icon(Icons.insights), label: 'Insights'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Me'),
        ],
      ),
    );
  }
}
