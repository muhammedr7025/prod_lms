import 'entities/app_notification.dart';

abstract interface class NotificationsRepository {
  Future<NotificationPage> list({int limit = 30});
  Future<void> markRead(String id);
  Future<void> markAllRead();
}
