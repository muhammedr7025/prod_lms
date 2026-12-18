import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/tokens.dart';
import '../../../../core/utils/async.dart';
import '../../../../core/widgets/blueprint_card.dart';
import '../../../../core/widgets/exa_tag.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/layout.dart';
import '../../../../core/widgets/typography.dart';
import '../../../children/presentation/widgets/child_switcher.dart';
import '../../domain/entities/attendance.dart';
import '../providers/attendance_providers.dart';

/// Parent · Attendance — % with threshold bar (ink below threshold) and history.
class AttendanceScreen extends ConsumerWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final att = ref.watch(portalAttendanceProvider);
    final data = att.isReloading ? null : att.value;
    return PortalPage(
      onRefresh: () => settle(ref.refresh(portalAttendanceProvider.future)),
      children: [
        const ChildSwitcher(),
        ScreenHeader(kicker: data?.kicker, title: data == null ? null : 'Attendance · ${data.pct}%'),
        if (data != null)
          Column(
            key: const Key('attendance-bar'),
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ExaBar(percent: data.pct, height: 8, ink: data.low),
              if (data.low)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text('Below the ${data.threshold}% threshold', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: ExaColors.ink)),
                ),
            ],
          ),
        AsyncSection<PortalAttendance>(
          value: att,
          what: 'attendance',
          onRetry: () => ref.invalidate(portalAttendanceProvider),
          loading: const Skeleton(height: 280),
          builder: (d) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              BlueprintCard(
                padding: EdgeInsets.zero,
                child: d.history.isEmpty
                    ? const Padding(padding: EdgeInsets.all(20), child: MetaText('No sessions marked yet.', align: TextAlign.center))
                    : Column(
                        children: [
                          for (var i = 0; i < d.history.length; i++)
                            Container(
                              constraints: const BoxConstraints(minHeight: 52),
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              decoration: i == d.history.length - 1 ? null : const BoxDecoration(border: Border(bottom: BorderSide(color: ExaColors.divider))),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [Text(d.history[i].dateLabel, style: const TextStyle(fontWeight: FontWeight.w500)), MetaText(d.history[i].topic)],
                                    ),
                                  ),
                                  ExaTag(d.history[i].label, variant: d.history[i].tagVariant),
                                ],
                              ),
                            ),
                        ],
                      ),
              ),
              const SizedBox(height: 8),
              MetaText(d.footer, align: TextAlign.center),
            ],
          ),
        ),
      ],
    );
  }
}
