import 'dart:async';

import 'package:exatech_portal/core/network/api_exception.dart';
import 'package:exatech_portal/features/tests/domain/entities/online_test.dart';
import 'package:exatech_portal/features/tests/domain/tests_repository.dart';
import 'package:exatech_portal/features/tests/presentation/providers/tests_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fixtures.dart';

const _id = '01a287e4-e9d3-76fb-bfbb-26754a04debc';

StudentTest _open() => StudentTest.fromJson(fixture('portal_test_open'));

StudentTest _inProgress({Map<String, int> answers = const {}}) {
  final now = DateTime.now().toUtc();
  return StudentTest.fromJson({
    ...fixture('portal_test_open'),
    'state': 'in_progress',
    'action': 'resume',
    'attempt': {
      'startedAt': now.toIso8601String(),
      'deadlineAt': now.add(const Duration(minutes: 15)).toIso8601String(),
      'serverNow': now.toIso8601String(),
      'questions': [
        for (final q in ['q1', 'q2'])
          {
            'id': q,
            'n': q == 'q1' ? 1 : 2,
            'prompt': 'Question $q',
            'marks': 1,
            'options': [
              {'key': 0, 'label': 'A', 'text': 'First'},
              {'key': 1, 'label': 'B', 'text': 'Second'},
            ],
          },
      ],
      'answers': answers,
    },
  });
}

StudentTest _submitted() => StudentTest.fromJson(fixture('portal_test_result'));

/// Answers are held until the test releases them, to simulate a slow network.
class _FakeTests implements TestsRepository {
  StudentTest current = _open();
  final calls = <String>[];
  final pending = <Completer<void>>[];
  bool holdAnswers = false;
  ApiException? answerError;

  @override
  Future<StudentTest> get(String testId) async {
    calls.add('get');
    return current;
  }

  @override
  Future<StudentTest> start(String testId) async {
    calls.add('start');
    return current = _inProgress();
  }

  @override
  Future<AnswerSaved> answer(String testId, {required String questionId, required int? option}) async {
    calls.add('answer $questionId=$option');
    if (holdAnswers) {
      final c = Completer<void>();
      pending.add(c);
      await c.future;
    }
    if (answerError != null) throw answerError!;
    return AnswerSaved(answered: 1, savedAt: DateTime.now());
  }

  @override
  Future<StudentTest> submit(String testId) async {
    calls.add('submit');
    return current = _submitted();
  }

  @override
  Future<TestsList> list() async => TestsList.fromJson(fixture('portal_tests'));
}

void main() {
  late _FakeTests repo;
  late ProviderContainer c;
  late ProviderSubscription<AsyncValue<TestRunState>> sub;

  setUp(() async {
    repo = _FakeTests();
    c = ProviderContainer(overrides: [testsRepositoryProvider.overrideWithValue(repo)]);
    sub = c.listen(testRunProvider(_id), (_, _) {});
    await c.read(testRunProvider(_id).future);
  });

  tearDown(() {
    sub.close();
    c.dispose();
  });

  TestRun run() => c.read(testRunProvider(_id).notifier);
  TestRunState state() => c.read(testRunProvider(_id)).requireValue;

  test('start opens the attempt with a server-synced clock', () async {
    expect(state().inProgress, isFalse);
    await run().start();
    expect(state().inProgress, isTrue);
    expect(state().clock!.remaining(DateTime.now()).inMinutes, inInclusiveRange(14, 15));
    expect(state().unansweredCount, 2);
  });

  test('rapid taps: the last choice is the one saved', () async {
    await run().start();
    repo.holdAnswers = true;
    final first = run().answer('q1', 0);
    await pumpEventQueue();
    unawaited(run().answer('q1', 1)); // tapped B while A was still saving
    expect(state().answers['q1'], 1, reason: 'the screen shows the latest tap at once');
    expect(state().saving, contains('q1'));

    repo.pending.removeAt(0).complete();
    await pumpEventQueue();
    repo.pending.removeAt(0).complete();
    await first;

    expect(repo.calls.where((x) => x.startsWith('answer')), ['answer q1=0', 'answer q1=1']);
    expect(state().saving, isEmpty);
    expect(state().answeredCount, 1);
  });

  test('a failed save is shown and can be retried', () async {
    await run().start();
    repo.answerError = const ApiException(code: 'NETWORK', message: 'Could not reach Exatech');
    await run().answer('q2', 1);
    expect(state().failed['q2'], 'Could not reach Exatech');
    repo.answerError = null;
    await run().retry('q2');
    expect(state().failed, isEmpty);
    expect(state().answers['q2'], 1);
  });

  test('TIME_UP from the server reloads to the submitted result', () async {
    await run().start();
    repo
      ..answerError = const ApiException(code: 'TIME_UP', message: 'Time is up', status: 409)
      ..current = _submitted();
    await run().answer('q1', 0);
    expect(repo.calls.last, 'get');
    expect(state().test.result, isNotNull);
    expect(state().inProgress, isFalse);
  });

  test('submit waits for in-flight saves, then shows the result', () async {
    await run().start();
    repo.holdAnswers = true;
    unawaited(run().answer('q1', 1));
    await pumpEventQueue();
    final submitting = run().submit();
    await pumpEventQueue();
    expect(repo.calls.contains('submit'), isFalse, reason: 'the last tap must land first');
    repo.pending.removeAt(0).complete();
    await submitting;
    expect(repo.calls.sublist(repo.calls.length - 2), ['answer q1=1', 'submit']);
    expect(state().test.result!.score, 2.5);
  });
}
