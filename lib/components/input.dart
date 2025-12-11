import 'dart:io';

class Input {
  static String read(String value) {
    stdout.write("$value");
    return stdin.readLineSync()!;
  }
}
