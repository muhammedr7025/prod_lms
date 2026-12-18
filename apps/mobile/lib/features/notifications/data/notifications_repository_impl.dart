import '../domain/entities/app_notification.dart';
import '../domain/notifications_repository.dart';
import 'notifications_remote_data_source.dart';

class NotificationsRepositoryImpl implements NotificationsRepository {
  NotificationsRepositoryImpl(this._remote);
  final NotificationsRemoteDataSource _remote;

  @override
  Future<NotificationPage> list({int limit = 30}) => _remote.list(limit.clamp(1, 100));

  @override
  Future<void> markRead(String id) => _remote.markRead(id);

  @override
  Future<void> markAllRead() => _remote.markAllRead();
}
