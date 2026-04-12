part of 'shelfy.dart';

abstract class Group extends Injectable {
  final shelf_router.Router _router = shelf_router.Router(
    notFoundHandler: (request) {
      return shelf.Response(
        404,
        body: json.encode({'error': 'Not found'}),
        headers: {'Content-Type': 'application/json'},
      );
    },
  );

  final Set<shelf.Middleware> _middlewares = {};

  /// Add route to router
  void add(String verb, Object path, Function handler) {
    final normalizedPath = path is Path ? path.toString() : path.toString();
    return _router.add(verb, normalizedPath, handler);
  }

  /// Add all route to router
  void all(Object path, Function handler) {
    final normalizedPath = path is Path ? path.toString() : path.toString();
    return _router.all(normalizedPath, handler);
  }

  /// Add get route to router
  void get(Object path, Function handler) {
    final normalizedPath = path is Path ? path.toString() : path.toString();
    return _router.get(normalizedPath, handler);
  }

  /// Add post route to router
  void post(Object path, Function handler) {
    final normalizedPath = path is Path ? path.toString() : path.toString();
    return _router.post(normalizedPath, handler);
  }

  /// Add put route to router
  void put(Object path, Function handler) {
    final normalizedPath = path is Path ? path.toString() : path.toString();
    return _router.put(normalizedPath, handler);
  }

  /// Add delete route to router
  void delete(Object path, Function handler) {
    final normalizedPath = path is Path ? path.toString() : path.toString();
    return _router.delete(normalizedPath, handler);
  }

  /// Add patch route to router
  void patch(Object path, Function handler) {
    final normalizedPath = path is Path ? path.toString() : path.toString();
    return _router.patch(normalizedPath, handler);
  }

  /// Add head route to router
  void head(Object path, Function handler) {
    final normalizedPath = path is Path ? path.toString() : path.toString();
    return _router.head(normalizedPath, handler);
  }

  /// Add options route to router
  void options(Object path, Function handler) {
    final normalizedPath = path is Path ? path.toString() : path.toString();
    return _router.options(normalizedPath, handler);
  }

  /// Add connect route to router
  void connect(Object path, Function handler) {
    final normalizedPath = path is Path ? path.toString() : path.toString();
    return _router.connect(normalizedPath, handler);
  }

  /// Add trace route to router
  void trace(Object path, Function handler) {
    final normalizedPath = path is Path ? path.toString() : path.toString();
    return _router.trace(normalizedPath, handler);
  }

  /// Add static files
  void static(
    String path,
    String directory, {
    String defaultDocument = 'index.html',
    bool listDirectories = false,
    bool serveFilesOutsidePath = false,
    bool useHeaderBytesForContentType = false,
    mime.MimeTypeResolver? contentTypeResolver,
  }) {
    return _router.mount(
      path,
      shelf_static.createStaticHandler(
        directory,
        defaultDocument: defaultDocument,
        listDirectories: listDirectories,
        contentTypeResolver: contentTypeResolver,
        serveFilesOutsidePath: serveFilesOutsidePath,
        useHeaderBytesForContentType: useHeaderBytesForContentType,
      ),
    );
  }

  /// Add file
  void file(String path, String file, {String? url, String? contentType}) {
    return _router.mount(
      path,
      shelf_static.createFileHandler(
        file,
        url: url,
        contentType: contentType,
      ),
    );
  }

  /// Add `Controller`, `WebSocket`, `ExceptionHandler` or `Middleware`
  void use<T extends Object>(T object) {
    if (object is Controller) {
      if (object._middlewares.isNotEmpty) {
        shelf.Pipeline pipeline = shelf.Pipeline();
        pipeline = object._middlewares.fold(
          pipeline,
          (p, n) => p.addMiddleware(n),
        );
        _router.mount(object.path, pipeline.addHandler(object._router.call));
      } else {
        _router.mount(object.path, object._router.call);
      }
    } else if (object is WebSocket) {
      _router.mount(object.path, object());
    } else if (object is shelf.Middleware) {
      _middlewares.add(object);
    }

    if (object is Injectable) {
      setInstance<T>(object);
      object._update(_merge(object));
    }
  }
}
