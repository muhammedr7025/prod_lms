// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'marks_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(marksRepository)
final marksRepositoryProvider = MarksRepositoryProvider._();

final class MarksRepositoryProvider
    extends
        $FunctionalProvider<MarksRepository, MarksRepository, MarksRepository>
    with $Provider<MarksRepository> {
  MarksRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'marksRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$marksRepositoryHash();

  @$internal
  @override
  $ProviderElement<MarksRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MarksRepository create(Ref ref) {
    return marksRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MarksRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MarksRepository>(value),
    );
  }
}

String _$marksRepositoryHash() => r'c8507a38d043b8f715feb7ae9230580f2d868dc9';

@ProviderFor(portalMarks)
final portalMarksProvider = PortalMarksProvider._();

final class PortalMarksProvider
    extends
        $FunctionalProvider<
          AsyncValue<PortalMarks>,
          PortalMarks,
          FutureOr<PortalMarks>
        >
    with $FutureModifier<PortalMarks>, $FutureProvider<PortalMarks> {
  PortalMarksProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'portalMarksProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$portalMarksHash();

  @$internal
  @override
  $FutureProviderElement<PortalMarks> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PortalMarks> create(Ref ref) {
    return portalMarks(ref);
  }
}

String _$portalMarksHash() => r'71079b69b662af6628898ed037d44f9d5280dab4';
