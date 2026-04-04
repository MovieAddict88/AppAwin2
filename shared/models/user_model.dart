import 'package:cloud_firestore/cloud_firestore.dart';

enum UserRole { parent, kid }
enum UserStatus { active, banned }

class UserModel {
  final String id;
  final String email;
  final UserRole role;
  final String? parentId;
  final String name;
  final int? age;
  final String? avatarUrl;
  final DateTime createdAt;
  final DateTime lastActive;
  final UserStatus isBanned;
  final Map<String, dynamic> settings;

  UserModel({
    required this.id,
    required this.email,
    required this.role,
    this.parentId,
    required this.name,
    this.age,
    this.avatarUrl,
    required this.createdAt,
    required this.lastActive,
    this.isBanned = UserStatus.active,
    required this.settings,
  });

  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      id: doc.id,
      email: data['email'] ?? '',
      role: UserRole.values.firstWhere(
        (e) => e.name == data['role'],
        orElse: () => UserRole.kid,
      ),
      parentId: data['parentId'],
      name: data['name'] ?? '',
      age: data['age'],
      avatarUrl: data['avatarUrl'],
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      lastActive: (data['lastActive'] as Timestamp).toDate(),
      isBanned: data['isBanned'] == true ? UserStatus.banned : UserStatus.active,
      settings: data['settings'] ?? {},
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'email': email,
      'role': role.name,
      if (parentId != null) 'parentId': parentId,
      'name': name,
      if (age != null) 'age': age,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      'createdAt': Timestamp.fromDate(createdAt),
      'lastActive': Timestamp.fromDate(lastActive),
      'isBanned': isBanned == UserStatus.banned,
      'settings': settings,
    };
  }

  UserModel copyWith({
    String? id,
    String? email,
    UserRole? role,
    String? parentId,
    String? name,
    int? age,
    String? avatarUrl,
    DateTime? createdAt,
    DateTime? lastActive,
    UserStatus? isBanned,
    Map<String, dynamic>? settings,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      role: role ?? this.role,
      parentId: parentId ?? this.parentId,
      name: name ?? this.name,
      age: age ?? this.age,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      createdAt: createdAt ?? this.createdAt,
      lastActive: lastActive ?? this.lastActive,
      isBanned: isBanned ?? this.isBanned,
      settings: settings ?? this.settings,
    );
  }
}
