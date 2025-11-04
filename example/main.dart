import 'package:shelfy/shelfy.dart';

void main() async {
  final shelfy = Shelfy(prefix: '/api/v1');

  shelfy.get('/', () => Response.ok('Hello World!'));

  shelfy.get('/<id>', (Request request, String id) => Response.ok('Hello World $id!'));

  await shelfy.start();
}
