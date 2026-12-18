// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'announcement_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(announcementsRepository)
final announcementsRepositoryProvider = AnnouncementsRepositoryProvider._();

final class AnnouncementsRepositoryProvider
    extends
        $FunctionalProvider<
          AnnouncementsRepository,
          AnnouncementsRepository,
          AnnouncementsRepository
        >
    with $Provider<AnnouncementsRepository> {
  AnnouncementsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'announcementsRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$announcementsRepositoryHash();

  @$internal
  @override
  $ProviderElement<AnnouncementsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AnnouncementsRepository create(Ref ref) {
    return announcementsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AnnouncementsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AnnouncementsRepository>(value),
    );
  }
}

String _$announcementsRepositoryHash() =>
    r'f9249e7996d0c694c7ae67be66eab7d2e082fb21';

@ProviderFor(announcementFeed)
final announcementFeedProvider = AnnouncementFeedProvider._();

final class AnnouncementFeedProvider
    extends
        $FunctionalProvider<
          AsyncValue<AnnouncementFeed>,
          AnnouncementFeed,
          FutureOr<AnnouncementFeed>
        >
    with $FutureModifier<AnnouncementFeed>, $FutureProvider<AnnouncementFeed> {
  AnnouncementFeedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'announcementFeedProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$announcementFeedHash();

  @$internal
  @override
  $FutureProviderElement<AnnouncementFeed> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<AnnouncementFeed> create(Ref ref) {
    return announcementFeed(ref);
  }
}

String _$announcementFeedHash() => r'1fb4be33fe0339bbe0ffec0eee3c4e258ec4eedf';
