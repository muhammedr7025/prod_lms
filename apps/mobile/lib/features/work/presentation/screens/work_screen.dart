import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/async.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/layout.dart';
import '../../../../core/widgets/typography.dart';
import '../../domain/entities/work.dart';
import '../providers/work_providers.dart';
import '../widgets/work_card.dart';

/// Student · Work — assignments with submit / resubmit and feedback.
class WorkScreen extends ConsumerWidget {
  const WorkScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final work = ref.watch(portalWorkProvider);
    return PortalPage(
      onRefresh: () => settle(ref.refresh(portalWorkProvider.future)),
      children: [
        ScreenHeader(kicker: work.value?.kicker, title: 'Work'),
        AsyncSection<PortalWork>(
          value: work,
          what: 'assignments',
          onRetry: () => ref.invalidate(portalWorkProvider),
          loading: const SkeletonList(count: 2, height: 160),
          builder: (d) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (d.items.isEmpty) const EmptyCard('No assignments yet — your teacher posts them here.'),
              for (final w in d.items) Padding(padding: const EdgeInsets.only(bottom: 12), child: WorkCard(key: ValueKey(w.id), item: w)),
              MetaText(d.footer, align: TextAlign.center),
            ],
          ),
        ),
      ],
    );
  }
}
