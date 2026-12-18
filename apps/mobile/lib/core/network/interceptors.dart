import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'api_exception.dart';
import 'auth_signals.dart';
import 'session_cookie_store.dart';

/// Native cookie jar: attaches the session cookie and stores `Set-Cookie`.
/// On the web the browser owns cookies, so this is not installed there.
class CookieInterceptor extends Interceptor {
  CookieInterceptor(this._cookies);
  final SessionCookieStore _cookies;

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    await _cookies.load();
    final header = _cookies.header();
    if (header != null) options.headers['cookie'] = header;
    handler.next(options);
  }

  @override
  Future<void> onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) async {
    await _save(response.headers);
    handler.next(response);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    final res = err.response;
    if (res != null) await _save(res.headers);
    handler.next(err);
  }

  Future<void> _save(Headers headers) async {
    final set = headers['set-cookie'];
    if (set != null && set.isNotEmpty) await _cookies.applySetCookie(set);
  }
}

/// Better Auth rejects cookie-bearing POSTs without a trusted `Origin`
/// (`MISSING_OR_NULL_ORIGIN`), so native requests send the configured web origin.
/// Browsers set Origin themselves (it is a forbidden header there).
class OriginInterceptor extends Interceptor {
  OriginInterceptor(this.origin);
  final String origin;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers['origin'] = origin;
    handler.next(options);
  }
}

/// Converts every failure into an [ApiException] and reports session-level
/// codes (expired, password change, 2FA) to the session controller.
class ErrorMappingInterceptor extends Interceptor {
  ErrorMappingInterceptor(this._signals);
  final AuthSignals _signals;

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final mapped = err.error is ApiException ? err.error! as ApiException : ApiException.fromDio(err);
    // The sign-in endpoints answer 401 for wrong passwords; only the app API's session codes end a session.
    final isAuthRoute = err.requestOptions.path.startsWith('/api/auth/');
    if (!isAuthRoute) {
      if (mapped.isSessionEnded) _signals.emit(AuthSignal.sessionEnded);
      if (mapped.isPasswordChangeRequired) _signals.emit(AuthSignal.passwordChangeRequired);
      if (mapped.isTwoFactorRequired) _signals.emit(AuthSignal.twoFactorRequired);
    }
    handler.next(err.copyWith(error: mapped, message: mapped.message));
  }
}

/// Debug-only one-line request log (never logs bodies or cookies).
class DebugLogInterceptor extends Interceptor {
  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    debugPrint('[api] ${response.requestOptions.method} ${response.requestOptions.uri.path} → ${response.statusCode}');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    debugPrint('[api] ${err.requestOptions.method} ${err.requestOptions.uri.path} → ${err.response?.statusCode ?? err.type.name}');
    handler.next(err);
  }
}
