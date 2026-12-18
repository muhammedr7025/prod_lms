// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'core_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Build configuration. Overridden in `main()` (and in tests).

@ProviderFor(appConfig)
final appConfigProvider = AppConfigProvider._();

/// Build configuration. Overridden in `main()` (and in tests).

final class AppConfigProvider
    extends $FunctionalProvider<AppConfig, AppConfig, AppConfig>
    with $Provider<AppConfig> {
  /// Build configuration. Overridden in `main()` (and in tests).
  AppConfigProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appConfigProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appConfigHash();

  @$internal
  @override
  $ProviderElement<AppConfig> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppConfig create(Ref ref) {
    return appConfig(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppConfig value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppConfig>(value),
    );
  }
}

String _$appConfigHash() => r'87f9d20a2d92252672162b2ce97547b7b2479239';

@ProviderFor(keyValueStore)
final keyValueStoreProvider = KeyValueStoreProvider._();

final class KeyValueStoreProvider
    extends $FunctionalProvider<KeyValueStore, KeyValueStore, KeyValueStore>
    with $Provider<KeyValueStore> {
  KeyValueStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'keyValueStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$keyValueStoreHash();

  @$internal
  @override
  $ProviderElement<KeyValueStore> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  KeyValueStore create(Ref ref) {
    return keyValueStore(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(KeyValueStore value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<KeyValueStore>(value),
    );
  }
}

String _$keyValueStoreHash() => r'9ffd3436760b8d239a333602675030b0359a34b2';

@ProviderFor(sessionCookieStore)
final sessionCookieStoreProvider = SessionCookieStoreProvider._();

final class SessionCookieStoreProvider
    extends
        $FunctionalProvider<
          SessionCookieStore,
          SessionCookieStore,
          SessionCookieStore
        >
    with $Provider<SessionCookieStore> {
  SessionCookieStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionCookieStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionCookieStoreHash();

  @$internal
  @override
  $ProviderElement<SessionCookieStore> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SessionCookieStore create(Ref ref) {
    return sessionCookieStore(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SessionCookieStore value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SessionCookieStore>(value),
    );
  }
}

String _$sessionCookieStoreHash() =>
    r'b8a555089e1652ad7b662474a186659e0549447e';

@ProviderFor(authSignals)
final authSignalsProvider = AuthSignalsProvider._();

final class AuthSignalsProvider
    extends $FunctionalProvider<AuthSignals, AuthSignals, AuthSignals>
    with $Provider<AuthSignals> {
  AuthSignalsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authSignalsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authSignalsHash();

  @$internal
  @override
  $ProviderElement<AuthSignals> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AuthSignals create(Ref ref) {
    return authSignals(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthSignals value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthSignals>(value),
    );
  }
}

String _$authSignalsHash() => r'96f30abbc306de06e2a0ca1da06e93b8e4770662';

@ProviderFor(dio)
final dioProvider = DioProvider._();

final class DioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  DioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return dio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$dioHash() => r'e2de8afc5574c3582c3fd09d6c4952a7042f8c8b';

@ProviderFor(apiClient)
final apiClientProvider = ApiClientProvider._();

final class ApiClientProvider
    extends $FunctionalProvider<ApiClient, ApiClient, ApiClient>
    with $Provider<ApiClient> {
  ApiClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'apiClientProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$apiClientHash();

  @$internal
  @override
  $ProviderElement<ApiClient> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ApiClient create(Ref ref) {
    return apiClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ApiClient value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ApiClient>(value),
    );
  }
}

String _$apiClientHash() => r'8c4443c9c80070ab4a96afd745c581b3de2e615d';

@ProviderFor(documentOpener)
final documentOpenerProvider = DocumentOpenerProvider._();

final class DocumentOpenerProvider
    extends $FunctionalProvider<DocumentOpener, DocumentOpener, DocumentOpener>
    with $Provider<DocumentOpener> {
  DocumentOpenerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'documentOpenerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$documentOpenerHash();

  @$internal
  @override
  $ProviderElement<DocumentOpener> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DocumentOpener create(Ref ref) {
    return documentOpener(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DocumentOpener value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DocumentOpener>(value),
    );
  }
}

String _$documentOpenerHash() => r'b0f01c785c19f2f545c5f0438be147c46b9d795f';
