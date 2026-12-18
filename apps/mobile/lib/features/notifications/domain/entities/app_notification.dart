import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_notification.freezed.dart';
part 'app_notification.g.dart';

/// In-app notification (`zNotification`).
@freezed
abstract class AppNotification with _$AppNotification {
  const factory AppNotification({
    required String id,
    required String category,
    required String title,
    required String body,
    /// Web path such as `/student/tests/<id>` — the app uses the same paths.
    String? link,
    DateTime? readAt,
    required DateTime createdAt,
  }) = _AppNotification;

  const AppNotification._();

  bool get unread => readAt == null;

  factory AppNotification.fromJson(Map<String, dynamic> json) => _$AppNotificationFromJson(json);
}

@freezed
abstract class NotificationPage with _$NotificationPage {
  const factory NotificationPage({@Default(<AppNotification>[]) List<AppNotification> items, required int unread}) = _NotificationPage;

  factory NotificationPage.fromJson(Map<String, dynamic> json) => _$NotificationPageFromJson(json);
}
