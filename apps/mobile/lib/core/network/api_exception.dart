import 'package:dio/dio.dart';

/// Every failure the data layer surfaces. The API answers errors as
/// `{ error: { code, message, fields? } }` (Nest) or `{ code, message }`
/// (Better Auth under `/api/auth/*`); both map here. Messages are written for
/// people and shown verbatim, as on the web.
class ApiException implements Exception {
  const ApiException({required this.code, required this.message, this.status, this.fields = const {}});

  factory ApiException.fromDio(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const ApiException(code: timeoutCode, message: 'The server is taking too long to answer. Try again.');
      case DioExceptionType.connectionError:
        return const ApiException(code: networkCode, message: 'Could not reach Exatech. Check your connection and try again.');
      case DioExceptionType.cancel:
        return const ApiException(code: 'CANCELLED', message: 'Request cancelled');
      case DioExceptionType.badCertificate:
        return const ApiException(code: networkCode, message: 'The server certificate is not trusted');
      case DioExceptionType.badResponse:
      case DioExceptionType.unknown:
        break;
    }
    final res = e.response;
    if (res == null) {
      return const ApiException(code: networkCode, message: 'Could not reach Exatech. Check your connection and try again.');
    }
    return ApiException.fromResponse(res.statusCode, res.data);
  }

  /// Maps an error body (either shape) to an exception.
  factory ApiException.fromResponse(int? status, Object? data) {
    if (data is Map) {
      final inner = data['error'];
      if (inner is Map) {
        final rawFields = inner['fields'];
        return ApiException(
          status: status,
          code: (inner['code'] as String?) ?? 'HTTP_$status',
          message: (inner['message'] as String?) ?? _fallback(status),
          fields: rawFields is Map ? rawFields.map((k, v) => MapEntry('$k', '$v')) : const {},
        );
      }
      final code = data['code'];
      final message = data['message'];
      if (code is String || message is String) {
        return ApiException(status: status, code: code is String ? code : 'HTTP_$status', message: message is String ? message : _fallback(status));
      }
    }
    return ApiException(status: status, code: 'HTTP_$status', message: _fallback(status));
  }

  static const networkCode = 'NETWORK';
  static const timeoutCode = 'TIMEOUT';

  /// Codes after which the stored session is useless.
  static const sessionCodes = {'UNAUTHENTICATED', 'SESSION_IDLE', 'SESSION_EXPIRED'};

  final String code;
  final String message;
  final int? status;

  /// Per-field messages from validation errors (`{ body: 'Write at least…' }`).
  final Map<String, String> fields;

  bool get isSessionEnded => status == 401 && sessionCodes.contains(code);
  bool get isPasswordChangeRequired => code == 'PASSWORD_CHANGE_REQUIRED';
  bool get isTwoFactorRequired => code == 'TWO_FACTOR_REQUIRED';
  bool get isOffline => code == networkCode || code == timeoutCode;

  /// Worth retrying automatically (connectivity / server hiccup), never for 4xx.
  bool get isTransient => isOffline || (status != null && status! >= 500);

  static String _fallback(int? status) => switch (status) {
        401 => 'Please sign in',
        403 => 'You do not have access to this',
        404 => 'Not found',
        429 => 'Too many requests. Wait a moment and try again.',
        _ => 'Something went wrong. Try again.',
      };

  @override
  String toString() => 'ApiException($status $code: $message)';
}
