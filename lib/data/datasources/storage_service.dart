import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:uuid/uuid.dart';

class StorageService {
  StorageService._();

  static final StorageService instance = StorageService._();

  final FirebaseStorage _storage = FirebaseStorage.instance;

  final Uuid _uuid = const Uuid();

  //==============================
  // Upload Multiple Images
  //==============================

  Future<List<String>> uploadImages(
    List<XFile> images,
  ) async {
    List<String> urls = [];

    for (final image in images) {
      final file = File(image.path);

      final extension = path.extension(file.path);

      final imageName = "${_uuid.v4()}$extension";

      final ref = _storage.ref().child("persons").child(imageName);

      await ref.putFile(file);

      final url = await ref.getDownloadURL();

      urls.add(url);
    }

    return urls;
  }

  //==============================
  // Delete Image
  //==============================

  Future<void> deleteImage(String url) async {
    try {
      final ref = _storage.refFromURL(url);

      await ref.delete();
    } catch (_) {}
  }

  //==============================
  // Delete All Images
  //==============================

  Future<void> deleteImages(
    List<String> urls,
  ) async {
    for (final url in urls) {
      await deleteImage(url);
    }
  }
}
