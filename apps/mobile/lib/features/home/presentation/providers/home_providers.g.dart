// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(homeRepository)
final homeRepositoryProvider = HomeRepositoryProvider._();

final class HomeRepositoryProvider
    extends $FunctionalProvider<HomeRepository, HomeRepository, HomeRepository>
    with $Provider<HomeRepository> {
  HomeRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeRepositoryHash();

  @$internal
  @override
  $ProviderElement<HomeRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  HomeRepository create(Ref ref) {
    return homeRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HomeRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HomeRepository>(value),
    );
  }
}

String _$homeRepositoryHash() => r'680c03ee94510da8f957b3467c53275ac1e0e411';

/// Home for the student, or for the parent's active child.

@ProviderFor(portalHome)
final portalHomeProvider = PortalHomeProvider._();

/// Home for the student, or for the parent's active child.

final class PortalHomeProvider
    extends
        $FunctionalProvider<
          AsyncValue<PortalHome>,
          PortalHome,
          FutureOr<PortalHome>
        >
    with $FutureModifier<PortalHome>, $FutureProvider<PortalHome> {
  /// Home for the student, or for the parent's active child.
  PortalHomeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'portalHomeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$portalHomeHash();

  @$internal
  @override
  $FutureProviderElement<PortalHome> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<PortalHome> create(Ref ref) {
    return portalHome(ref);
  }
}

String _$portalHomeHash() => r'ad413db462bec630c9459fef36d7d8115148d668';
