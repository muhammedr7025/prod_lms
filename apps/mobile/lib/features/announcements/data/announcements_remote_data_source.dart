import '../../../core/network/api_client.dart';
import '../../../core/network/api_paths.dart';
import '../domain/entities/announcement.dart';

class AnnouncementsRemoteDataSource {
  AnnouncementsRemoteDataSource(this._api);
  final ApiClient _api;

  Future<AnnouncementFeed> feed() => _api.get(ApiPaths.announcementsFeed, (j) => AnnouncementFeed.fromJson(asJson(j)));
  Future<void> read(String id) => _api.post(ApiPaths.announcementRead(id), ignoreBody);
  Future<void> ack(String id) => _api.post(ApiPaths.announcementAck(id), ignoreBody);
}
