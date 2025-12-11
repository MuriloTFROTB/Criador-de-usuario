import 'dart:io';

class DirectoryService {
  static Future<void> createdIfNotEsxits(String path) async {
    final dir = Directory(path);

    if (!await dir.exists()) {
      await dir.create(recursive: true);
      print("Pasta Criada em: $path");
    }
  }
}
