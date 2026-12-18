import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/models/tag_variant.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/widgets/blueprint_card.dart';
import '../../../../core/widgets/exa_button.dart';
import '../../../../core/widgets/exa_tag.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/layout.dart';
import '../../../../core/widgets/typography.dart';
import '../../../marks/domain/entities/marks.dart';
import '../../domain/entities/online_test.dart';
import '../providers/tests_providers.dart';
import '../widgets/take_test_view.dart';

/// One online test: rules + Start, the attempt (timer, answers), or the result.
class TestScreen extends ConsumerWidget {
  const TestScreen({super.key, required this.testId});
  final String testId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final run = ref.watch(testRunProvider(testId));
    final s = run.value;

    if (s != null && s.inProgress) return TakeTestView(testId: testId, state: s);

    return Scaffold(
      appBar: AppBar(
        title: Text(s?.test.title ?? 'Test', overflow: TextOverflow.ellipsis),
        leading: BackButton(onPressed: () => context.canPop() ? context.pop() : context.go(Routes.studentTests)),
      ),
      body: SafeArea(
        top: false,
        child: PortalPage(
          onRefresh: () => ref.read(testRunProvider(testId).notifier).reload(),
          children: [
            AsyncSection<TestRunState>(
              value: run,
              what: 'this test',
              onRetry: () => ref.invalidate(testRunProvider(testId)),
              loading: const SkeletonList(count: 2, height: 140),
              builder: (state) => state.test.result != null
                  ? _ResultView(test: state.test, result: state.test.result!)
                  : _IntroView(testId: testId, state: state),
            ),
          ],
        ),
      ),
    );
  }
}

/// Before the attempt (or after, when results are not visible yet).
class _IntroView extends ConsumerWidget {
  const _IntroView({required this.testId, required this.state});
  final String testId;
  final TestRunState state;

  Future<void> _confirmStart(BuildContext context, WidgetRef ref) async {
    final t = state.test;
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Start the test?'),
        content: Text('The ${t.durationMin}-minute timer starts now and keeps running if you leave or close the app. You get one attempt.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Not yet')),
          FilledButton(key: const Key('confirm-start'), onPressed: () => Navigator.pop(c, true), child: const Text('Start now')),
        ],
      ),
    );
    if (ok == true) await ref.read(testRunProvider(testId).notifier).start();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = state.test;
    final canStart = (t.action == TestAction.start || t.action == TestAction.resume) && t.blockedReason == null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(children: [Expanded(child: Kicker(t.batchCode)), ExaTag(t.stateLabel, variant: t.tagVariant)]),
        const SizedBox(height: 4),
        Semantics(header: true, child: Text(t.title, style: Theme.of(context).textTheme.headlineMedium)),
        const SizedBox(height: 4),
        MetaText(t.line),
        MetaText(t.windowLabel),
        const SizedBox(height: 12),
        if (t.pendingNote != null) ...[
          BlueprintCard(tone: CardTone.tint, child: IssueLine(t.pendingNote!, kind: IssueKind.ok)),
          const SizedBox(height: 12),
        ],
        if (t.instructions != null && t.instructions!.isNotEmpty) ...[
          BlueprintCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [const Kicker('Instructions'), const SizedBox(height: 2), Text(t.instructions!)],
            ),
          ),
          const SizedBox(height: 12),
        ],
        if (t.rules.isNotEmpty && t.pendingNote == null)
          BlueprintCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Kicker('Rules'),
                const SizedBox(height: 4),
                for (final r in t.rules)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(padding: EdgeInsets.only(top: 7, right: 8), child: SizedBox(width: 5, height: 5, child: ColoredBox(color: ExaColors.accent))),
                        Expanded(child: Text(r, style: const TextStyle(fontSize: 13))),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        const SizedBox(height: 14),
        if (t.blockedReason != null) ...[IssueLine(t.blockedReason!), const SizedBox(height: 10)],
        if (state.error != null) ...[IssueLine(state.error!), const SizedBox(height: 10)],
        if (t.action == TestAction.start || t.action == TestAction.resume)
          ExaButton.primary(
            key: const Key('start-test'),
            label: t.action == TestAction.resume ? 'Resume test' : 'Start test',
            loading: state.busy,
            expand: true,
            onPressed: canStart ? () => _confirmStart(context, ref) : null,
          ),
      ],
    );
  }
}

