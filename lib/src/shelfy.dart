import 'dart:async';
import 'dart:convert';
import 'dart:io' as io;

import 'package:http/http.dart' as http;
import 'package:mime/mime.dart' as mime;
import 'package:shelf/shelf.dart' as shelf;
import 'package:shelf/shelf_io.dart' as shelf_io;
import 'package:shelf_proxy/shelf_proxy.dart' as shelf_proxy;
import 'package:shelf_router/shelf_router.dart' as shelf_router;
import 'package:shelf_static/shelf_static.dart' as shelf_static;
import 'package:shelf_web_socket/shelf_web_socket.dart' as shelf_websocket;
import 'package:uuid/v7.dart';
import 'package:web_socket_channel/web_socket_channel.dart' as ws;

part 'controller.dart';
part 'exception_handler.dart';
part 'group.dart';
part 'injectable.dart';
part 'repository.dart';
part 'service.dart';
part 'websocket.dart';

class Shelfy extends Group {
  io.HttpServer? _server;
  final Set<ExceptionHandler> _exceptionHandlers = {};
  final String? prefix;

  Shelfy({this.prefix});

  Future<io.HttpServer> start({String address = '0.0.0.0', int port = 8080}) async {
    shelf.Pipeline pipeline = _middlewares.fold(shelf.Pipeline(), (p, n) => p.addMiddleware(n));
    _server = await shelf_io.serve(
      pipeline.addHandler((request) async {
        try {
          if (prefix != null) {
            final router = shelf_router.Router()..mount(prefix!, _router.call);
            return await router.call(request);
          }
          return await _router.call(request);
        } on Exception catch (e) {
          for (final exception in _exceptionHandlers) {
            if (exception.isException(e)) {
              return exception.handler(e);
            }
          }
          return ExceptionHandler.defaultHandler().handler(e);
        }
      }),
      address,
      port,
    );
    assert(_server != null, Exception('Failed to start server!'));
    return _server!;
  }

  /// Close server
  void close() async {
    await _server?.close();
  }

  @override
  void use(Object object) {
    if (object is ExceptionHandler) {
      _exceptionHandlers.add(object);
    } else {
      super.use(object);
    }
  }
}
