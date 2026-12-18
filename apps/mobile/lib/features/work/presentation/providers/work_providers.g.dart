// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(workRepository)
final workRepositoryProvider = WorkRepositoryProvider._();

final class WorkRepositoryProvider
    extends $FunctionalProvider<WorkRepository, WorkRepository, WorkRepository>
    with $Provider<WorkRepository> {
  WorkRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'workRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$workRepositoryHash();

  @$internal
  @override
  $ProviderElement<WorkRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  WorkRepository create(Ref ref) {
    return workRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WorkRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WorkRepository>(value),
    );
  }
}

String _$workRepositoryHash() => r'607b8e8120485ff5831269b080e21a24facfdc39';

@ProviderFor(portalWork)
final portalWorkProvider = PortalWorkProvider._();

final class PortalWorkProvider
    extends
        $FunctionalProvider<
          AsyncValue<PortalWork>,
          PortalWork,
          FutureOr<PortalWork>
        >
    with $FutureModifier<PortalWork>, $FutureProvider<PortalWork> {
  PortalWorkProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'portalWorkProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$portalWorkHash();

  @$internal
  @override
  $FutureProviderElement<PortalWork> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<PortalWork> create(Ref ref) {
    return portalWork(ref);
  }
}

String _$portalWorkHash() => r'78ed2a44b904e900c3e0859d791bb2e9d66a062f';
