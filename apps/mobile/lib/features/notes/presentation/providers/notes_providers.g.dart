// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notes_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(notesRepository)
final notesRepositoryProvider = NotesRepositoryProvider._();

final class NotesRepositoryProvider
    extends
        $FunctionalProvider<NotesRepository, NotesRepository, NotesRepository>
    with $Provider<NotesRepository> {
  NotesRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notesRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notesRepositoryHash();

  @$internal
  @override
  $ProviderElement<NotesRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NotesRepository create(Ref ref) {
    return notesRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NotesRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NotesRepository>(value),
    );
  }
}

String _$notesRepositoryHash() => r'81ad0b48b68c435a029cb47e8d2d2ce4efc2000b';

@ProviderFor(portalNotes)
final portalNotesProvider = PortalNotesProvider._();

final class PortalNotesProvider
    extends
        $FunctionalProvider<
          AsyncValue<PortalNotes>,
          PortalNotes,
          FutureOr<PortalNotes>
        >
    with $FutureModifier<PortalNotes>, $FutureProvider<PortalNotes> {
  PortalNotesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'portalNotesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$portalNotesHash();

  @$internal
  @override
  $FutureProviderElement<PortalNotes> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PortalNotes> create(Ref ref) {
    return portalNotes(ref);
  }
}

String _$portalNotesHash() => r'bf694f095af77d6a6a3eb48b1cd028e9ad058c04';
