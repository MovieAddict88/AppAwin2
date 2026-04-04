import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/widgets/category_icon.dart';
import 'package:shared/utils/constants.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.parentDashboard),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => context.go('/parent'),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => context.go('/settings'),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.purple.shade100, Colors.blue.shade100],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Text(
                'Choose a Game!',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple,
                ),
              ),
              const SizedBox(height: 30),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  padding: const EdgeInsets.all(20),
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 20,
                  children: const [
                    _GameCard(
                      category: 'quiz',
                      title: 'Quiz',
                      color: Colors.purple,
                      icon: Icons.quiz,
                    ),
                    _GameCard(
                      category: 'dragdrop',
                      title: 'Drag & Drop',
                      color: Colors.orange,
                      icon: Icons.compare_arrows,
                    ),
                    _GameCard(
                      category: 'puzzle',
                      title: 'Puzzle',
                      color: Colors.blue,
                      icon: Icons.extension,
                    ),
                    _GameCard(
                      category: 'memory',
                      title: 'Memory',
                      color: Colors.pink,
                      icon: Icons.style,
                    ),
                    _GameCard(
                      category: 'crossword',
                      title: 'Crossword',
                      color: Colors.teal,
                      icon: Icons.grid_on,
                    ),
                    _GameCard(
                      category: 'story',
                      title: 'Story',
                      color: Colors.amber,
                      icon: Icons.menu_book,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GameCard extends StatelessWidget {
  final String category;
  final String title;
  final Color color;
  final IconData icon;

  const _GameCard({
    required this.category,
    required this.title,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (category == 'story') {
          context.go('/story');
        } else {
          context.go('/category/$category');
        }
      },
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: [color.withOpacity(0.7), color],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 60,
                color: Colors.white,
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
