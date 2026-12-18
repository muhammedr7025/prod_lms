import 'entities/announcement.dart';

abstract interface class AnnouncementsRepository {
  Future<AnnouncementFeed> feed();
  Future<void> markRead(String id);
  Future<void> acknowledge(String id);
}
