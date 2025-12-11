import 'dart:convert';
import 'dart:io';

import 'package:testando/models/user.dart';

class UserRepository {
  final String filePath = 'data/users/users.json';

  Future<File> _createFileIfNotExists() async {
    final file = File(filePath);

    if (!await file.exists()) {
      await file.create(recursive: true);
      await file.writeAsString('[]');
    }
    return file;
  }

  Future<void> addUser(User user) async {
    final users = await getAllUsers();
    users.add(user);
    await saveAllUsers(users);
  }

  Future<void> removeUser(int id) async {
    final users = await getAllUsers();
    users.removeWhere((user) => user.id == id);
    await saveAllUsers(users);
  }

  Future<void> updateUser(int id, String newValue, String field) async {
    final users = await getAllUsers();
    final index = users.indexWhere((e) => e.id == id);

    if (index == -1) return; // Usuário não encontrado

    User user = users[index];
    if (field == 'name') {
      user = user.copyWith(name: newValue);
    } else if (field == 'senha') {
      user = user.copyWith(senha: newValue);
    }
    users[index] = user;
    await saveAllUsers(users);
  }

  Future<List<User>> getAllUsers() async {
    final file = await _createFileIfNotExists();
    final content = await file.readAsString();

    if (content.isEmpty) {
      return [];
    }
    final List data = jsonDecode(content) as List;
    return data.map((e) => User.fromJson(e)).toList();
  }

  Future<void> saveAllUsers(List<User> users) async {
    final file = await _createFileIfNotExists();
    final jsonList = users.map((e) => e.toJson()).toList();

    await file.writeAsString(jsonEncode(jsonList));
  }
}
