import 'dart:io';

class Fileservice {
  static Future<void> createFile(String path, String content) async {
    final file = File(path);
    await file.writeAsString(content);
    print("Arquivo criado em: $path");
  }
}
