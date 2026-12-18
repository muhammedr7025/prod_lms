import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/tokens.dart';
import '../../../../core/utils/async.dart';
import '../../../../core/widgets/blueprint_card.dart';
import '../../../../core/widgets/exa_button.dart';
import '../../../../core/widgets/exa_tag.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/layout.dart';
import '../../../../core/widgets/typography.dart';
import '../../domain/entities/timetable.dart';
import '../providers/timetable_providers.dart';

/// Student · Timetable — one card per day of the week, previous/next week.
class TimetableScreen extends ConsumerStatefulWidget {
  const TimetableScreen({super.key});

  @override
  ConsumerState<TimetableScreen> createState() => _TimetableScreenState();
}

class _TimetableScreenState extends ConsumerState<TimetableScreen> {
  /// `null` = the current week.
  String? _week;

  @override
  Widget build(BuildContext context) {
    final provider = portalTimetableProvider(week: _week);
    final tt = ref.watch(provider);
    final data = tt.value;
    return PortalPage(
      onRefresh: () => settle(ref.refresh(provider.future)),
      children: [
        ScreenHeader(kicker: data?.kicker, title: 'Timetable'),
        Row(
          children: [
            Expanded(child: ExaButton(label: 'Previous', icon: Icons.chevron_left, onPressed: data == null ? null : () => setState(() => _week = data.prev))),
            const SizedBox(width: 6),
            Expanded(child: ExaButton(label: 'This week', onPressed: data == null || data.isCurrent ? null : () => setState(() => _week = null))),
            const SizedBox(width: 6),
            Expanded(child: ExaButton(label: 'Next', icon: Icons.chevron_right, onPressed: data == null ? null : () => setState(() => _week = data.next))),
          ],
        ),
        AsyncSection<PortalTimetable>(
          value: tt,
          what: 'the timetable',
          onRetry: () => ref.invalidate(provider),
          loading: const SkeletonList(count: 5, height: 74),
          builder: (d) => Column(
            children: [for (final day in d.days) Padding(padding: const EdgeInsets.only(bottom: 10), child: _DayCard(day: day))],
          ),
        ),
      ],
    );
  }
}

class _DayCard extends StatelessWidget {
  const _DayCard({required this.day});
  final TimetableDay day;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: day.past ? 0.6 : 1,
      child: BlueprintCard(
        tone: day.today ? CardTone.accent : CardTone.white,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(child: Kicker('${day.label}${day.today ? ' · today' : ''}')),
                if (day.items.isEmpty) const MetaText('No class'),
              ],
            ),
            for (var i = 0; i < day.items.length; i++)
              Container(
                margin: EdgeInsets.only(top: i == 0 ? 2 : 6),
                padding: EdgeInsets.only(top: i == 0 ? 0 : 6),
                decoration: i == 0 ? null : const BoxDecoration(border: Border(top: BorderSide(color: ExaColors.divider))),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [Text(day.items[i].title, style: const TextStyle(fontWeight: FontWeight.w500)), MetaText(day.items[i].sub)],
                      ),
                    ),
                    const SizedBox(width: 8),
                    ExaTag(day.items[i].tag, variant: day.items[i].tagVariant),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
