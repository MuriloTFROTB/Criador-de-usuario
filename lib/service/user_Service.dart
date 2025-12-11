import 'package:testando/models/user.dart';
import 'package:testando/repository/user_Reporsitory.dart';
import 'dart:math';

class UserService {
  final UserRepository _userRepository = UserRepository();

  Future<User> createUser(String name, String senha) async {
    final users = await _userRepository.getAllUsers();

    // Pega o maior ID existente e soma 1, ou inicia em 1 se a lista for vazia
    final int newId =
        users.isEmpty ? 1 : users.map((e) => e.id!).reduce(max) + 1;

    final user = User(id: newId, name: name, senha: senha);
    await _userRepository.addUser(user);
    return user;
  }

  Future<void> deleteUser(int id) async {
    await _userRepository.removeUser(id);
  }

  Future<void> updatedUser(int id, String newValue, String field) async {
    await _userRepository.updateUser(id, newValue, field);
  }

  Future<List<User>> listUsers() async {
    return _userRepository.getAllUsers();
  }
}
