import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/core_providers.dart';
import '../../data/announcements_remote_data_source.dart';
import '../../data/announcements_repository_impl.dart';
import '../../domain/announcements_repository.dart';
import '../../domain/entities/announcement.dart';

part 'announcement_providers.g.dart';

@Riverpod(keepAlive: true)
AnnouncementsRepository announcementsRepository(Ref ref) =>
    AnnouncementsRepositoryImpl(AnnouncementsRemoteDataSource(ref.watch(apiClientProvider)));

@riverpod
Future<AnnouncementFeed> announcementFeed(Ref ref) => ref.watch(announcementsRepositoryProvider).feed();
