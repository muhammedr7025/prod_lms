import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/routes.dart';
import '../../../../core/utils/async.dart';
import '../../../../core/widgets/blueprint_card.dart';
import '../../../../core/widgets/exa_button.dart';
import '../../../../core/widgets/exa_tag.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/layout.dart';
import '../../../../core/widgets/typography.dart';
import '../../domain/entities/online_test.dart';
import '../providers/tests_providers.dart';

/// Student · Tests — online MCQ tests for the batch.
class TestsListScreen extends ConsumerWidget {
  const TestsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tests = ref.watch(testsListProvider);
    final data = tests.value;
    return PortalPage(
      onRefresh: () => settle(ref.refresh(testsListProvider.future)),
      children: [
        ScreenHeader(kicker: data?.kicker, title: 'Tests'),
        AsyncSection<TestsList>(
          value: tests,
          what: 'tests',
          onRetry: () => ref.invalidate(testsListProvider),
          builder: (d) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (d.items.isEmpty) const EmptyCard('No online tests yet — your teacher publishes them here.'),
              for (final t in d.items) Padding(padding: const EdgeInsets.only(bottom: 10), child: TestCardView(card: t)),
              if (d.footer.isNotEmpty) MetaText(d.footer, align: TextAlign.center),
            ],
          ),
        ),
      ],
    );
  }
}

class TestCardView extends StatelessWidget {
  const TestCardView({super.key, required this.card});
  final StudentTestCard card;

  String? get _actionLabel => switch (card.action) {
        TestAction.start => 'Start',
        TestAction.resume => 'Resume',
        TestAction.view => 'View',
        null => null,
      };

  @override
  Widget build(BuildContext context) {
    void open() => context.push(Routes.studentTest(card.id));
    final live = card.state == StudentTestState.open || card.state == StudentTestState.inProgress;
    return BlueprintCard(
      key: Key('test-${card.id}'),
      tone: card.state == StudentTestState.inProgress ? CardTone.accent : CardTone.white,
      onTap: open,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Kicker(card.batchCode)),
              ExaTag(card.stateLabel, variant: card.tagVariant),
            ],
          ),
          const SizedBox(height: 2),
          CardTitle(card.title),
          MetaText(card.line),
          MetaText(card.windowLabel),
          if (card.resultLabel != null) ...[
            const SizedBox(height: 4),
            Text(card.resultLabel!, style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
          if (_actionLabel != null && live) ...[
            const SizedBox(height: 10),
            ExaButton.primary(label: _actionLabel!, onPressed: open),
          ],
        ],
      ),
    );
  }
}
