import 'dart:convert';

import 'package:shelfy/shelfy.dart';

extension RequestExtension on Request {
  Future<Map<String, dynamic>> readAsJson() async {
    if ((contentLength ?? 0) == 0) return {};
    if (headers['Content-Type'] != 'application/json') return {};
    final body = await readAsString();
    return json.decode(body);
  }
}
