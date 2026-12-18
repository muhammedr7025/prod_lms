import '../../../core/network/api_client.dart';
import '../../../core/network/api_paths.dart';
import '../domain/entities/app_notification.dart';

class NotificationsRemoteDataSource {
  NotificationsRemoteDataSource(this._api);
  final ApiClient _api;

  Future<NotificationPage> list(int limit) => _api.get(ApiPaths.notifications, (j) => NotificationPage.fromJson(asJson(j)), query: {'limit': limit});
  Future<void> markRead(String id) => _api.post(ApiPaths.notificationRead(id), ignoreBody);
  Future<void> markAllRead() => _api.post(ApiPaths.notificationsReadAll, ignoreBody);
}
