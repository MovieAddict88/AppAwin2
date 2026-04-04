import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:shared/utils/theme.dart';
import 'package:shared/utils/constants.dart';
import 'package:go_router/go_router.dart';
import 'screens/auth/auth_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/parent/parent_dashboard_screen.dart';
import 'screens/settings/settings_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const ProviderScope(child: KidApp()));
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
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/parent',
        name: 'parent',
        builder: (context, state) => const ParentDashboardScreen(),
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/quiz',
        name: 'quiz',
        builder: (context, state) {
          final level = int.tryParse(state.uri.queryParameters['level'] ?? '1') ?? 1;
          return QuizGameScreen(level: level);
        },
      ),
      GoRoute(
        path: '/dragdrop',
        name: 'dragdrop',
        builder: (context, state) {
          final level = int.tryParse(state.uri.queryParameters['level'] ?? '1') ?? 1;
          return DragDropGameScreen(level: level);
        },
      ),
      GoRoute(
        path: '/puzzle',
        name: 'puzzle',
        builder: (context, state) {
          final level = int.tryParse(state.uri.queryParameters['level'] ?? '1') ?? 1;
          return PuzzleGameScreen(level: level);
        },
      ),
      GoRoute(
        path: '/memory',
        name: 'memory',
        builder: (context, state) {
          final level = int.tryParse(state.uri.queryParameters['level'] ?? '1') ?? 1;
          return MemoryGameScreen(level: level);
        },
      ),
      GoRoute(
        path: '/crossword',
        name: 'crossword',
        builder: (context, state) {
          final level = int.tryParse(state.uri.queryParameters['level'] ?? '1') ?? 1;
          return CrosswordGameScreen(level: level);
        },
      ),
      GoRoute(
        path: '/story',
        name: 'story',
        builder: (context, state) => const StoryScreen(),
      ),
      GoRoute(
        path: '/category/:category',
        name: 'category',
        builder: (context, state) {
          final category = state.pathParameters['category'] ?? 'quiz';
          return CategoryLevelsScreen(category: category);
        },
      ),
    ],
  );
});

class KidApp extends ConsumerWidget {
  const KidApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.kidTheme,
      routerConfig: router,
    );
  }
}

// Placeholder imports - will create these screens
class QuizGameScreen extends StatelessWidget {
  final int level;
  const QuizGameScreen({super.key, required this.level});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Quiz - Level $level')),
      body: const Center(child: Text('Quiz Game - Coming Soon')),
    );
  }
}

class DragDropGameScreen extends StatelessWidget {
  final int level;
  const DragDropGameScreen({super.key, required this.level});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Drag & Drop - Level $level')),
      body: const Center(child: Text('Drag & Drop Game - Coming Soon')),
    );
  }
}

class PuzzleGameScreen extends StatelessWidget {
  final int level;
  const PuzzleGameScreen({super.key, required this.level});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Puzzle - Level $level')),
      body: const Center(child: Text('Puzzle Game - Coming Soon')),
    );
  }
}

class MemoryGameScreen extends StatelessWidget {
  final int level;
  const MemoryGameScreen({super.key, required this.level});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Memory - Level $level')),
      body: const Center(child: Text('Memory Game - Coming Soon')),
    );
  }
}

class CrosswordGameScreen extends StatelessWidget {
  final int level;
  const CrosswordGameScreen({super.key, required this.level});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Crossword - Level $level')),
      body: const Center(child: Text('Crossword Game - Coming Soon')),
    );
  }
}

class CategoryLevelsScreen extends StatelessWidget {
  final String category;
  const CategoryLevelsScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('$category Levels')),
      body: const Center(child: Text('Category Levels - Coming Soon')),
    );
  }
}
