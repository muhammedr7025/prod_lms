import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/routing/links.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/utils/async.dart';
import '../../../../core/utils/ist.dart';
import '../../../../core/widgets/blueprint_card.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/layout.dart';
import '../../domain/entities/app_notification.dart';
import '../providers/notifications_providers.dart';

/// In-app notifications; tapping one marks it read and opens its screen.
class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final page = ref.watch(notificationsProvider);
    final unread = page.value?.unread ?? 0;
    return Scaffold(
      appBar: AppBar(
        leading: const BackOrHomeButton(),
        title: const Text('Notifications'),
        actions: [
          if (unread > 0)
            TextButton(
              onPressed: () async {
                try {
                  await ref.read(notificationsProvider.notifier).markAllRead();
                } on ApiException catch (e) {
                  if (context.mounted) showToast(context, e.message);
                }
              },
              child: const Text('Mark all read'),
            ),
        ],
      ),
      body: PortalPage(
        onRefresh: () => settle(ref.refresh(notificationsProvider.future)),
        children: [
          AsyncSection<NotificationPage>(
            value: page,
            what: 'notifications',
            onRetry: () => ref.invalidate(notificationsProvider),
            builder: (d) => d.items.isEmpty
                ? const EmptyCard('You are all caught up.', title: 'No notifications')
                : BlueprintCard(
                    padding: EdgeInsets.zero,
                    child: Column(children: [for (final n in d.items) _NotificationRow(item: n)]),
                  ),
          ),
        ],
      ),
    );
  }
}

class _NotificationRow extends ConsumerWidget {
  const _NotificationRow({required this.item});
  final AppNotification item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Semantics(
      button: item.link != null,
      label: '${item.unread ? 'Unread. ' : ''}${item.title}. ${item.body}',
      excludeSemantics: true,
      child: InkWell(
        onTap: () {
          ref.read(notificationsProvider.notifier).markRead(item.id).catchError((Object _) {});
          openPortalLink(context, item.link);
        },
        child: Container(
          constraints: const BoxConstraints(minHeight: 56),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: item.unread ? ExaColors.accent100 : null,
            border: const Border(bottom: BorderSide(color: ExaColors.divider)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 6, right: 10),
                child: Container(width: 8, height: 8, color: item.unread ? ExaColors.accent : Colors.transparent),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.title, style: TextStyle(fontWeight: item.unread ? FontWeight.w600 : FontWeight.w500)),
                    Text(item.body, style: const TextStyle(fontSize: 13, color: ExaColors.neutral700)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(Ist.relative(item.createdAt), style: const TextStyle(fontSize: 11, color: ExaColors.neutral500)),
            ],
          ),
        ),
      ),
    );
  }
}
