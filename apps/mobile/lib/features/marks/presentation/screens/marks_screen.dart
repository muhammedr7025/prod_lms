import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/providers/core_providers.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/utils/async.dart';
import '../../../../core/widgets/blueprint_card.dart';
import '../../../../core/widgets/exa_button.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/layout.dart';
import '../../../../core/widgets/typography.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../children/presentation/widgets/child_switcher.dart';
import '../../domain/entities/marks.dart';
import '../providers/marks_providers.dart';

/// Student · Marks and Parent · Marks: published exams only, trend, report card.
class MarksScreen extends ConsumerWidget {
  const MarksScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isParent = ref.watch(currentUserProvider)?.isParent ?? false;
    final marks = ref.watch(portalMarksProvider);
    final data = marks.isReloading ? null : marks.value;
    return PortalPage(
      onRefresh: () => settle(ref.refresh(portalMarksProvider.future)),
      aside: [if (data != null) _TrendCard(data: data)],
      children: [
        if (isParent) const ChildSwitcher(),
        ScreenHeader(kicker: data?.kicker, title: 'Marks'),
        AsyncSection<PortalMarks>(
          value: marks,
          what: 'marks',
          onRetry: () => ref.invalidate(portalMarksProvider),
          loading: const SkeletonList(count: 2, height: 112),
          builder: (d) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (d.items.isEmpty)
                const EmptyCard('No published marks yet. Marks appear here once the Branch Administrator publishes them — drafts are never shown.'),
              for (final m in d.items) Padding(padding: const EdgeInsets.only(bottom: 10), child: _MarkCard(item: m)),
            ],
          ),
        ),
      ],
    );
  }
}

class _MarkCard extends StatelessWidget {
  const _MarkCard({required this.item});
  final MarkItem item;

  @override
  Widget build(BuildContext context) {
    return BlueprintCard(
      key: Key('mark-${item.examId}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Kicker(item.when), CardTitle(item.name)])),
              Text.rich(
                TextSpan(children: [
                  TextSpan(text: formatMark(item.score), style: const TextStyle(fontFamily: ExaFonts.heading, fontWeight: FontWeight.w600, fontSize: 28)),
                  TextSpan(text: ' / ${formatMark(item.max)}', style: const TextStyle(fontSize: 14, color: ExaColors.neutral600)),
                ]),
                semanticsLabel: '${formatMark(item.score)} out of ${formatMark(item.max)}, grade ${item.grade}',
              ),
            ],
          ),
          const SizedBox(height: 8),
          ExaBar(percent: item.pct, height: 6),
          const SizedBox(height: 6),
          MetaText(item.meta),
          if (item.components.length > 1)
            MetaText(item.components.map((c) => '${c.name} ${c.score == null ? '—' : formatMark(c.score!)} / ${formatMark(c.max)}').join(' · ')),
        ],
      ),
    );
  }
}

class _TrendCard extends ConsumerWidget {
  const _TrendCard({required this.data});
  final PortalMarks data;

  static const _shades = [ExaColors.accent300, ExaColors.accent400, ExaColors.accent500, ExaColors.accent];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trend = data.trend;
    final next = data.nextExam;
    final slots = math.max(4, trend.length + (next != null ? 1 : 0));
    return BlueprintCard(
      key: const Key('trend-card'),
      tone: CardTone.line,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Kicker('Trend'),
          const SizedBox(height: 6),
          if (trend.isEmpty)
            const Text('Your trend builds up as exams are published.', style: TextStyle(fontSize: 13, color: ExaColors.neutral600))
          else
            Semantics(
              label: 'Trend: ${trend.map((t) => '${t.label} ${t.pct}%').join(', ')}',
              excludeSemantics: true,
              child: Column(
                children: [
                  SizedBox(
                    height: 60,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        for (var i = 0; i < slots; i++) ...[
                          if (i > 0) const SizedBox(width: 6),
                          Expanded(
                            child: i < trend.length
                                ? FractionallySizedBox(
                                    heightFactor: math.max(4, trend[i].pct) / 100,
                                    alignment: Alignment.bottomCenter,
                                    child: ColoredBox(color: _shades[math.max(0, _shades.length - trend.length + i).clamp(0, _shades.length - 1)]),
                                  )
                                : (i == trend.length && next != null)
                                    ? const Align(alignment: Alignment.bottomCenter, child: Divider(color: ExaColors.neutral500))
                                    : const SizedBox.shrink(),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (var i = 0; i < slots; i++) ...[
                        if (i > 0) const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            i < trend.length
                                ? '${trend[i].label}\n${trend[i].pct}%'
                                : (i == trend.length && next != null)
                                    ? '${next.split(' · ').first}\n${next.split(' · ').length > 1 ? next.split(' · ')[1] : 'next'}'
                                    : '',
                            textAlign: TextAlign.center,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 10, height: 1.25, color: ExaColors.neutral600),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          const SizedBox(height: 6),
          MetaText(data.note),
          if (data.reportCardUrl != null) ...[
            const SizedBox(height: 8),
            ExaButton(
              key: const Key('report-card'),
              label: 'Report card (PDF)',
              icon: Icons.download_outlined,
              onPressed: () async {
                try {
                  await ref.read(documentOpenerProvider).openPdf(data.reportCardUrl!, fileName: 'report-card.pdf');
                } on ApiException catch (e) {
                  if (context.mounted) showToast(context, e.message);
                }
              },
            ),
          ],
        ],
      ),
    );
  }
}
