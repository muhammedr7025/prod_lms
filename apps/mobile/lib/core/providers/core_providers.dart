import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../config/app_config.dart';
import '../files/document_opener.dart';
import '../network/api_client.dart';
import '../network/auth_signals.dart';
import '../network/interceptors.dart';
import '../network/session_cookie_store.dart';
import '../storage/key_value_store.dart';

part 'core_providers.g.dart';

/// Build configuration. Overridden in `main()` (and in tests).
@Riverpod(keepAlive: true)
AppConfig appConfig(Ref ref) => AppConfig.fromEnvironment();

@Riverpod(keepAlive: true)
KeyValueStore keyValueStore(Ref ref) => SecureKeyValueStore();

@Riverpod(keepAlive: true)
SessionCookieStore sessionCookieStore(Ref ref) => SessionCookieStore(ref.watch(keyValueStoreProvider));

@Riverpod(keepAlive: true)
AuthSignals authSignals(Ref ref) {
  final signals = AuthSignals();
  ref.onDispose(signals.dispose);
  return signals;
}

@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final config = ref.watch(appConfigProvider);
  final dio = Dio(
    BaseOptions(
      baseUrl: config.apiBaseUrl.toString(),
      connectTimeout: config.connectTimeout,
      receiveTimeout: config.receiveTimeout,
      contentType: Headers.jsonContentType,
      headers: {'accept': 'application/json', 'x-client': 'exatech-mobile'},
    ),
  );
  if (!kIsWeb) {
    dio.interceptors
      ..add(OriginInterceptor(config.webOrigin))
      ..add(CookieInterceptor(ref.watch(sessionCookieStoreProvider)));
  }
  dio.interceptors.add(ErrorMappingInterceptor(ref.watch(authSignalsProvider)));
  if (kDebugMode) dio.interceptors.add(DebugLogInterceptor());
  ref.onDispose(dio.close);
  return dio;
}

@Riverpod(keepAlive: true)
ApiClient apiClient(Ref ref) => ApiClient(ref.watch(dioProvider));

@Riverpod(keepAlive: true)
DocumentOpener documentOpener(Ref ref) => DocumentOpener(ref.watch(apiClientProvider), ref.watch(appConfigProvider));
