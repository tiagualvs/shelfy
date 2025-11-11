import 'dart:convert';

import 'package:shelfy/shelfy.dart';

void main() async {
  final shelfy = Shelfy(prefix: '/api/v1');

  shelfy.use(UsersRepository());

  shelfy.use(AuthService());

  shelfy.use(AuthController());

  await shelfy.start();
}

class UsersRepository extends Repository {
  late final List<Map<String, dynamic>> _users;

  UsersRepository() {
    _users = List.generate(
      15,
      (i) => {
        'id': i,
        'name': 'User $i',
        'email': 'user${i + 1}@example.com',
        'password': 'password',
      },
    );
  }

  Future<Map<String, dynamic>> insertOne(Map<String, dynamic> data) async {
    final newData = {'id': _users.length, ...data};
    _users.add(newData);
    return newData;
  }

  Future<Map<String, dynamic>?> findOne(int id) async {
    final index = _users.indexWhere((element) => element['id'] == id);
    if (index == -1) return null;
    return _users[index];
  }

  Future<List<Map<String, dynamic>>> findMany() async {
    return _users;
  }
}

class AuthService extends Service {
  AuthService();

  Future<Map<String, dynamic>> login(String email, String password) async {
    final usersRepository = findInstance<UsersRepository>();

    final users = await usersRepository.findMany();

    final index = users.indexWhere((user) => user['email'] == email && user['password'] == password);

    if (index == -1) throw Exception('User not found');

    return users[index];
  }

  Future<Map<String, dynamic>> register(String name, String email, String password) async {
    final usersRepository = findInstance<UsersRepository>();

    return await usersRepository.insertOne({'name': name, 'email': email, 'password': password});
  }
}

class AuthController extends Controller {
  AuthController() : super('/auth') {
    post('/sign-up', (Request request) async {
      final authService = findInstance<AuthService>();

      final body = json.decode(await request.readAsString());

      final user = await authService.register(body['name'], body['email'], body['password']);

      return Response(201, body: json.encode(user));
    });

    post('/sign-in', (Request request) async {
      final authService = findInstance<AuthService>();

      final body = json.decode(await request.readAsString());

      final user = await authService.login(body['email'], body['password']);

      return Response(200, body: json.encode(user));
    });
  }
}
