import 'dart:convert';

import 'package:shelfy/shelfy.dart';

void main() async {
  final app = Shelfy(prefix: '/api/v1');

  app.use(logRequests());

  app.use(corsHeaders());

  app.use(UsersRepositoryImp());

  app.use(AuthService());

  app.use(AuthController());

  final path = Path(
    'int',
    IntPart('i'), // allows only integers
    'double',
    DoublePart('d'), // allows only floating point numbers
    'uuid',
    UuidPart('u'), // allows only uuid
    'custom',
    CustomPart('c'), // custom regex (custom-[0-9]{3}-[a-z]{3})
  );

  // /int/<i>/double/<d>/uuid/<u>/custom/<c>
  app.get(path, (Request request, String i, String d, String u, String c) {
    return ResponseJson.ok(
      body: {'int': i, 'double': d, 'uuid': u, 'custom': c},
    );
  });

  await app.start();
}

abstract class UsersRepository extends Injectable {
  Future<Map<String, dynamic>> insertOne(Map<String, dynamic> data);
  Future<Map<String, dynamic>?> findOne(int id);
  Future<List<Map<String, dynamic>>> findMany();
}

class UsersRepositoryImp extends UsersRepository {
  late final List<Map<String, dynamic>> _users;

  UsersRepositoryImp() {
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

  @override
  Future<Map<String, dynamic>> insertOne(Map<String, dynamic> data) async {
    final newData = {'id': _users.length, ...data};
    _users.add(newData);
    return newData;
  }

  @override
  Future<Map<String, dynamic>?> findOne(int id) async {
    final index = _users.indexWhere((element) => element['id'] == id);
    if (index == -1) return null;
    return _users[index];
  }

  @override
  Future<List<Map<String, dynamic>>> findMany() async {
    return _users;
  }
}

class AuthService extends Injectable {
  UsersRepository get usersRepository => findInstance();

  AuthService();

  Future<Map<String, dynamic>> login(String email, String password) async {
    final users = await usersRepository.findMany();

    final index = users.indexWhere(
      (user) => user['email'] == email && user['password'] == password,
    );

    if (index == -1) throw Exception('User not found');

    return users[index];
  }

  Future<Map<String, dynamic>> register(
    String name,
    String email,
    String password,
  ) async {
    return await usersRepository.insertOne({
      'name': name,
      'email': email,
      'password': password,
    });
  }
}

class AuthController extends Controller {
  AuthService get authService => findInstance();

  AuthController() : super('/auth') {
    post('/sign-up', (Request request) async {
      final body = json.decode(await request.readAsString());

      final user = await authService.register(
        body['name'],
        body['email'],
        body['password'],
      );

      return ResponseJson(201, body: user);
    });

    post('/sign-in', (Request request) async {
      final body = json.decode(await request.readAsString());

      final user = await authService.login(body['email'], body['password']);

      return ResponseJson(200, body: user);
    });
  }
}

class CustomPart extends Part {
  CustomPart(String name) : super(name, RegExp(r'custom-[0-9]{3}-[a-z]{3}'));
}
