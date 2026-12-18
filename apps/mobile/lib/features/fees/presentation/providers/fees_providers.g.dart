// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fees_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(feesRepository)
final feesRepositoryProvider = FeesRepositoryProvider._();

final class FeesRepositoryProvider
    extends $FunctionalProvider<FeesRepository, FeesRepository, FeesRepository>
    with $Provider<FeesRepository> {
  FeesRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'feesRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$feesRepositoryHash();

  @$internal
  @override
  $ProviderElement<FeesRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FeesRepository create(Ref ref) {
    return feesRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FeesRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FeesRepository>(value),
    );
  }
}

String _$feesRepositoryHash() => r'c338265fa5f567d493d423b7f69acd6b33370102';

@ProviderFor(portalFees)
final portalFeesProvider = PortalFeesProvider._();

final class PortalFeesProvider
    extends
        $FunctionalProvider<
          AsyncValue<PortalFees>,
          PortalFees,
          FutureOr<PortalFees>
        >
    with $FutureModifier<PortalFees>, $FutureProvider<PortalFees> {
  PortalFeesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'portalFeesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$portalFeesHash();

  @$internal
  @override
  $FutureProviderElement<PortalFees> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<PortalFees> create(Ref ref) {
    return portalFees(ref);
  }
}

String _$portalFeesHash() => r'34cc8d5a6ca283d00f318e5c2f60b385b9c29cb0';
