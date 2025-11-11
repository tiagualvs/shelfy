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
  void add(String verb, String path, Function handler) {
    return _router.add(verb, path, handler);
  }

  /// Add all route to router
  void all(String path, Function handler) {
    return _router.all(path, handler);
  }

  /// Add get route to router
  void get(String path, Function handler) {
    return _router.get(path, handler);
  }

  /// Add post route to router
  void post(String path, Function handler) {
    return _router.post(path, handler);
  }

  /// Add put route to router
  void put(String path, Function handler) {
    return _router.put(path, handler);
  }

  /// Add delete route to router
  void delete(String path, Function handler) {
    return _router.delete(path, handler);
  }

  /// Add patch route to router
  void patch(String path, Function handler) {
    return _router.patch(path, handler);
  }

  /// Add head route to router
  void head(String path, Function handler) {
    return _router.head(path, handler);
  }

  /// Add options route to router
  void options(String path, Function handler) {
    return _router.options(path, handler);
  }

  /// Add connect route to router
  void connect(String path, Function handler) {
    return _router.connect(path, handler);
  }

  /// Add trace route to router
  void trace(String path, Function handler) {
    return _router.trace(path, handler);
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

  /// Add proxy
  void proxy(
    String path,
    String url, {
    http.Client? client,
    String? proxyName,
  }) {
    return _router.mount(
      path,
      shelf_proxy.proxyHandler(
        url,
        client: client,
        proxyName: proxyName,
      ),
    );
  }

  /// Add `Controller`, `WebSocket`, `ExceptionHandler` or `Middleware`
  void use(Object object) {
    if (object is Controller) {
      if (object._middlewares.isNotEmpty) {
        shelf.Pipeline pipeline = shelf.Pipeline();
        pipeline = object._middlewares.fold(pipeline, (p, n) => p.addMiddleware(n));
        _router.mount(object.path, pipeline.addHandler(object._router.call));
      } else {
        _router.mount(object.path, object._router.call);
      }
      setInstance(object);
      _merge(object);
      object._update(this);
    } else if (object is WebSocket) {
      _router.mount(object.path, object());
      setInstance(object);
      _merge(object);
      object._update(this);
    } else if (object is Service) {
      setInstance(object);
      _merge(object);
      object._update(this);
    } else if (object is Repository) {
      setInstance(object);
      _merge(object);
      object._update(this);
    } else if (object is shelf.Middleware) {
      _middlewares.add(object);
    }
  }
}
