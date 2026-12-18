import 'package:freezed_annotation/freezed_annotation.dart';

part 'announcement.freezed.dart';
part 'announcement.g.dart';

/// Announcement feed item (`zAnnouncementFeedItem`).
@freezed
abstract class Announcement with _$Announcement {
  const factory Announcement({
    required String id,
    /// "Pinned · Branch" / "Teacher · DM-A"
    required String kicker,
    required String title,
    required String body,
    required bool pinned,
    required DateTime publishAt,
    DateTime? expiresAt,
    required bool ackRequired,
    DateTime? readAt,
    DateTime? ackedAt,
    required String authorName,
  }) = _Announcement;

  const Announcement._();

  bool get needsAck => ackRequired && ackedAt == null;

  factory Announcement.fromJson(Map<String, dynamic> json) => _$AnnouncementFromJson(json);
}

@freezed
abstract class AnnouncementFeed with _$AnnouncementFeed {
  const factory AnnouncementFeed({@Default(<Announcement>[]) List<Announcement> items, required int unread}) = _AnnouncementFeed;

  const AnnouncementFeed._();

  /// The card on Home: an unacknowledged "ack required" one first, else the latest.
  Announcement? get featured {
    for (final a in items) {
      if (a.needsAck) return a;
    }
    return items.isEmpty ? null : items.first;
  }

  factory AnnouncementFeed.fromJson(Map<String, dynamic> json) => _$AnnouncementFeedFromJson(json);
}
