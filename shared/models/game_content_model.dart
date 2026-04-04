import 'package:cloud_firestore/cloud_firestore.dart';

enum GameCategory { quiz, dragdrop, puzzle, memory, crossword, story }
enum Difficulty { easy, medium, hard }

class GameContentModel {
  final String id;
  final GameCategory category;
  final int level;
  final String type;
  final Map<String, dynamic> data;
  final String? hints;
  final String? imageUrl;
  final bool isActive;
  final int recommendedAge;
  final Difficulty difficulty;
  final List<String> tags;
  final DateTime createdAt;
  final DateTime updatedAt;

  GameContentModel({
    required this.id,
    required this.category,
    required this.level,
    required this.type,
    required this.data,
    this.hints,
    this.imageUrl,
    this.isActive = true,
    this.recommendedAge = 3,
    this.difficulty = Difficulty.easy,
    this.tags = const [],
    required this.createdAt,
    required this.updatedAt,
  });

  factory GameContentModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return GameContentModel(
      id: doc.id,
      category: GameCategory.values.firstWhere(
        (e) => e.name == data['category'],
        orElse: () => GameCategory.quiz,
      ),
      level: data['level'] ?? 1,
      type: data['type'] ?? '',
      data: data['data'] ?? {},
      hints: data['hints'],
      imageUrl: data['imageUrl'],
      isActive: data['isActive'] ?? true,
      recommendedAge: data['recommendedAge'] ?? 3,
      difficulty: Difficulty.values.firstWhere(
        (e) => e.name == data['difficulty'],
        orElse: () => Difficulty.easy,
      ),
      tags: List<String>.from(data['tags'] ?? []),
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'category': category.name,
      'level': level,
      'type': type,
      'data': data,
      if (hints != null) 'hints': hints,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'isActive': isActive,
      'recommendedAge': recommendedAge,
      'difficulty': difficulty.name,
      'tags': tags,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }
}

class QuizQuestion {
  final String id;
  final String text;
  final List<String> options;
  final int correct;
  final String? imageUrl;
  final String? hint;

  QuizQuestion({
    required this.id,
    required this.text,
    required this.options,
    required this.correct,
    this.imageUrl,
    this.hint,
  });

  factory QuizQuestion.fromJson(Map<String, dynamic> json) {
    return QuizQuestion(
      id: json['id'] ?? '',
      text: json['text'] ?? '',
      options: List<String>.from(json['options'] ?? []),
      correct: json['correct'] ?? 0,
      imageUrl: json['imageUrl'],
      hint: json['hint'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'options': options,
      'correct': correct,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (hint != null) 'hint': hint,
    };
  }
}

class DragDropPair {
  final String id;
  final String leftItem;
  final String leftImage;
  final String rightTarget;
  final String rightImage;

  DragDropPair({
    required this.id,
    required this.leftItem,
    this.leftImage = '',
    required this.rightTarget,
    this.rightImage = '',
  });

  factory DragDropPair.fromJson(Map<String, dynamic> json) {
    return DragDropPair(
      id: json['id'] ?? '',
      leftItem: json['leftItem'] ?? '',
      leftImage: json['leftImage'] ?? '',
      rightTarget: json['rightTarget'] ?? '',
      rightImage: json['rightImage'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'leftItem': leftItem,
      if (leftImage.isNotEmpty) 'leftImage': leftImage,
      'rightTarget': rightTarget,
      if (rightImage.isNotEmpty) 'rightImage': rightImage,
    };
  }
}

class PuzzleConfig {
  final int gridSize;
  final String? imageUrl;
  final bool showReference;
  final bool showMoves;
  final bool showTimer;

  PuzzleConfig({
    required this.gridSize,
    this.imageUrl,
    this.showReference = true,
    this.showMoves = true,
    this.showTimer = true,
  });

  factory PuzzleConfig.fromJson(Map<String, dynamic> json) {
    return PuzzleConfig(
      gridSize: json['gridSize'] ?? 3,
      imageUrl: json['imageUrl'],
      showReference: json['showReference'] ?? true,
      showMoves: json['showMoves'] ?? true,
      showTimer: json['showTimer'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'gridSize': gridSize,
      if (imageUrl != null) 'imageUrl': imageUrl,
      'showReference': showReference,
      'showMoves': showMoves,
      'showTimer': showTimer,
    };
  }
}

class MemoryCard {
  final String id;
  final String frontImage;
  final String backImage;
  final String pairId;

  MemoryCard({
    required this.id,
    required this.frontImage,
    required this.backImage,
    required this.pairId,
  });

  factory MemoryCard.fromJson(Map<String, dynamic> json) {
    return MemoryCard(
      id: json['id'] ?? '',
      frontImage: json['frontImage'] ?? '',
      backImage: json['backImage'] ?? '',
      pairId: json['pairId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'frontImage': frontImage,
      'backImage': backImage,
      'pairId': pairId,
    };
  }
}

class CrosswordWord {
  final String word;
  final String clue;
  final int row;
  final int col;
  final String direction; // 'across' or 'down'

  CrosswordWord({
    required this.word,
    required this.clue,
    required this.row,
    required this.col,
    required this.direction,
  });

  factory CrosswordWord.fromJson(Map<String, dynamic> json) {
    return CrosswordWord(
      word: json['word'] ?? '',
      clue: json['clue'] ?? '',
      row: json['row'] ?? 0,
      col: json['col'] ?? 0,
      direction: json['direction'] ?? 'across',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'word': word,
      'clue': clue,
      'row': row,
      'col': col,
      'direction': direction,
    };
  }
}
