import 'package:flutter/material.dart';

class AppHelpers {
  static int calculateStars(double percentage) {
    if (percentage >= AppConstants.starThreshold3) return 3;
    if (percentage >= AppConstants.starThreshold2) return 2;
    if (percentage >= AppConstants.starThreshold1) return 1;
    return 0;
  }

  static int calculateQuizScore(int correct, int wrong, int timeRemaining) {
    return (correct * AppConstants.quizBaseScore) -
        (wrong * AppConstants.quizWrongAnswerPenalty) +
        (timeRemaining > 0 ? AppConstants.quizTimeBonus : 0);
  }

  static int calculatePuzzleScore(int moves, int timeSpent, int gridSize) {
    final baseScore = AppConstants.puzzleBaseScore * gridSize;
    return baseScore - (moves * AppConstants.puzzleMovePenalty);
  }

  static int calculateMemoryScore(int attempts, int timeSpent, int pairs) {
    final baseScore = AppConstants.memoryBaseScore * pairs;
    return baseScore - (attempts * AppConstants.memoryAttemptPenalty);
  }

  static int calculateCrosswordScore(int correctWords) {
    return correctWords * AppConstants.crosswordScorePerWord;
  }

  static String formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final secs = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  static String formatDuration(int seconds) {
    if (seconds < 60) return '${seconds}s';
    if (seconds < 3600) return '${(seconds / 60).toStringAsFixed(1)}m';
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    return '${hours}h ${minutes}m';
  }

  static bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  static bool isValidPassword(String password) {
    return password.length >= 6;
  }

  static void showSnackBar(BuildContext context, String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  static Future<bool> showConfirmDialog(
    BuildContext context,
    String title,
    String message,
  ) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  static List<T> shuffleList<T>(List<T> list) {
    final shuffled = List<T>.from(list);
    shuffled.shuffle();
    return shuffled;
  }

  static int generateRandomId() {
    return DateTime.now().millisecondsSinceEpoch + (DateTime.now().microsecond % 1000);
  }
}
