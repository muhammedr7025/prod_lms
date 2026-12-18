// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'children_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(childrenRepository)
final childrenRepositoryProvider = ChildrenRepositoryProvider._();

final class ChildrenRepositoryProvider
    extends
        $FunctionalProvider<
          ChildrenRepository,
          ChildrenRepository,
          ChildrenRepository
        >
    with $Provider<ChildrenRepository> {
  ChildrenRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'childrenRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$childrenRepositoryHash();

  @$internal
  @override
  $ProviderElement<ChildrenRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ChildrenRepository create(Ref ref) {
    return childrenRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChildrenRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChildrenRepository>(value),
    );
  }
}

String _$childrenRepositoryHash() =>
    r'30cfaa21324e03a803a3f6935af76ecada52fe4e';

/// The child switcher list (`GET /api/portal/children`), per signed-in user.

@ProviderFor(portalChildren)
final portalChildrenProvider = PortalChildrenProvider._();

/// The child switcher list (`GET /api/portal/children`), per signed-in user.

final class PortalChildrenProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PortalChild>>,
          List<PortalChild>,
          FutureOr<List<PortalChild>>
        >
    with
        $FutureModifier<List<PortalChild>>,
        $FutureProvider<List<PortalChild>> {
  /// The child switcher list (`GET /api/portal/children`), per signed-in user.
  PortalChildrenProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'portalChildrenProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$portalChildrenHash();

  @$internal
  @override
  $FutureProviderElement<List<PortalChild>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<PortalChild>> create(Ref ref) {
    return portalChildren(ref);
  }
}

String _$portalChildrenHash() => r'7e8bfbc2c33a3f39378b8e9ed0ef982b6dbc0a78';

/// The parent's chosen child id (remembered per user); null until chosen.

@ProviderFor(SelectedChild)
final selectedChildProvider = SelectedChildProvider._();

/// The parent's chosen child id (remembered per user); null until chosen.
final class SelectedChildProvider
    extends $AsyncNotifierProvider<SelectedChild, String?> {
  /// The parent's chosen child id (remembered per user); null until chosen.
  SelectedChildProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedChildProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedChildHash();

  @$internal
  @override
  SelectedChild create() => SelectedChild();
}

String _$selectedChildHash() => r'9ce9290129fc329e17e4cc5c6b92ddfba9c72885';

/// The parent's chosen child id (remembered per user); null until chosen.

abstract class _$SelectedChild extends $AsyncNotifier<String?> {
  FutureOr<String?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<String?>, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<String?>, String?>,
              AsyncValue<String?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Which student the portal queries are about: `null` for a student (the
/// server uses their own enrollment); for a parent the chosen child, or the
/// first linked child.

@ProviderFor(activeStudentId)
final activeStudentIdProvider = ActiveStudentIdProvider._();

/// Which student the portal queries are about: `null` for a student (the
/// server uses their own enrollment); for a parent the chosen child, or the
/// first linked child.

final class ActiveStudentIdProvider
    extends $FunctionalProvider<AsyncValue<String?>, String?, FutureOr<String?>>
    with $FutureModifier<String?>, $FutureProvider<String?> {
  /// Which student the portal queries are about: `null` for a student (the
  /// server uses their own enrollment); for a parent the chosen child, or the
  /// first linked child.
  ActiveStudentIdProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeStudentIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeStudentIdHash();

  @$internal
  @override
  $FutureProviderElement<String?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<String?> create(Ref ref) {
    return activeStudentId(ref);
  }
}

String _$activeStudentIdHash() => r'4fdf1bf46e07e2da997a7b8ebd7089fe4e9452d8';

/// The active child's row (parent screens' header fallback).

@ProviderFor(activeChild)
final activeChildProvider = ActiveChildProvider._();

/// The active child's row (parent screens' header fallback).

final class ActiveChildProvider
    extends
        $FunctionalProvider<
          AsyncValue<PortalChild?>,
          PortalChild?,
          FutureOr<PortalChild?>
        >
    with $FutureModifier<PortalChild?>, $FutureProvider<PortalChild?> {
  /// The active child's row (parent screens' header fallback).
  ActiveChildProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeChildProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeChildHash();

  @$internal
  @override
  $FutureProviderElement<PortalChild?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PortalChild?> create(Ref ref) {
    return activeChild(ref);
  }
}

String _$activeChildHash() => r'2f40ce7c968c464f29bc8637fab4fc90d124f191';
