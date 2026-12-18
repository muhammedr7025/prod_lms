// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tests_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(testsRepository)
final testsRepositoryProvider = TestsRepositoryProvider._();

final class TestsRepositoryProvider
    extends
        $FunctionalProvider<TestsRepository, TestsRepository, TestsRepository>
    with $Provider<TestsRepository> {
  TestsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'testsRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$testsRepositoryHash();

  @$internal
  @override
  $ProviderElement<TestsRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TestsRepository create(Ref ref) {
    return testsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TestsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TestsRepository>(value),
    );
  }
}

String _$testsRepositoryHash() => r'cb411391bc08102d5e4a6148cc5edd7e68f74098';

@ProviderFor(testsList)
final testsListProvider = TestsListProvider._();

final class TestsListProvider
    extends
        $FunctionalProvider<
          AsyncValue<TestsList>,
          TestsList,
          FutureOr<TestsList>
        >
    with $FutureModifier<TestsList>, $FutureProvider<TestsList> {
  TestsListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'testsListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$testsListHash();

  @$internal
  @override
  $FutureProviderElement<TestsList> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<TestsList> create(Ref ref) {
    return testsList(ref);
  }
}

String _$testsListHash() => r'28c93bdd0f82f7893c6e08ff84208629fa6b6239';

/// Drives one test: start, answer per tap (serialised per question so the
/// last tap always wins), submit (manual or at 0:00), and reload when the
/// server says time is up.

@ProviderFor(TestRun)
final testRunProvider = TestRunFamily._();

/// Drives one test: start, answer per tap (serialised per question so the
/// last tap always wins), submit (manual or at 0:00), and reload when the
/// server says time is up.
final class TestRunProvider
    extends $AsyncNotifierProvider<TestRun, TestRunState> {
  /// Drives one test: start, answer per tap (serialised per question so the
  /// last tap always wins), submit (manual or at 0:00), and reload when the
  /// server says time is up.
  TestRunProvider._({
    required TestRunFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'testRunProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$testRunHash();

  @override
  String toString() {
    return r'testRunProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  TestRun create() => TestRun();

  @override
  bool operator ==(Object other) {
    return other is TestRunProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$testRunHash() => r'ad1e1ab08c75fc0fa54f997430f9b4d35de6d44b';

/// Drives one test: start, answer per tap (serialised per question so the
/// last tap always wins), submit (manual or at 0:00), and reload when the
/// server says time is up.

final class TestRunFamily extends $Family
    with
        $ClassFamilyOverride<
          TestRun,
          AsyncValue<TestRunState>,
          TestRunState,
          FutureOr<TestRunState>,
          String
        > {
  TestRunFamily._()
    : super(
        retry: null,
        name: r'testRunProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Drives one test: start, answer per tap (serialised per question so the
  /// last tap always wins), submit (manual or at 0:00), and reload when the
  /// server says time is up.

  TestRunProvider call(String testId) =>
      TestRunProvider._(argument: testId, from: this);

  @override
  String toString() => r'testRunProvider';
}

/// Drives one test: start, answer per tap (serialised per question so the
/// last tap always wins), submit (manual or at 0:00), and reload when the
/// server says time is up.

abstract class _$TestRun extends $AsyncNotifier<TestRunState> {
  late final _$args = ref.$arg as String;
  String get testId => _$args;

  FutureOr<TestRunState> build(String testId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<TestRunState>, TestRunState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<TestRunState>, TestRunState>,
              AsyncValue<TestRunState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
