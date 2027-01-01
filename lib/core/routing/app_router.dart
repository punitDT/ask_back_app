import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:ask_back_app/features/onboarding/onboarding_screen.dart';
import 'package:ask_back_app/features/auth/sign_in_screen.dart';
import 'package:ask_back_app/features/connect/connect_screen.dart';
import 'package:ask_back_app/features/connect/add_comments_screen.dart';
import 'package:ask_back_app/features/today/today_screen.dart';
import 'package:ask_back_app/features/ideas/ideas_screen.dart';
import 'package:ask_back_app/features/ideas/idea_detail_screen.dart';
import 'package:ask_back_app/features/ideas/script_screen.dart';
import 'package:ask_back_app/features/prompter/prompter_screen.dart';
import 'package:ask_back_app/features/share_card/share_card_screen.dart';
import 'package:ask_back_app/features/ideas/ab_test_screen.dart';
import 'package:ask_back_app/features/plan/plan_screen.dart';
import 'package:ask_back_app/features/plan/schedule_screen.dart';
import 'package:ask_back_app/features/plan/planned_post_screen.dart';
import 'package:ask_back_app/features/plan/batch_checklist_screen.dart';
import 'package:ask_back_app/features/plan/notifications_screen.dart';
import 'package:ask_back_app/features/insights/insights_screen.dart';
import 'package:ask_back_app/features/insights/history_screen.dart';
import 'package:ask_back_app/features/insights/language_mix_screen.dart';
import 'package:ask_back_app/features/collab/collab_screen.dart';
import 'package:ask_back_app/features/collab/share_link_screen.dart';
import 'package:ask_back_app/features/collab/output_languages_screen.dart';
import 'package:ask_back_app/features/collab/reply_templates_screen.dart';
import 'package:ask_back_app/features/account/account_screen.dart';
import 'package:ask_back_app/features/account/edit_profile_screen.dart';
import 'package:ask_back_app/features/account/go_pro_screen.dart';
import 'package:ask_back_app/features/account/help_privacy_screen.dart';
import 'package:ask_back_app/features/account/connected_accounts_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/onboarding',
  routes: [
    GoRoute(path: '/onboarding', builder: (context, state) => const OnboardingScreen()),
    GoRoute(path: '/sign-in', builder: (context, state) => const SignInScreen()),
    GoRoute(path: '/connect', builder: (context, state) => const ConnectScreen()),
    GoRoute(path: '/add-comments', builder: (context, state) => const AddCommentsScreen()),
    GoRoute(path: '/idea/:id', builder: (context, state) => IdeaDetailScreen(ideaId: state.pathParameters['id'] ?? 'dinner')),
    GoRoute(path: '/script/:id', builder: (context, state) => ScriptScreen(ideaId: state.pathParameters['id'] ?? 'dinner')),
    GoRoute(path: '/prompter/:id', builder: (context, state) => PrompterScreen(ideaId: state.pathParameters['id'] ?? 'dinner')),
    GoRoute(path: '/share-card/:id', builder: (context, state) => ShareCardScreen(ideaId: state.pathParameters['id'] ?? 'dinner')),
    GoRoute(path: '/ab-test/:id', builder: (context, state) => ABTestScreen(ideaId: state.pathParameters['id'] ?? 'dinner')),
    GoRoute(path: '/schedule/:id', builder: (context, state) => ScheduleScreen(ideaId: state.pathParameters['id'] ?? 'dinner')),
    GoRoute(path: '/planned/:day', builder: (context, state) => PlannedPostScreen(day: state.pathParameters['day'] ?? 'mon')),
    GoRoute(path: '/batch-checklist', builder: (context, state) => const BatchChecklistScreen()),
    GoRoute(path: '/notifications', builder: (context, state) => const NotificationsScreen()),
    GoRoute(path: '/history', builder: (context, state) => const HistoryScreen()),
    GoRoute(path: '/language-mix', builder: (context, state) => const LanguageMixScreen()),
    GoRoute(path: '/collab', builder: (context, state) => const CollabScreen()),
    GoRoute(path: '/share-link/:id', builder: (context, state) => ShareLinkScreen(ideaId: state.pathParameters['id'] ?? 'dinner')),
    GoRoute(path: '/output-languages', builder: (context, state) => const OutputLanguagesScreen()),
    GoRoute(path: '/reply-templates', builder: (context, state) => const ReplyTemplatesScreen()),
    GoRoute(path: '/edit-profile', builder: (context, state) => const EditProfileScreen()),
    GoRoute(path: '/go-pro', builder: (context, state) => const GoProScreen()),
    GoRoute(path: '/help-privacy', builder: (context, state) => const HelpPrivacyScreen()),
    GoRoute(path: '/connected-accounts', builder: (context, state) => const ConnectedAccountsScreen()),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) => AppShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(routes: [GoRoute(path: '/today', builder: (context, state) => const TodayScreen())]),
        StatefulShellBranch(routes: [GoRoute(path: '/ideas', builder: (context, state) => const IdeasScreen())]),
        StatefulShellBranch(routes: [GoRoute(path: '/plan', builder: (context, state) => const PlanScreen())]),
        StatefulShellBranch(routes: [GoRoute(path: '/insights', builder: (context, state) => const InsightsScreen())]),
        StatefulShellBranch(routes: [GoRoute(path: '/account', builder: (context, state) => const AccountScreen())]),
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
