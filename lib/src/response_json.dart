import 'dart:convert';

import 'package:shelf/shelf.dart';

class ResponseJson extends Response {
  ResponseJson._(
    super.statusCode, {
    super.body,
    super.headers,
    super.context,
  }) : super(encoding: utf8);

  factory ResponseJson(
    int statusCode, {
    Map<String, dynamic>? body,
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return ResponseJson._(
      statusCode,
      body: body != null ? json.encode(body) : null,
      headers: headers,
      context: context,
    );
  }

  factory ResponseJson.ok(
    Map<String, dynamic> body, {
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return ResponseJson._(
      200,
      body: json.encode(body),
      headers: headers,
      context: context,
    );
  }

  factory ResponseJson.created(
    Map<String, dynamic> body, {
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return ResponseJson._(
      201,
      body: json.encode(body),
      headers: headers,
      context: context,
    );
  }

  factory ResponseJson.accepted(
    Map<String, dynamic> body, {
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return ResponseJson._(
      202,
      body: json.encode(body),
      headers: headers,
      context: context,
    );
  }

  factory ResponseJson.noContent({
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return ResponseJson._(
      204,
      headers: headers,
      context: context,
    );
  }

  factory ResponseJson.notModified({
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return ResponseJson._(
      304,
      headers: headers,
      context: context,
    );
  }

  factory ResponseJson.badRequest(
    Map<String, dynamic> body, {
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return ResponseJson._(
      400,
      body: json.encode(body),
      headers: headers,
      context: context,
    );
  }

  factory ResponseJson.unauthorized(
    Map<String, dynamic> body, {
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return ResponseJson._(
      401,
      body: json.encode(body),
      headers: headers,
      context: context,
    );
  }

  factory ResponseJson.forbidden(
    Map<String, dynamic> body, {
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return ResponseJson._(
      403,
      body: json.encode(body),
      headers: headers,
      context: context,
    );
  }

  factory ResponseJson.notFound(
    Map<String, dynamic> body, {
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return ResponseJson._(
      404,
      body: json.encode(body),
      headers: headers,
      context: context,
    );
  }

  factory ResponseJson.methodNotAllowed(
    Map<String, dynamic> body, {
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return ResponseJson._(
      405,
      body: json.encode(body),
      headers: headers,
      context: context,
    );
  }

  factory ResponseJson.conflict(
    Map<String, dynamic> body, {
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return ResponseJson._(
      409,
      body: json.encode(body),
      headers: headers,
      context: context,
    );
  }

  factory ResponseJson.internalServerError(
    Map<String, dynamic> body, {
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return ResponseJson._(
      500,
      body: json.encode(body),
      headers: headers,
      context: context,
    );
  }

  factory ResponseJson.serviceUnavailable(
    Map<String, dynamic> body, {
    Map<String, String>? headers,
    Map<String, Object>? context,
  }) {
    return ResponseJson._(
      503,
      body: json.encode(body),
      headers: headers,
      context: context,
    );
  }
}
