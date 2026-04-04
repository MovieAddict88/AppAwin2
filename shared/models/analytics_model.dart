import 'package:cloud_firestore/cloud_firestore.dart';

class AnalyticsModel {
  final String id;
  final String userId;
  final String category;
  final int level;
  final int score;
  final int stars;
  final int timeSpent;
  final int answersCorrect;
  final int answersTotal;
  final DateTime timestamp;
  final String sessionId;

  AnalyticsModel({
    required this.id,
    required this.userId,
    required this.category,
    required this.level,
    required this.score,
    required this.stars,
    required this.timeSpent,
    required this.answersCorrect,
    required this.answersTotal,
    required this.timestamp,
    required this.sessionId,
  });

  factory AnalyticsModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return AnalyticsModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      category: data['category'] ?? '',
      level: data['level'] ?? 1,
      score: data['score'] ?? 0,
      stars: data['stars'] ?? 0,
      timeSpent: data['timeSpent'] ?? 0,
      answersCorrect: data['answersCorrect'] ?? 0,
      answersTotal: data['answersTotal'] ?? 0,
      timestamp: (data['timestamp'] as Timestamp).toDate(),
      sessionId: data['sessionId'] ?? '',
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'category': category,
      'level': level,
      'score': score,
      'stars': stars,
      'timeSpent': timeSpent,
      'answersCorrect': answersCorrect,
      'answersTotal': answersTotal,
      'timestamp': Timestamp.fromDate(timestamp),
      'sessionId': sessionId,
    };
  }
}
