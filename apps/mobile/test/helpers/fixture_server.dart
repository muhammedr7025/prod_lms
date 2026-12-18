import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';

/// A Dio adapter that answers GETs from `test/fixtures/api/<role>/` (real
/// responses captured from the demo API): `/api/portal/home` →
/// `portal_home.json`. Writes answer `{}`; unknown paths answer 404 in the
/// API's error shape.
class FixtureServer implements HttpClientAdapter {
  FixtureServer(this.role);

  final String role;
  final List<String> requests = [];

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    final path = options.uri.path;
    requests.add('${options.method} $path');
    if (options.method != 'GET') return _json(200, '{}');
    final name = path.replaceFirst('/api/', '').replaceAll('/', '_');
    final file = File('test/fixtures/api/$role/$name.json');
    if (!file.existsSync()) return _json(404, jsonEncode({'error': {'code': 'NOT_FOUND', 'message': 'No fixture for $path'}}));
    return _json(200, file.readAsStringSync());
  }

  ResponseBody _json(int status, String body) => ResponseBody.fromString(body, status, headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      });

  @override
  void close({bool force = false}) {}
}
