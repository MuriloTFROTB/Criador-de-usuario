import 'package:testando/components/input.dart';
import 'package:testando/service/user_Service.dart';

class CreateUserView {
  final UserService _userService = UserService();

  Future<void> start() async {
    while (true) {
      print('\n =====Menu Principal=====');
      print('1 - Criar Usuario');
      print('2 - Listar Usuarios');
      print('3 - Deletar Usuario');
      print('4 - Atualizar Usuario');
      print('0 - Sair');

      String opcao = Input.read('Escolha uma opção: ');

      switch (opcao) {
        case '1':
          String nome = Input.read('Nome: ');
          String senha = Input.read('Senha: ');
          await _userService.createUser(nome, senha);
          break;
        case '2':
          final users = await _userService.listUsers();
          for (var u in users) {
            print("ID: ${u.id} - Nome: ${u.name} - Senha: ${u.senha}");
          }
          break;
        case '3':
          String idStr = Input.read('ID do usuario a ser deletado: ');
          int id = int.tryParse(idStr) ?? 0;
          if (id > 0) {
            await _userService.deleteUser(id);
          } else {
            print("ID inválido.");
          }
          break;
        case '4':
          String idStr = Input.read('ID do usuario a ser atualizado: ');
          int id = int.tryParse(idStr) ?? 0;
          if (id <= 0) {
            print("ID inválido.");
            break;
          }
          String newValue = Input.read('Novo valor: ');
          String field = Input.read('Campo a ser atualizado (name/senha): ');
          await _userService.updatedUser(id, newValue, field);
          break;
        case '0':
          return;
        default:
          print('Opção inválida');
      }
    }
  }
}
