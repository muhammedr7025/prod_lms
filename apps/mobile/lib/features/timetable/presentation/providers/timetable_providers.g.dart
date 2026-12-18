// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timetable_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(timetableRepository)
final timetableRepositoryProvider = TimetableRepositoryProvider._();

final class TimetableRepositoryProvider
    extends
        $FunctionalProvider<
          TimetableRepository,
          TimetableRepository,
          TimetableRepository
        >
    with $Provider<TimetableRepository> {
  TimetableRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'timetableRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$timetableRepositoryHash();

  @$internal
  @override
  $ProviderElement<TimetableRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  TimetableRepository create(Ref ref) {
    return timetableRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TimetableRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TimetableRepository>(value),
    );
  }
}

String _$timetableRepositoryHash() =>
    r'805e5891c4658b24e01bfda365016463875151ef';

/// A week of the timetable; `week == null` is the current week.

@ProviderFor(portalTimetable)
final portalTimetableProvider = PortalTimetableFamily._();

/// A week of the timetable; `week == null` is the current week.

final class PortalTimetableProvider
    extends
        $FunctionalProvider<
          AsyncValue<PortalTimetable>,
          PortalTimetable,
          FutureOr<PortalTimetable>
        >
    with $FutureModifier<PortalTimetable>, $FutureProvider<PortalTimetable> {
  /// A week of the timetable; `week == null` is the current week.
  PortalTimetableProvider._({
    required PortalTimetableFamily super.from,
    required String? super.argument,
  }) : super(
         retry: null,
         name: r'portalTimetableProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$portalTimetableHash();

  @override
  String toString() {
    return r'portalTimetableProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<PortalTimetable> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PortalTimetable> create(Ref ref) {
    final argument = this.argument as String?;
    return portalTimetable(ref, week: argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PortalTimetableProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$portalTimetableHash() => r'fc6fbf3b5d1d3dfa057adc7cab45e0886f5f512e';

/// A week of the timetable; `week == null` is the current week.

final class PortalTimetableFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<PortalTimetable>, String?> {
  PortalTimetableFamily._()
    : super(
        retry: null,
        name: r'portalTimetableProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// A week of the timetable; `week == null` is the current week.

  PortalTimetableProvider call({String? week}) =>
      PortalTimetableProvider._(argument: week, from: this);

  @override
  String toString() => r'portalTimetableProvider';
}
