import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/routes.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/utils/async.dart';
import '../../../../core/widgets/blueprint_card.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/layout.dart';
import '../../../../core/widgets/typography.dart';
import '../../../announcements/presentation/providers/announcement_providers.dart';
import '../../../announcements/presentation/widgets/announcement_card.dart';
import '../../../fees/presentation/widgets/fee_card_view.dart';
import '../../../fees/presentation/widgets/pay_sheet.dart';
import '../providers/home_providers.dart';
import '../widgets/attendance_ring.dart';
import '../widgets/check_in_card.dart';
import '../widgets/stat_tile.dart';

/// Student · Home — fee card, attendance ring + next session, pending work,
/// upcoming exam, announcement, QR check-in.
class StudentHomeScreen extends ConsumerWidget {
  const StudentHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final home = ref.watch(portalHomeProvider);
    final data = home.value;
    final att = data?.attendance;

    return PortalPage(
      onRefresh: () async {
        ref.invalidate(announcementFeedProvider);
        await settle(ref.refresh(portalHomeProvider.future));
      },
      aside: const [AnnouncementCard(), CheckInCard()],
      children: [
        ScreenHeader(kicker: data?.student.kicker, title: data == null ? null : 'Hi, ${data.student.firstName}'),
        if (home.hasError && !home.hasValue)
          LoadError(what: 'your home screen', error: home.error!, onRetry: () => ref.invalidate(portalHomeProvider)),
        FeeCardView(fee: data?.fee, onPay: data?.pay == null ? null : () => showPaySheet(context, [data!.pay!])),
        if (att == null)
          const Skeleton(height: 112)
        else
          BlueprintCard(
            key: const Key('attendance-card'),
            child: Row(
              children: [
                AttendanceRing(pct: att.pct, low: att.low),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Kicker('Attendance', color: att.low ? ExaColors.ink : null),
                      Text(att.line, style: const TextStyle(fontSize: 14)),
                      MetaText(att.next ?? 'No upcoming sessions scheduled'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        TilePair(
          left: StatTile(
            key: const Key('pending-work'),
            kicker: 'Pending work',
            value: data == null ? null : '${data.pendingWork.count}',
            meta: data?.pendingWork.note,
            onTap: () => context.go(Routes.studentWork),
          ),
          right: StatTile(
            kicker: 'Upcoming exam',
            value: data == null ? null : (data.upcomingExam?.day ?? '—'),
            meta: data == null ? null : (data.upcomingExam?.label ?? 'none scheduled'),
          ),
        ),
      ],
    );
  }
}
