part of 'shelfy.dart';

extension RequestExtension on shelf.Request {
  /// Get context value by key
  T? getContext<T extends Object>(String key) {
    final value = context[key];
    if (value is! T) return null;
    return value;
  }

  /// Get query parameter by key
  String? getQueryParam(String key) => url.queryParameters[key];

  /// Get header by key
  String? getHeader(String key) => headers[key];

  /// Get all cookies
  List<io.Cookie> getCookies() {
    final cookieHeader = getHeader('cookie');
    if (cookieHeader == null) return [];
    return cookieHeader.split(';').map((c) {
      final [name, value] = c.split('=');
      return io.Cookie(name, value);
    }).toList();
  }

  /// Get cookie by name
  String? getCookie(String name) {
    final index = getCookies().indexWhere((c) => c.name == name);
    if (index == -1) return null;
    return getCookies()[index].value;
  }

  /// Read body as map
  Future<Map<String, Object?>> readyAsMap([Encoding? encoding]) async {
    final source = await readAsString(encoding);
    final decoded = json.decode(source);
    if (decoded is! Map<String, Object?>) return {};
    return decoded;
  }
}
