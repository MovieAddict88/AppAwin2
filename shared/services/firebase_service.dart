import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference get _usersCollection => _firestore.collection('users');
  CollectionReference get _progressCollection => _firestore.collection('progress');
  CollectionReference get _gameContentCollection => _firestore.collection('game_content');
  CollectionReference get _storiesCollection => _firestore.collection('stories');
  CollectionReference get _analyticsCollection => _firestore.collection('analytics');
  CollectionReference get _adminsCollection => _firestore.collection('admins');
  CollectionReference get _auditLogsCollection => _firestore.collection('audit_logs');
  CollectionReference get _systemSettingsCollection => _firestore.collection('system_settings');
  CollectionReference get _reportsCollection => _firestore.collection('reports');

  // Users
  Stream<QuerySnapshot> getUsersStream() {
    return _usersCollection.orderBy('createdAt', descending: true).snapshots();
  }

  Future<DocumentSnapshot> getUserById(String userId) async {
    return await _usersCollection.doc(userId).get();
  }

  Future<void> createUser(Map<String, dynamic> data) async {
    await _usersCollection.add(data);
  }

  Future<void> updateUser(String userId, Map<String, dynamic> data) async {
    await _usersCollection.doc(userId).update(data);
  }

  Future<void> deleteUser(String userId) async {
    await _usersCollection.doc(userId).delete();
  }

  Stream<QuerySnapshot> getKidsByParentId(String parentId) {
    return _usersCollection
        .where('parentId', isEqualTo: parentId)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  // Progress
  Stream<QuerySnapshot> getUserProgress(String userId) {
    return _progressCollection.where('userId', isEqualTo: userId).snapshots();
  }

  Future<QuerySnapshot> getProgressByUserAndCategory(String userId, String category) {
    return _progressCollection
        .where('userId', isEqualTo: userId)
        .where('category', isEqualTo: category)
        .orderBy('level')
        .get();
  }

  Future<DocumentSnapshot> getProgressByUserAndLevel(String userId, String category, int level) {
    return _progressCollection
        .where('userId', isEqualTo: userId)
        .where('category', isEqualTo: category)
        .where('level', isEqualTo: level)
        .limit(1)
        .get()
        .then((snapshot) => snapshot.docs.first);
  }

  Future<void> createProgress(Map<String, dynamic> data) async {
    await _progressCollection.add(data);
  }

  Future<void> updateProgress(String progressId, Map<String, dynamic> data) async {
    await _progressCollection.doc(progressId).update(data);
  }

  // Game Content
  Stream<QuerySnapshot> getGameContentByCategory(String category) {
    return _gameContentCollection
        .where('category', isEqualTo: category)
        .where('isActive', isEqualTo: true)
        .orderBy('level')
        .snapshots();
  }

  Future<QuerySnapshot> getGameContentByCategoryAndLevel(String category, int level) {
    return _gameContentCollection
        .where('category', isEqualTo: category)
        .where('level', isEqualTo: level)
        .where('isActive', isEqualTo: true)
        .limit(1)
        .get();
  }

  Stream<QuerySnapshot> getAllGameContent() {
    return _gameContentCollection.orderBy('category').orderBy('level').snapshots();
  }

  Future<void> createGameContent(Map<String, dynamic> data) async {
    await _gameContentCollection.add(data);
  }

  Future<void> updateGameContent(String contentId, Map<String, dynamic> data) async {
    await _gameContentCollection.doc(contentId).update(data);
  }

  Future<void> deleteGameContent(String contentId) async {
    await _gameContentCollection.doc(contentId).delete();
  }

  // Stories
  Stream<QuerySnapshot> getPublicStories() {
    return _storiesCollection
        .where('isPublic', isEqualTo: true)
        .orderBy('featured', descending: true)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Stream<QuerySnapshot> getStoriesByUserId(String userId) {
    return _storiesCollection
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Future<void> createStory(Map<String, dynamic> data) async {
    await _storiesCollection.add(data);
  }

  Future<void> updateStory(String storyId, Map<String, dynamic> data) async {
    await _storiesCollection.doc(storyId).update(data);
  }

  Future<void> deleteStory(String storyId) async {
    await _storiesCollection.doc(storyId).delete();
  }

  Future<void> incrementStoryReads(String storyId) async {
    await _storiesCollection.doc(storyId).update({
      'reads': FieldValue.increment(1),
    });
  }

  // Analytics
  Stream<QuerySnapshot> getUserAnalytics(String userId) {
    return _analyticsCollection
        .where('userId', isEqualTo: userId)
        .orderBy('timestamp', descending: true)
        .snapshots();
  }

  Future<void> createAnalytics(Map<String, dynamic> data) async {
    await _analyticsCollection.add(data);
  }

  Future<QuerySnapshot> getAnalyticsByDateRange(DateTime start, DateTime end) {
    return _analyticsCollection
        .where('timestamp', isGreaterThanOrEqualTo: Timestamp.fromDate(start))
        .where('timestamp', isLessThanOrEqualTo: Timestamp.fromDate(end))
        .get();
  }

  // Admins
  Future<DocumentSnapshot> getAdminByEmail(String email) {
    return _adminsCollection.where('email', isEqualTo: email).limit(1).get().then((snapshot) => snapshot.docs.first);
  }

  Stream<QuerySnapshot> getAllAdmins() {
    return _adminsCollection.snapshots();
  }

  Future<void> createAdmin(Map<String, dynamic> data) async {
    await _adminsCollection.add(data);
  }

  Future<void> updateAdmin(String adminId, Map<String, dynamic> data) async {
    await _adminsCollection.doc(adminId).update(data);
  }

  // Audit Logs
  Future<void> createAuditLog(Map<String, dynamic> data) async {
    await _auditLogsCollection.add(data);
  }

  Stream<QuerySnapshot> getAuditLogs() {
    return _auditLogsCollection.orderBy('timestamp', descending: true).snapshots();
  }

  // System Settings
  Future<DocumentSnapshot> getSystemSetting(String settingId) {
    return _systemSettingsCollection.doc(settingId).get();
  }

  Future<void> updateSystemSetting(String settingId, dynamic value) async {
    await _systemSettingsCollection.doc(settingId).set({
      'value': value,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // Reports
  Stream<QuerySnapshot> getPendingReports() {
    return _reportsCollection
        .where('status', isEqualTo: 'pending')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Future<void> updateReport(String reportId, Map<String, dynamic> data) async {
    await _reportsCollection.doc(reportId).update(data);
  }
}
