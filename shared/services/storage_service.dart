import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // Upload game images
  Future<String> uploadQuizImage(String level, String questionId, File imageFile) async {
    final ref = _storage.ref().child('game_images/quiz/$level/$questionId.jpg');
    final uploadTask = await ref.putFile(imageFile);
    return await uploadTask.ref.getDownloadURL();
  }

  Future<String> uploadPuzzleImage(String level, String puzzleId, File imageFile) async {
    final ref = _storage.ref().child('game_images/puzzles/$level/$puzzleId.jpg');
    final uploadTask = await ref.putFile(imageFile);
    return await uploadTask.ref.getDownloadURL();
  }

  Future<String> uploadMemoryCardImage(String level, String pairId, String side, File imageFile) async {
    final ref = _storage.ref().child('game_images/memory/$level/card_${pairId}_$side.jpg');
    final uploadTask = await ref.putFile(imageFile);
    return await uploadTask.ref.getDownloadURL();
  }

  Future<String> uploadStoryCover(String storyId, File imageFile) async {
    final ref = _storage.ref().child('game_images/stories/$storyId/cover.jpg');
    final uploadTask = await ref.putFile(imageFile);
    return await uploadTask.ref.getDownloadURL();
  }

  Future<String> uploadDragDropImage(String level, String itemId, String side, File imageFile) async {
    final ref = _storage.ref().child('game_images/dragdrop/$level/${itemId}_$side.jpg');
    final uploadTask = await ref.putFile(imageFile);
    return await uploadTask.ref.getDownloadURL();
  }

  // Upload avatars
  Future<String> uploadUserAvatar(String userId, File imageFile) async {
    final ref = _storage.ref().child('avatars/user/$userId.jpg');
    final uploadTask = await ref.putFile(imageFile);
    return await uploadTask.ref.getDownloadURL();
  }

  Future<String> uploadTempImage(String sessionId, File imageFile) async {
    final fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';
    final ref = _storage.ref().child('temp/uploads/$sessionId/$fileName');
    final uploadTask = await ref.putFile(imageFile);
    return await uploadTask.ref.getDownloadURL();
  }

  // Delete images
  Future<void> deleteImage(String imageUrl) async {
    try {
      final ref = _storage.refFromURL(imageUrl);
      await ref.delete();
    } catch (e) {
      print('Error deleting image: $e');
    }
  }

  // Get download URLs
  Future<String> getDefaultAvatarUrl(int avatarNumber) async {
    final ref = _storage.ref().child('avatars/default/avatar_$avatarNumber.png');
    return await ref.getDownloadURL();
  }
}
