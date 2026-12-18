import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/widgets/blueprint_card.dart';
import '../../../../core/widgets/exa_button.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/typography.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../domain/entities/announcement.dart';
import '../providers/announcement_providers.dart';

/// Latest announcement (an unacknowledged "ack required" one first); marked
/// read when shown; Acknowledge when the sender asked for it.
class AnnouncementCard extends ConsumerStatefulWidget {
  const AnnouncementCard({super.key});

  @override
  ConsumerState<AnnouncementCard> createState() => _AnnouncementCardState();
}

class _AnnouncementCardState extends ConsumerState<AnnouncementCard> {
  final _marked = <String>{};
  var _acking = false;

  void _markRead(Announcement a, bool readOnly) {
    if (a.readAt != null || readOnly || _marked.contains(a.id)) return;
    _marked.add(a.id);
    ref.read(announcementsRepositoryProvider).markRead(a.id).then((_) => ref.invalidate(announcementFeedProvider), onError: (Object _) {});
  }

  Future<void> _ack(Announcement a) async {
    setState(() => _acking = true);
    try {
      await ref.read(announcementsRepositoryProvider).acknowledge(a.id);
      ref.invalidate(announcementFeedProvider);
      if (mounted) showToast(context, 'Acknowledged');
    } on ApiException catch (e) {
      if (mounted) showToast(context, e.message);
    } finally {
      if (mounted) setState(() => _acking = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final feed = ref.watch(announcementFeedProvider);
    final readOnly = ref.watch(currentUserProvider)?.readOnly ?? false;
    if (feed.hasError && !feed.hasValue) {
      return LoadError(what: 'announcements', error: feed.error!, onRetry: () => ref.invalidate(announcementFeedProvider));
    }
    if (!feed.hasValue) return const Skeleton(height: 96);
    final item = feed.requireValue.featured;
    if (item == null) {
      return const BlueprintCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [Kicker('Announcement'), Text('No announcements for your batch yet.', style: TextStyle(fontSize: 13, color: ExaColors.neutral600))],
        ),
      );
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _markRead(item, readOnly));
    return BlueprintCard(
      key: const Key('announcement-card'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Kicker('Announcement · ${item.kicker}')),
              MetaText(item.needsAck ? 'Please acknowledge' : 'Latest'),
            ],
          ),
          const SizedBox(height: 2),
          Text(item.title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          Text(item.body, style: const TextStyle(fontSize: 13, color: ExaColors.neutral700)),
          if (item.needsAck) ...[
            const SizedBox(height: 10),
            ExaButton.primary(label: 'Acknowledge', loading: _acking, onPressed: readOnly ? null : () => _ack(item)),
            if (readOnly) const MetaText('Read-only view — acknowledging is disabled.'),
          ] else if (item.ackRequired)
            const Padding(padding: EdgeInsets.only(top: 4), child: Text('Acknowledged', style: TextStyle(fontSize: 12, color: ExaColors.accent800))),
        ],
      ),
    );
  }
}
