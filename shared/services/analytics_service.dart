import 'package:cloud_firestore/cloud_firestore.dart';

class AnalyticsService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<Map<String, int>> getStarsByCategory(String userId) async {
    final snapshot = await _firestore
        .collection('progress')
        .where('userId', isEqualTo: userId)
        .get();

    final Map<String, int> starsByCategory = {};
    for (var doc in snapshot.docs) {
      final data = doc.data();
      final category = data['category'] as String;
      final stars = data['starsEarned'] as int? ?? 0;
      starsByCategory[category] = (starsByCategory[category] ?? 0) + stars;
    }
    return starsByCategory;
  }

  Future<List<Map<String, dynamic>>> getDailyProgress(String userId, int days) async {
    final endDate = DateTime.now();
    final startDate = endDate.subtract(Duration(days: days - 1));

    final snapshot = await _firestore
        .collection('analytics')
        .where('userId', isEqualTo: userId)
        .where('timestamp', isGreaterThanOrEqualTo: Timestamp.fromDate(startDate))
        .orderBy('timestamp')
        .get();

    final Map<String, Map<String, dynamic>> dailyData = {};
    for (var i = 0; i < days; i++) {
      final date = startDate.add(Duration(days: i));
      final dateKey = '${date.year}-${date.month}-${date.day}';
      dailyData[dateKey] = {
        'date': dateKey,
        'stars': 0,
        'timeSpent': 0,
      };
    }

    for (var doc in snapshot.docs) {
      final data = doc.data();
      final timestamp = (data['timestamp'] as Timestamp).toDate();
      final dateKey = '${timestamp.year}-${timestamp.month}-${timestamp.day}';
      if (dailyData.containsKey(dateKey)) {
        dailyData[dateKey]!['stars'] = (dailyData[dateKey]!['stars'] as int) + (data['stars'] as int? ?? 0);
        dailyData[dateKey]!['timeSpent'] = (dailyData[dateKey]!['timeSpent'] as int) + (data['timeSpent'] as int? ?? 0);
      }
    }

    return dailyData.values.toList();
  }

  Future<Map<String, int>> getTimeSpentByGame(String userId) async {
    final snapshot = await _firestore
        .collection('analytics')
        .where('userId', isEqualTo: userId)
        .get();

    final Map<String, int> timeByGame = {};
    for (var doc in snapshot.docs) {
      final data = doc.data();
      final category = data['category'] as String;
      final timeSpent = data['timeSpent'] as int? ?? 0;
      timeByGame[category] = (timeByGame[category] ?? 0) + timeSpent;
    }
    return timeByGame;
  }

  Future<Map<String, int>> getSkillsMastery(String userId) async {
    final snapshot = await _firestore
        .collection('analytics')
        .where('userId', isEqualTo: userId)
        .get();

    final Map<String, int> skills = {
      'memory': 0,
      'logic': 0,
      'vocabulary': 0,
      'speed': 0,
    };

    for (var doc in snapshot.docs) {
      final data = doc.data();
      final category = data['category'] as String;
      final correct = data['answersCorrect'] as int? ?? 0;
      final total = data['answersTotal'] as int? ?? 1;
      final accuracy = total > 0 ? (correct / total * 100).round() : 0;

      switch (category) {
        case 'memory':
        case 'puzzle':
          skills['memory'] = (skills['memory']! + accuracy) ~/ 2;
          break;
        case 'quiz':
        case 'crossword':
          skills['vocabulary'] = (skills['vocabulary']! + accuracy) ~/ 2;
          break;
        case 'dragdrop':
          skills['logic'] = (skills['logic']! + accuracy) ~/ 2;
          break;
      }

      if (accuracy > 75) {
        skills['speed'] = (skills['speed']! + accuracy) ~/ 2;
      }
    }

    return skills;
  }

  Future<Map<String, dynamic>> getUserStats(String userId) async {
    final analyticsSnapshot = await _firestore
        .collection('analytics')
        .where('userId', isEqualTo: userId)
        .get();

    final progressSnapshot = await _firestore
        .collection('progress')
        .where('userId', isEqualTo: userId)
        .get();

    int totalTime = 0;
    int totalStars = 0;
    int totalCorrect = 0;
    int totalQuestions = 0;
    int gamesPlayed = 0;

    for (var doc in analyticsSnapshot.docs) {
      final data = doc.data();
      totalTime += data['timeSpent'] as int? ?? 0;
      totalCorrect += data['answersCorrect'] as int? ?? 0;
      totalQuestions += data['answersTotal'] as int? ?? 0;
      gamesPlayed++;
    }

    for (var doc in progressSnapshot.docs) {
      final data = doc.data();
      totalStars += data['starsEarned'] as int? ?? 0;
    }

    return {
      'totalTime': totalTime,
      'totalStars': totalStars,
      'gamesPlayed': gamesPlayed,
      'accuracy': totalQuestions > 0 ? ((totalCorrect / totalQuestions) * 100).round() : 0,
      'averageScore': gamesPlayed > 0 ? (totalStars / gamesPlayed).round() : 0,
    };
  }

  Future<List<Map<String, dynamic>>> getAdminAnalytics() async {
    final usersSnapshot = await _firestore.collection('users').get();
    final analyticsSnapshot = await _firestore.collection('analytics').limit(1000).get();

    final totalUsers = usersSnapshot.docs.length;
    final parentUsers = usersSnapshot.docs.where((doc) => doc['role'] == 'parent').length;
    final kidUsers = usersSnapshot.docs.where((doc) => doc['role'] == 'kid').length;

    int totalGamesPlayed = 0;
    int totalStars = 0;
    final Map<String, int> gamesByCategory = {};

    for (var doc in analyticsSnapshot.docs) {
      final data = doc.data();
      totalGamesPlayed++;
      totalStars += data['stars'] as int? ?? 0;
      final category = data['category'] as String;
      gamesByCategory[category] = (gamesByCategory[category] ?? 0) + 1;
    }

    String mostPopularGame = 'quiz';
    int maxCount = 0;
    gamesByCategory.forEach((category, count) {
      if (count > maxCount) {
        maxCount = count;
        mostPopularGame = category;
      }
    });

    return [
      {
        'metric': 'Total Users',
        'value': totalUsers,
        'detail': '$parentUsers parents, $kidUsers kids',
      },
      {
        'metric': 'Total Games Played',
        'value': totalGamesPlayed,
        'detail': 'Across all users',
      },
      {
        'metric': 'Average Stars',
        'value': totalUsers > 0 ? (totalStars / totalUsers).round() : 0,
        'detail': 'Stars per user',
      },
      {
        'metric': 'Most Popular Game',
        'value': mostPopularGame,
        'detail': '$maxCount plays',
      },
    ];
  }
}
