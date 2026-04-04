import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:shared/utils/theme.dart';
import 'package:shared/utils/constants.dart';
import 'package:go_router/go_router.dart';
import 'screens/auth/auth_screen.dart';
import 'screens/dashboard/dashboard_screen.dart';
import 'screens/content/quiz_manager_screen.dart';
import 'screens/content/story_manager_screen.dart';
import 'screens/users/users_screen.dart';
import 'screens/analytics/analytics_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const ProviderScope(child: AdminApp()));
}

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/auth',
    routes: [
      GoRoute(
        path: '/auth',
        name: 'auth',
        builder: (context, state) => const AuthScreen(),
      ),
      GoRoute(
        path: '/',
        name: 'dashboard',
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: '/content/quiz',
        name: 'quiz_manager',
        builder: (context, state) => const QuizManagerScreen(),
      ),
      GoRoute(
        path: '/content/stories',
        name: 'story_manager',
        builder: (context, state) => const StoryManagerScreen(),
      ),
      GoRoute(
        path: '/users',
        name: 'users',
        builder: (context, state) => const UsersScreen(),
      ),
      GoRoute(
        path: '/analytics',
        name: 'analytics',
        builder: (context, state) => const AnalyticsScreen(),
      ),
    ],
  );
});

class AdminApp extends ConsumerWidget {
  const AdminApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: AppConstants.adminAppName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.adminTheme,
      darkTheme: AppTheme.darkTheme,
      routerConfig: router,
    );
  }
}
