part of 'shelfy.dart';

class Response extends shelf.Response {
  Response._(
    super.statusCode, {
    super.body,
    super.headers,
    super.context,
    super.encoding,
  });

  factory Response(
    int statusCode, {
    Object? body,
    Map<String, String>? headers,
    Map<String, Object>? context,
    Encoding? encoding,
  }) {
    return Response._(
      statusCode,
      body: body,
      headers: {
        'x-powered-by': 'Shelfy',
        ...?headers,
      },
      context: context,
      encoding: encoding,
    );
  }

  factory Response.ok({
    Object? body,
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return Response._(
      200,
      body: body,
      headers: headers,
      context: context,
    );
  }

  factory Response.created({
    Object? body,
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return Response._(
      201,
      body: body,
      headers: headers,
      context: context,
    );
  }

  factory Response.noContent({
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return Response._(204, headers: headers, context: context);
  }

  factory Response.badRequest({
    Object? body,
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return Response._(400, body: body, headers: headers, context: context);
  }

  factory Response.unauthorized({
    Object? body,
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return Response._(401, body: body, headers: headers, context: context);
  }

  factory Response.forbidden({
    Object? body,
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return Response._(403, body: body, headers: headers, context: context);
  }

  factory Response.notFound({
    Object? body,
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return Response._(404, body: body, headers: headers, context: context);
  }

  factory Response.conflict({
    Object? body,
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return Response._(409, body: body, headers: headers, context: context);
  }

  factory Response.internalServerError({
    Object? body,
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return Response._(500, body: body, headers: headers, context: context);
  }

  factory Response.notImplemented({
    Object? body,
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return Response._(501, body: body, headers: headers, context: context);
  }
}

class ResponseJson extends shelf.Response {
  ResponseJson._(
    super.statusCode, {
    super.body,
    super.headers,
    super.context,
    super.encoding,
  });

  factory ResponseJson(
    int statusCode, {
    Map<String, Object?>? body,
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    final normalizedBody = switch (body) {
      Map<String, Object?> map => json.encode(map),
      _ => null,
    };
    final normalizedContentLength = switch (normalizedBody) {
      String s => s.length.toString(),
      _ => '0',
    };
    return ResponseJson._(
      statusCode,
      body: normalizedBody,
      headers: {
        'Content-Type': 'application/json',
        'Content-Length': normalizedContentLength,
        'x-powered-by': 'Shelfy',
        ...?headers,
      },
      context: context,
      encoding: .getByName('utf-8'),
    );
  }

  factory ResponseJson.ok({
    Map<String, Object?>? body,
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return ResponseJson(200, body: body, headers: headers, context: context);
  }

  factory ResponseJson.created({
    Map<String, Object?>? body,
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return ResponseJson(201, body: body, headers: headers, context: context);
  }

  factory ResponseJson.noContent({
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return ResponseJson(204, headers: headers, context: context);
  }

  factory ResponseJson.badRequest({
    Map<String, Object?>? body,
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return ResponseJson(400, body: body, headers: headers, context: context);
  }

  factory ResponseJson.unauthorized({
    Map<String, Object?>? body,
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return ResponseJson(401, body: body, headers: headers, context: context);
  }

  factory ResponseJson.forbidden({
    Map<String, Object?>? body,
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return ResponseJson(403, body: body, headers: headers, context: context);
  }

  factory ResponseJson.notFound({
    Map<String, Object?>? body,
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return ResponseJson(404, body: body, headers: headers, context: context);
  }

  factory ResponseJson.conflict({
    Map<String, Object?>? body,
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return ResponseJson(409, body: body, headers: headers, context: context);
  }

  factory ResponseJson.internalServerError({
    Map<String, Object?>? body,
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return ResponseJson(500, body: body, headers: headers, context: context);
  }

  factory ResponseJson.notImplemented({
    Map<String, Object?>? body,
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return ResponseJson(501, body: body, headers: headers, context: context);
  }
}
