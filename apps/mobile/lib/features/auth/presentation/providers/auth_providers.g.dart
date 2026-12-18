// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(authRepository)
final authRepositoryProvider = AuthRepositoryProvider._();

final class AuthRepositoryProvider
    extends $FunctionalProvider<AuthRepository, AuthRepository, AuthRepository>
    with $Provider<AuthRepository> {
  AuthRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authRepositoryHash();

  @$internal
  @override
  $ProviderElement<AuthRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AuthRepository create(Ref ref) {
    return authRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthRepository>(value),
    );
  }
}

String _$authRepositoryHash() => r'd2373e58700c9edee352376b191fb4890255bffb';

/// The session: restored from the stored cookie at launch, updated by
/// sign-in/out and by session signals from the network layer.

@ProviderFor(SessionController)
final sessionControllerProvider = SessionControllerProvider._();

/// The session: restored from the stored cookie at launch, updated by
/// sign-in/out and by session signals from the network layer.
final class SessionControllerProvider
    extends $AsyncNotifierProvider<SessionController, SessionState> {
  /// The session: restored from the stored cookie at launch, updated by
  /// sign-in/out and by session signals from the network layer.
  SessionControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionControllerHash();

  @$internal
  @override
  SessionController create() => SessionController();
}

String _$sessionControllerHash() => r'41de40bb566b3539bce5f4c40db42307296c99c4';

/// The session: restored from the stored cookie at launch, updated by
/// sign-in/out and by session signals from the network layer.

abstract class _$SessionController extends $AsyncNotifier<SessionState> {
  FutureOr<SessionState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<SessionState>, SessionState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<SessionState>, SessionState>,
              AsyncValue<SessionState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// The signed-in user, or null.

@ProviderFor(currentUser)
final currentUserProvider = CurrentUserProvider._();

/// The signed-in user, or null.

final class CurrentUserProvider
    extends $FunctionalProvider<AppUser?, AppUser?, AppUser?>
    with $Provider<AppUser?> {
  /// The signed-in user, or null.
  CurrentUserProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentUserProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentUserHash();

  @$internal
  @override
  $ProviderElement<AppUser?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppUser? create(Ref ref) {
    return currentUser(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppUser? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppUser?>(value),
    );
  }
}

String _$currentUserHash() => r'7ca6a6e56b0a9a065681b66cf3fb63a7cbf6c218';

/// Demo personas for the sign-in screen (DEMO builds against a demo server).

@ProviderFor(demoPersonas)
final demoPersonasProvider = DemoPersonasProvider._();

/// Demo personas for the sign-in screen (DEMO builds against a demo server).

final class DemoPersonasProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<DemoPersona>>,
          List<DemoPersona>,
          FutureOr<List<DemoPersona>>
        >
    with
        $FutureModifier<List<DemoPersona>>,
        $FutureProvider<List<DemoPersona>> {
  /// Demo personas for the sign-in screen (DEMO builds against a demo server).
  DemoPersonasProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'demoPersonasProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$demoPersonasHash();

  @$internal
  @override
  $FutureProviderElement<List<DemoPersona>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<DemoPersona>> create(Ref ref) {
    return demoPersonas(ref);
  }
}

String _$demoPersonasHash() => r'93b22c485ffbb51636e0ebd5dfe689e1fb0472bb';
