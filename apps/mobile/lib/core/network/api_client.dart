import 'dart:typed_data';

import 'package:dio/dio.dart';

import 'api_exception.dart';

typedef Json = Map<String, dynamic>;

/// Decodes a JSON value into a typed model (usually `Model.fromJson`).
typedef Decoder<T> = T Function(Object? json);

/// Thin typed wrapper over Dio. Every method either returns the decoded model
/// or throws an [ApiException] — callers never see Dio types.
class ApiClient {
  ApiClient(this._dio);
  final Dio _dio;

  Future<T> get<T>(String path, Decoder<T> decode, {Map<String, Object?>? query}) =>
      _send(() => _dio.get<Object?>(path, queryParameters: _clean(query)), decode);

  Future<T> post<T>(String path, Decoder<T> decode, {Object? body, Map<String, Object?>? query}) =>
      _send(() => _dio.post<Object?>(path, data: body ?? const <String, Object?>{}, queryParameters: _clean(query)), decode);

  Future<T> put<T>(String path, Decoder<T> decode, {Object? body}) =>
      _send(() => _dio.put<Object?>(path, data: body ?? const <String, Object?>{}), decode);

  /// Raw bytes (PDF documents), with the session cookie.
  Future<Uint8List> getBytes(String path) async {
    try {
      final res = await _dio.get<List<int>>(path, options: Options(responseType: ResponseType.bytes));
      return Uint8List.fromList(res.data ?? const []);
    } on DioException catch (e) {
      throw _map(e);
    }
  }

  /// Multipart upload (`/api/files?purpose=…`), one file per request.
  Future<T> upload<T>(String path, Decoder<T> decode, {required List<int> bytes, required String filename, Map<String, Object?>? query}) {
    final form = FormData.fromMap({'file': MultipartFile.fromBytes(bytes, filename: filename)});
    return _send(() => _dio.post<Object?>(path, data: form, queryParameters: _clean(query)), decode);
  }

  Future<T> _send<T>(Future<Response<Object?>> Function() call, Decoder<T> decode) async {
    final Response<Object?> res;
    try {
      res = await call();
    } on DioException catch (e) {
      throw _map(e);
    }
    try {
      return decode(res.data);
    } on ApiException {
      rethrow;
    } on Object catch (e) {
      // A contract drift: say so plainly instead of crashing a screen.
      throw ApiException(code: 'BAD_RESPONSE', message: 'The server sent an unexpected answer. Update the app or try again later.', status: res.statusCode, fields: {'_': '$e'});
    }
  }

  static ApiException _map(DioException e) => e.error is ApiException ? e.error! as ApiException : ApiException.fromDio(e);

  static Map<String, Object?>? _clean(Map<String, Object?>? q) {
    if (q == null) return null;
    final out = <String, Object?>{};
    q.forEach((k, v) {
      if (v != null) out[k] = v;
    });
    return out.isEmpty ? null : out;
  }
}

/// Decoder helpers.
Json asJson(Object? v) => (v! as Map).cast<String, dynamic>();

/// Ignores the body (`{ ok: true }` responses).
void ignoreBody(Object? _) {}
