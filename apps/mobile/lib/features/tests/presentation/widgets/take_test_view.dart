import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/routes.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/utils/ist.dart';
import '../../../../core/widgets/blueprint_card.dart';
import '../../../../core/widgets/exa_button.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/typography.dart';
import '../../domain/entities/online_test.dart';
import '../providers/tests_providers.dart';

/// The attempt: server-synced countdown, question palette, one card per
/// question (answers save on tap), submit with an unanswered warning, and an
/// automatic submit at 0:00.
class TakeTestView extends ConsumerStatefulWidget {
  const TakeTestView({super.key, required this.testId, required this.state});
  final String testId;
  final TestRunState state;

  @override
  ConsumerState<TakeTestView> createState() => _TakeTestViewState();
}

class _TakeTestViewState extends ConsumerState<TakeTestView> with WidgetsBindingObserver {
  Timer? _ticker;
  var _remaining = Duration.zero;
  var _autoSubmitted = false;
  final _keys = <String, GlobalKey>{};

  TestRun get _run => ref.read(testRunProvider(widget.testId).notifier);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _tick();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _ticker?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Back from the background: re-sync with the server (it may have closed the attempt).
    if (state == AppLifecycleState.resumed) unawaited(_run.reload());
  }

  void _tick() {
    final clock = widget.state.clock;
    if (clock == null) return;
    final left = clock.remaining(DateTime.now());
    if (mounted) setState(() => _remaining = left);
    if (left == Duration.zero && !_autoSubmitted) {
      _autoSubmitted = true;
      unawaited(_run.submit(auto: true));
    }
  }

  Future<void> _confirmSubmit() async {
    final s = widget.state;
    final unanswered = s.unansweredCount;
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Submit your answers?'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('You answered ${s.answeredCount} of ${s.questionCount}. You cannot change answers after submitting.'),
            if (unanswered > 0) ...[
              const SizedBox(height: 10),
              IssueLine('$unanswered question${unanswered == 1 ? ' is' : 's are'} unanswered', kind: IssueKind.needed),
            ],
            if (s.failed.isNotEmpty) ...[
              const SizedBox(height: 6),
              IssueLine('${s.failed.length} answer${s.failed.length == 1 ? ' was' : 's were'} not saved — retry before submitting'),
            ],
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Keep answering')),
          FilledButton(key: const Key('confirm-submit'), onPressed: () => Navigator.pop(c, true), child: const Text('Submit')),
        ],
      ),
    );
    if (ok == true) await _run.submit();
  }

  Future<bool> _confirmLeave() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Leave the test?'),
        content: const Text('The timer keeps running. Your saved answers are kept and are submitted automatically when time runs out.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Stay')),
          FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Leave')),
        ],
      ),
    );
    return ok ?? false;
  }

  void _jumpTo(String questionId) {
    final ctx = _keys[questionId]?.currentContext;
    if (ctx != null) unawaited(Scrollable.ensureVisible(ctx, duration: const Duration(milliseconds: 250), alignment: 0.05));
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.state;
    final attempt = s.attempt!;
    final low = _remaining <= const Duration(minutes: 1);
    final width = MediaQuery.sizeOf(context).width;
    final side = width > 760 ? (width - 720) / 2 : 16.0;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final router = GoRouter.of(context);
        if (!await _confirmLeave() || !mounted) return;
        router.canPop() ? router.pop() : router.go(Routes.studentTests);
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(s.test.title, overflow: TextOverflow.ellipsis),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Semantics(
                liveRegion: low,
                label: 'Time left ${Ist.formatCountdown(_remaining)}',
                excludeSemantics: true,
                child: Container(
                  key: const Key('countdown'),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  color: low ? ExaColors.ink : ExaColors.accent100,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.timer_outlined, size: 16, color: low ? Colors.white : ExaColors.accent800),
                      const SizedBox(width: 4),
                      Text(
                        Ist.formatCountdown(_remaining),
                        style: TextStyle(
                          fontFamily: ExaFonts.heading,
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                          color: low ? Colors.white : ExaColors.accent900,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            _StatusStrip(state: s, onJump: _jumpTo, side: side),
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(side, 12, side, 24),
                children: [
                  if (s.error != null) ...[IssueLine(s.error!), const SizedBox(height: 10)],
                  for (final q in attempt.questions)
                    Padding(
                      key: _keys.putIfAbsent(q.id, GlobalKey.new),
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _QuestionCard(
                        question: q,
                        selected: s.answers[q.id],
                        saving: s.saving.contains(q.id),
                        failed: s.failed[q.id],
                        enabled: !s.busy,
                        onPick: (option) => _run.answer(q.id, option),
                        onRetry: () => _run.retry(q.id),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: DecoratedBox(
          decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: ExaColors.divider))),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(side, 10, side, 10),
              child: Row(
                children: [
                  Expanded(child: MetaText('${s.answeredCount} of ${s.questionCount} answered', color: ExaColors.ink)),
                  ExaButton.primary(key: const Key('submit-test'), label: 'Submit', loading: s.busy, onPressed: _confirmSubmit),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Save state + question palette (tap a number to jump to it).
class _StatusStrip extends StatelessWidget {
  const _StatusStrip({required this.state, required this.onJump, required this.side});
  final TestRunState state;
  final ValueChanged<String> onJump;
  final double side;

  @override
  Widget build(BuildContext context) {
    final saveText = state.failed.isNotEmpty
        ? '${state.failed.length} not saved — tap Retry'
        : state.saving.isNotEmpty
            ? 'Saving…'
            : state.lastSavedAt != null
                ? 'All answers saved · ${Ist.formatTime(state.lastSavedAt!)}'
                : 'Answers save as you tap';
    final questions = state.attempt!.questions;
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(color: ExaColors.surface, border: Border(bottom: BorderSide(color: ExaColors.divider))),
      padding: EdgeInsets.fromLTRB(side, 8, side, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(liveRegion: true, child: MetaText(saveText, color: state.failed.isNotEmpty ? ExaColors.ink : null, weight: state.failed.isNotEmpty ? FontWeight.w600 : null)),
          const SizedBox(height: 6),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: questions.length,
              separatorBuilder: (_, _) => const SizedBox(width: 6),
              itemBuilder: (_, i) {
                final q = questions[i];
                final answered = state.answers.containsKey(q.id);
                final failed = state.failed.containsKey(q.id);
                return Semantics(
                  button: true,
                  label: 'Question ${q.n}, ${answered ? 'answered' : 'not answered'}',
                  excludeSemantics: true,
                  child: InkWell(
                    onTap: () => onJump(q.id),
                    child: Container(
                      width: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: failed ? ExaColors.ink : (answered ? ExaColors.accent : Colors.white),
                        border: Border.all(color: answered || failed ? Colors.transparent : ExaColors.divider),
                      ),
                      child: Text('${q.n}', style: TextStyle(fontWeight: FontWeight.w600, color: answered || failed ? Colors.white : ExaColors.ink)),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _QuestionCard extends StatelessWidget {
  const _QuestionCard({
    required this.question,
    required this.selected,
    required this.saving,
    required this.failed,
    required this.enabled,
    required this.onPick,
    required this.onRetry,
  });

  final TestQuestion question;
  final int? selected;
  final bool saving;
  final String? failed;
  final bool enabled;
  final ValueChanged<int?> onPick;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final q = question;
    return BlueprintCard(
      key: Key('question-${q.n}'),
      tone: failed != null ? CardTone.ink : CardTone.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Kicker('Question ${q.n} · ${q.marks} mark${q.marks == 1 ? '' : 's'}')),
              if (saving) const SizedBox.square(dimension: 14, child: CircularProgressIndicator(strokeWidth: 2)),
            ],
          ),
          const SizedBox(height: 4),
          Text(q.prompt, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
          const SizedBox(height: 10),
          for (final o in q.options)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: _OptionTile(option: o, selected: selected == o.key, enabled: enabled, onTap: () => onPick(o.key)),
            ),
          if (selected != null)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(onPressed: enabled ? () => onPick(null) : null, child: const Text('Clear answer')),
            ),
          if (failed != null) ...[
            IssueLine('Not saved: $failed'),
            Align(alignment: Alignment.centerLeft, child: TextButton(onPressed: onRetry, child: const Text('Retry'))),
          ],
        ],
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({required this.option, required this.selected, required this.enabled, required this.onTap});
  final TestOption option;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: selected,
      button: true,
      label: 'Option ${option.label}: ${option.text}',
      excludeSemantics: true,
      child: InkWell(
        onTap: enabled ? onTap : null,
        child: Container(
          constraints: const BoxConstraints(minHeight: ExaSpace.touch),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
            color: selected ? ExaColors.accent100 : Colors.white,
            border: Border.all(color: selected ? ExaColors.accent : ExaColors.divider, width: selected ? 1.5 : 1),
          ),
          child: Row(
            children: [
              Container(
                width: 26,
                height: 26,
                alignment: Alignment.center,
                color: selected ? ExaColors.accent : ExaColors.neutral100,
                child: Text(option.label, style: TextStyle(fontWeight: FontWeight.w600, color: selected ? Colors.white : ExaColors.ink)),
              ),
              const SizedBox(width: 10),
              Expanded(child: Text(option.text)),
            ],
          ),
        ),
      ),
    );
  }
}
