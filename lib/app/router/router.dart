
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/app/router/scaffold_with_nav_bar.dart';
import 'package:myapp/features/ai_daily_plan/ai_daily_plan_screen.dart';
import 'package:myapp/features/analytics/analytics_screen.dart';
import 'package:myapp/features/habit_tracker/habit_tracker_screen.dart';
import 'package:myapp/features/mood_tracking/mood_tracking_screen.dart';
import 'package:myapp/features/onboarding/onboarding_screen.dart';
import 'package:myapp/features/settings/settings_screen.dart';
import 'package:myapp/features/splash/splash_screen.dart';
import 'package:myapp/features/task_management/task_management_screen.dart';

class AppRouter {
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    navigatorKey: _rootNavigatorKey,
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return ScaffoldWithNavBar(child: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (context, state) => const AiDailyPlanScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/tasks',
                builder: (context, state) => const TaskManagementScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/habits',
                builder: (context, state) => const HabitTrackerScreen(),
              ),
            ],
          ),
           StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/analytics',
                builder: (context, state) => const AnalyticsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/settings',
                builder: (context, state) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/mood',
        builder: (context, state) => const MoodTrackingScreen(),
      ),
    ],
  );
}
