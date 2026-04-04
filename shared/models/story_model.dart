import 'package:cloud_firestore/cloud_firestore.dart';

class StoryModel {
  final String id;
  final String title;
  final String content;
  final String author;
  final String? userId;
  final bool isPublic;
  final String difficulty;
  final List<String> imageUrls;
  final List<String> vocabulary;
  final bool featured;
  final int reads;
  final DateTime createdAt;

  StoryModel({
    required this.id,
    required this.title,
    required this.content,
    required this.author,
    this.userId,
    this.isPublic = true,
    this.difficulty = 'easy',
    this.imageUrls = const [],
    this.vocabulary = const [],
    this.featured = false,
    this.reads = 0,
    required this.createdAt,
  });

  factory StoryModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return StoryModel(
      id: doc.id,
      title: data['title'] ?? '',
      content: data['content'] ?? '',
      author: data['author'] ?? '',
      userId: data['userId'],
      isPublic: data['isPublic'] ?? true,
      difficulty: data['difficulty'] ?? 'easy',
      imageUrls: List<String>.from(data['imageUrls'] ?? []),
      vocabulary: List<String>.from(data['vocabulary'] ?? []),
      featured: data['featured'] ?? false,
      reads: data['reads'] ?? 0,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'content': content,
      'author': author,
      if (userId != null) 'userId': userId,
      'isPublic': isPublic,
      'difficulty': difficulty,
      'imageUrls': imageUrls,
      'vocabulary': vocabulary,
      'featured': featured,
      'reads': reads,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  StoryModel copyWith({
    String? id,
    String? title,
    String? content,
    String? author,
    String? userId,
    bool? isPublic,
    String? difficulty,
    List<String>? imageUrls,
    List<String>? vocabulary,
    bool? featured,
    int? reads,
    DateTime? createdAt,
  }) {
    return StoryModel(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      author: author ?? this.author,
      userId: userId ?? this.userId,
      isPublic: isPublic ?? this.isPublic,
      difficulty: difficulty ?? this.difficulty,
      imageUrls: imageUrls ?? this.imageUrls,
      vocabulary: vocabulary ?? this.vocabulary,
      featured: featured ?? this.featured,
      reads: reads ?? this.reads,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
