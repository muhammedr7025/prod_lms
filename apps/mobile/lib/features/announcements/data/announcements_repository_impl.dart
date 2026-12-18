import '../domain/announcements_repository.dart';
import '../domain/entities/announcement.dart';
import 'announcements_remote_data_source.dart';

class AnnouncementsRepositoryImpl implements AnnouncementsRepository {
  AnnouncementsRepositoryImpl(this._remote);
  final AnnouncementsRemoteDataSource _remote;

  @override
  Future<AnnouncementFeed> feed() => _remote.feed();

  @override
  Future<void> markRead(String id) => _remote.read(id);

  @override
  Future<void> acknowledge(String id) => _remote.ack(id);
}
