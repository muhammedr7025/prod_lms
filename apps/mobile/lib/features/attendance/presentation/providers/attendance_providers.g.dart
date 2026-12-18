// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(attendanceRepository)
final attendanceRepositoryProvider = AttendanceRepositoryProvider._();

final class AttendanceRepositoryProvider
    extends
        $FunctionalProvider<
          AttendanceRepository,
          AttendanceRepository,
          AttendanceRepository
        >
    with $Provider<AttendanceRepository> {
  AttendanceRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'attendanceRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$attendanceRepositoryHash();

  @$internal
  @override
  $ProviderElement<AttendanceRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AttendanceRepository create(Ref ref) {
    return attendanceRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AttendanceRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AttendanceRepository>(value),
    );
  }
}

String _$attendanceRepositoryHash() =>
    r'499c1090f09e20dfa19364c61b5ba1636c93a9f8';

@ProviderFor(portalAttendance)
final portalAttendanceProvider = PortalAttendanceProvider._();

final class PortalAttendanceProvider
    extends
        $FunctionalProvider<
          AsyncValue<PortalAttendance>,
          PortalAttendance,
          FutureOr<PortalAttendance>
        >
    with $FutureModifier<PortalAttendance>, $FutureProvider<PortalAttendance> {
  PortalAttendanceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'portalAttendanceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$portalAttendanceHash();

  @$internal
  @override
  $FutureProviderElement<PortalAttendance> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PortalAttendance> create(Ref ref) {
    return portalAttendance(ref);
  }
}

String _$portalAttendanceHash() => r'b273c04a5be5684f1ab36f23b484ab20d12fa5e3';
