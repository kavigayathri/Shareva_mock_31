import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';

class StorageService {
  final FirebaseStorage _storage;

  StorageService({FirebaseStorage? storage})
      : _storage = storage ?? FirebaseStorage.instance;

  Future<String> uploadToolImage({
    required String toolId,
    required File file,
  }) async {
    final ref = _storage.ref().child('tool_images/$toolId.jpg');
    final snapshot = await ref.putFile(file);
    return snapshot.ref.getDownloadURL();
  }

  Future<void> deleteToolImage(String toolId) {
    return _storage.ref().child('tool_images/$toolId.jpg').delete();
  }
}