class _ResultView extends StatelessWidget {
  const _ResultView({required this.test, required this.result});
  final StudentTest test;
  final TestResult result;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Kicker('${test.batchCode} · result'),
        Semantics(header: true, child: Text(test.title, style: Theme.of(context).textTheme.headlineMedium)),
        const SizedBox(height: 12),
        BlueprintCard(
          key: const Key('test-result'),
          tone: CardTone.accent,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Kicker('Score'),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  StatValue('${formatMark(result.score)} / ${result.max}', size: 36),
                  const SizedBox(width: 10),
                  Padding(padding: const EdgeInsets.only(bottom: 4), child: Text('${result.pct}%', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600))),
                ],
              ),
              const SizedBox(height: 6),
              ExaBar(percent: result.pct, height: 6),
              const SizedBox(height: 8),
              MetaText(result.line),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(child: _Count(label: 'Correct', value: result.correct)),
            const SizedBox(width: 8),
            Expanded(child: _Count(label: 'Wrong', value: result.wrong)),
            const SizedBox(width: 8),
            Expanded(child: _Count(label: 'Unanswered', value: result.unanswered)),
          ],
        ),
        const SizedBox(height: 14),
        if (result.review == null)
          BlueprintCard(tone: CardTone.dashed, child: MetaText(result.reviewNote ?? 'Correct answers appear after the test closes.'))
        else ...[
          const Kicker('Review'),
          const SizedBox(height: 6),
          for (final q in result.review!) Padding(padding: const EdgeInsets.only(bottom: 10), child: _ReviewCard(item: q)),
        ],
      ],
    );
  }
}

class _Count extends StatelessWidget {
  const _Count({required this.label, required this.value});
  final String label;
  final int value;

  @override
  Widget build(BuildContext context) => BlueprintCard(
        corners: false,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Kicker(label), StatValue('$value', size: 24)]),
      );
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({required this.item});
  final ReviewItem item;

  @override
  Widget build(BuildContext context) {
    final (String tag, TagVariant variant) = switch (item.outcome) {
      ReviewOutcome.correct => ('Correct', TagVariant.accent),
      ReviewOutcome.wrong => ('Wrong', TagVariant.ink),
      ReviewOutcome.unanswered => ('Unanswered', TagVariant.neutral),
    };
    return BlueprintCard(
      tone: item.outcome == ReviewOutcome.wrong ? CardTone.ink : CardTone.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(children: [Expanded(child: Kicker('Q${item.n} · ${item.marks} mark${item.marks == 1 ? '' : 's'}')), ExaTag(tag, variant: variant)]),
          const SizedBox(height: 4),
          Text(item.prompt, style: const TextStyle(fontWeight: FontWeight.w500)),
          const SizedBox(height: 8),
          for (final o in item.options)
            Container(
              margin: const EdgeInsets.only(bottom: 4),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: o.correct ? ExaColors.accent100 : null,
                border: Border.all(color: o.chosen ? (o.correct ? ExaColors.accent : ExaColors.ink) : ExaColors.divider),
              ),
              child: Row(
                children: [
                  Text('${o.label}.', style: const TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(width: 8),
                  Expanded(child: Text(o.text)),
                  if (o.correct) const Icon(Icons.check, size: 18, color: ExaColors.accent700, semanticLabel: 'Correct answer'),
                  if (o.chosen && !o.correct) const Icon(Icons.close, size: 18, color: ExaColors.ink, semanticLabel: 'Your answer'),
                  if (o.chosen && o.correct) const Padding(padding: EdgeInsets.only(left: 4), child: MetaText('your answer')),
                ],
              ),
            ),
          if (item.explanation != null && item.explanation!.isNotEmpty) ...[const SizedBox(height: 4), MetaText(item.explanation!)],
        ],
      ),
    );
  }
}
