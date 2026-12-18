import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/core_providers.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../data/notifications_remote_data_source.dart';
import '../../data/notifications_repository_impl.dart';
import '../../domain/entities/app_notification.dart';
import '../../domain/notifications_repository.dart';

part 'notifications_providers.g.dart';

@Riverpod(keepAlive: true)
NotificationsRepository notificationsRepository(Ref ref) =>
    NotificationsRepositoryImpl(NotificationsRemoteDataSource(ref.watch(apiClientProvider)));

/// Latest notifications + unread count (bell badge and the list screen).
@riverpod
class Notifications extends _$Notifications {
  NotificationsRepository get _repo => ref.read(notificationsRepositoryProvider);

  @override
  Future<NotificationPage> build() {
    ref.watch(currentUserProvider.select((u) => u?.id));
    return ref.watch(notificationsRepositoryProvider).list();
  }

  Future<void> markRead(String id) async {
    final page = state.value;
    if (page == null) return;
    final target = page.items.where((n) => n.id == id && n.unread);
    if (target.isEmpty) return;
    // Visibility toggles may be optimistic; the server is re-read afterwards.
    state = AsyncData(
      page.copyWith(
        items: [for (final n in page.items) n.id == id ? n.copyWith(readAt: DateTime.now()) : n],
        unread: (page.unread - 1).clamp(0, page.unread),
      ),
    );
    await _repo.markRead(id);
    ref.invalidateSelf();
  }

  Future<void> markAllRead() async {
    await _repo.markAllRead();
    ref.invalidateSelf();
    await future;
  }
}
