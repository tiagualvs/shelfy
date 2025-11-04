part of 'shelfy.dart';

abstract class ExceptionHandler<T> {
  FutureOr<shelf.Response> handler(T exception);
  bool isException(Exception exception) => exception is T;
  static ExceptionHandler<Exception> defaultHandler() => _DefaultExceptionHandler();
}

class _DefaultExceptionHandler extends ExceptionHandler<Exception> {
  @override
  FutureOr<shelf.Response> handler(Exception exception) async {
    return shelf.Response(500, body: json.encode({'error': exception.toString()}));
  }
}
