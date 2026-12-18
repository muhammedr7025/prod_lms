import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/routes.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/utils/async.dart';
import '../../../../core/widgets/blueprint_card.dart';
import '../../../../core/widgets/exa_button.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/layout.dart';
import '../../../../core/widgets/typography.dart';
import '../../../children/presentation/providers/children_providers.dart';
import '../../../children/presentation/widgets/child_switcher.dart';
import '../../../fees/presentation/widgets/fee_card_view.dart';
import '../../../fees/presentation/widgets/pay_sheet.dart';
import '../../domain/entities/portal_home.dart';
import '../providers/home_providers.dart';
import '../widgets/parent_requests.dart';
import '../widgets/stat_tile.dart';

/// Parent · Home — per child: fees, attendance, latest marks, today, message teacher, PTM.
class ParentHomeScreen extends ConsumerWidget {
  const ParentHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final home = ref.watch(portalHomeProvider);
    final child = ref.watch(activeChildProvider).value;
    final data = home.isReloading ? null : home.value;
    final att = data?.attendance;
    final absent = data?.today.tone == TodayTone.absent;

    return PortalPage(
      onRefresh: () async {
        ref.invalidate(portalChildrenProvider);
        await settle(ref.refresh(portalHomeProvider.future));
      },
      children: [
        const ChildSwitcher(),
        ScreenHeader(
          kicker: data?.student.batchLong ?? child?.batchLong,
          title: data?.student.name ?? child?.name,
          titleKey: const Key('child-name'),
        ),
        if (home.hasError && !home.isLoading)
          LoadError(what: child?.firstName ?? 'this child', error: home.error!, onRetry: () => ref.invalidate(portalHomeProvider)),
        FeeCardView(fee: data?.fee, onPay: data?.pay == null ? null : () => showPaySheet(context, [data!.pay!])),
        TilePair(
          left: StatTile(
            key: const Key('attendance-tile'),
            kicker: 'Attendance',
            value: att == null ? null : '${att.pct}%',
            meta: att?.note,
            attention: att?.low ?? false,
            onTap: () => context.go(Routes.parentAttendance),
          ),
          right: StatTile(
            kicker: 'Latest marks',
            value: data == null ? null : (data.latestMarks?.score ?? '—'),
            meta: data == null ? null : (data.latestMarks?.label ?? 'none published yet'),
            onTap: () => context.go(Routes.parentMarks),
          ),
        ),
        BlueprintCard(
          key: const Key('today-card'),
          tone: absent ? CardTone.ink : CardTone.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Kicker('Today', color: absent ? ExaColors.ink : null),
              if (data == null) const Skeleton(height: 16, width: 190) else Text(data.today.title, style: const TextStyle(fontWeight: FontWeight.w500)),
              if (data != null) MetaText(data.today.sub),
            ],
          ),
        ),
        Row(
          children: [
            Expanded(child: ExaButton(label: 'Message class teacher', onPressed: data == null ? null : () => showMessageTeacherSheet(context, data))),
            const SizedBox(width: 8),
            Expanded(child: ExaButton(label: 'Request PTM slot', onPressed: data == null ? null : () => showPtmSheet(context, data))),
          ],
        ),
      ],
    );
  }
}
