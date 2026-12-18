import 'package:dio/dio.dart';
import 'package:exatech_portal/core/network/api_exception.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('maps the Nest error shape with fields', () {
    final e = ApiException.fromResponse(400, {
      'error': {'code': 'INVALID', 'message': 'Write at least 10 characters', 'fields': {'body': 'Too short'}},
    });
    expect(e.code, 'INVALID');
    expect(e.message, 'Write at least 10 characters');
    expect(e.fields, {'body': 'Too short'});
    expect(e.isTransient, isFalse);
  });

  test('maps the Better Auth error shape', () {
    final e = ApiException.fromResponse(401, {'code': 'INVALID_EMAIL_OR_PASSWORD', 'message': 'Invalid email or password'});
    expect(e.code, 'INVALID_EMAIL_OR_PASSWORD');
    expect(e.message, 'Invalid email or password');
    expect(e.isSessionEnded, isFalse);
  });

  test('session, password and 2FA signals', () {
    expect(ApiException.fromResponse(401, {'error': {'code': 'SESSION_IDLE', 'message': 'x'}}).isSessionEnded, isTrue);
    expect(ApiException.fromResponse(403, {'error': {'code': 'PASSWORD_CHANGE_REQUIRED', 'message': 'x'}}).isPasswordChangeRequired, isTrue);
    expect(ApiException.fromResponse(401, {'error': {'code': 'TWO_FACTOR_REQUIRED', 'message': 'x'}}).isTwoFactorRequired, isTrue);
  });

  test('falls back on a non-JSON body', () {
    final e = ApiException.fromResponse(502, '<html>Bad gateway</html>');
    expect(e.code, 'HTTP_502');
    expect(e.isTransient, isTrue);
  });

  test('connection errors are offline and transient', () {
    final e = ApiException.fromDio(DioException.connectionError(requestOptions: RequestOptions(), reason: 'refused'));
    expect(e.isOffline, isTrue);
    expect(e.isTransient, isTrue);
  });

  test('bad responses read the body', () {
    final opts = RequestOptions(path: '/api/portal/tests/x/answers');
    final e = ApiException.fromDio(DioException.badResponse(
      statusCode: 409,
      requestOptions: opts,
      response: Response<Object?>(requestOptions: opts, statusCode: 409, data: {'error': {'code': 'TIME_UP', 'message': 'Time is up'}}),
    ));
    expect(e.code, 'TIME_UP');
    expect(e.status, 409);
  });
}
