import 'package:cloud_firestore/cloud_firestore.dart';

class ProgressModel {
  final String id;
  final String userId;
  final String category;
  final int level;
  final int starsEarned;
  final int highScore;
  final int bestTime;
  final int attempts;
  final DateTime lastPlayed;
  final bool unlocked;
  final Map<String, dynamic> metadata;

  ProgressModel({
    required this.id,
    required this.userId,
    required this.category,
    required this.level,
    this.starsEarned = 0,
    this.highScore = 0,
    this.bestTime = 0,
    this.attempts = 0,
    required this.lastPlayed,
    this.unlocked = false,
    this.metadata = const {},
  });

  factory ProgressModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ProgressModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      category: data['category'] ?? '',
      level: data['level'] ?? 1,
      starsEarned: data['starsEarned'] ?? 0,
      highScore: data['highScore'] ?? 0,
      bestTime: data['bestTime'] ?? 0,
      attempts: data['attempts'] ?? 0,
      lastPlayed: (data['lastPlayed'] as Timestamp).toDate(),
      unlocked: data['unlocked'] ?? false,
      metadata: data['metadata'] ?? {},
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'category': category,
      'level': level,
      'starsEarned': starsEarned,
      'highScore': highScore,
      'bestTime': bestTime,
      'attempts': attempts,
      'lastPlayed': Timestamp.fromDate(lastPlayed),
      'unlocked': unlocked,
      'metadata': metadata,
    };
  }

  ProgressModel copyWith({
    String? id,
    String? userId,
    String? category,
    int? level,
    int? starsEarned,
    int? highScore,
    int? bestTime,
    int? attempts,
    DateTime? lastPlayed,
    bool? unlocked,
    Map<String, dynamic>? metadata,
  }) {
    return ProgressModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      category: category ?? this.category,
      level: level ?? this.level,
      starsEarned: starsEarned ?? this.starsEarned,
      highScore: highScore ?? this.highScore,
      bestTime: bestTime ?? this.bestTime,
      attempts: attempts ?? this.attempts,
      lastPlayed: lastPlayed ?? this.lastPlayed,
      unlocked: unlocked ?? this.unlocked,
      metadata: metadata ?? this.metadata,
    );
  }
}
