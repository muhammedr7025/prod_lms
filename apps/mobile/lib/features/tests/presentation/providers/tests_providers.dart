import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/providers/core_providers.dart';
import '../../data/tests_remote_data_source.dart';
import '../../data/tests_repository_impl.dart';
import '../../domain/entities/online_test.dart';
import '../../domain/test_clock.dart';
import '../../domain/tests_repository.dart';

part 'tests_providers.g.dart';

@Riverpod(keepAlive: true)
TestsRepository testsRepository(Ref ref) => TestsRepositoryImpl(TestsRemoteDataSource(ref.watch(apiClientProvider)));

@riverpod
Future<TestsList> testsList(Ref ref) => ref.watch(testsRepositoryProvider).list();

/// State of one test screen: the server's view plus local answer bookkeeping.
@immutable
class TestRunState {
  const TestRunState({
    required this.test,
    this.clock,
    this.answers = const {},
    this.saving = const {},
    this.failed = const {},
    this.lastSavedAt,
    this.busy = false,
    this.error,
  });

  factory TestRunState.fromTest(StudentTest test, {required DateTime receivedAt}) {
    final a = test.attempt;
    return TestRunState(
      test: test,
      clock: a == null ? null : TestClock(deadlineAt: a.deadlineAt, serverNow: a.serverNow, receivedAt: receivedAt),
      answers: a == null ? const {} : Map.unmodifiable(a.answers),
    );
  }

  final StudentTest test;
  final TestClock? clock;

  /// questionId → chosen option key (what the student sees; saved or saving).
  final Map<String, int> answers;

  /// Questions with a save in flight.
  final Set<String> saving;

  /// questionId → why the last save failed.
  final Map<String, String> failed;
  final DateTime? lastSavedAt;

  /// Starting or submitting.
  final bool busy;

  /// Start/submit failure, shown inline.
  final String? error;

  TestAttempt? get attempt => test.attempt;
  bool get inProgress => test.attempt != null && test.result == null && test.state == StudentTestState.inProgress;
  int get questionCount => test.attempt?.questions.length ?? test.questionCount;
  int get answeredCount => answers.length;
  int get unansweredCount => questionCount - answeredCount;
  bool get allSaved => saving.isEmpty && failed.isEmpty;

  TestRunState copyWith({
    StudentTest? test,
    Map<String, int>? answers,
    Set<String>? saving,
    Map<String, String>? failed,
    DateTime? lastSavedAt,
    bool? busy,
    String? error,
    bool clearError = false,
  }) =>
      TestRunState(
        test: test ?? this.test,
        clock: clock,
        answers: answers ?? this.answers,
        saving: saving ?? this.saving,
        failed: failed ?? this.failed,
        lastSavedAt: lastSavedAt ?? this.lastSavedAt,
        busy: busy ?? this.busy,
        error: clearError ? null : (error ?? this.error),
      );
}

/// Drives one test: start, answer per tap (serialised per question so the
/// last tap always wins), submit (manual or at 0:00), and reload when the
/// server says time is up.
@riverpod
class TestRun extends _$TestRun {
  TestsRepository get _repo => ref.read(testsRepositoryProvider);

  /// Latest choice per question, and which questions have a request in flight.
  final Map<String, int?> _desired = {};
  final Set<String> _sending = {};

  @override
  Future<TestRunState> build(String testId) async {
    final test = await ref.watch(testsRepositoryProvider).get(testId);
    return TestRunState.fromTest(test, receivedAt: DateTime.now());
  }

  TestRunState? get _current => state.value;

  void _set(TestRunState next) => state = AsyncData(next);

  Future<void> start() async {
    final cur = _current;
    if (cur == null || cur.busy) return;
    _set(cur.copyWith(busy: true, clearError: true));
    try {
      final test = await _repo.start(testId);
      _set(TestRunState.fromTest(test, receivedAt: DateTime.now()));
      ref.invalidate(testsListProvider);
    } on ApiException catch (e) {
      _set(cur.copyWith(busy: false, error: e.message));
    }
  }

  /// Picks (or clears with `null`) an option; saved immediately.
  Future<void> answer(String questionId, int? option) async {
    final cur = _current;
    if (cur == null || !cur.inProgress || cur.busy) return;
    final answers = {...cur.answers};
    if (option == null) {
      answers.remove(questionId);
    } else {
      answers[questionId] = option;
    }
    _desired[questionId] = option;
    _set(cur.copyWith(answers: answers, saving: {...cur.saving, questionId}, failed: {...cur.failed}..remove(questionId)));
    if (_sending.contains(questionId)) return; // the running loop sends the latest choice
    _sending.add(questionId);
    try {
      while (true) {
        final want = _desired[questionId];
        try {
          final ack = await _repo.answer(testId, questionId: questionId, option: want);
          if (!ref.mounted) return;
          if (_desired[questionId] != want) continue; // tapped again meanwhile: send the newer choice
          final s = _current!;
          _set(s.copyWith(saving: {...s.saving}..remove(questionId), lastSavedAt: ack.savedAt));
          return;
        } on ApiException catch (e) {
          if (!ref.mounted) return;
          if (e.code == 'TIME_UP' || e.code == 'ALREADY_SUBMITTED') {
            await reload();
            return;
          }
          final s = _current!;
          _set(s.copyWith(saving: {...s.saving}..remove(questionId), failed: {...s.failed, questionId: e.message}));
          return;
        }
      }
    } finally {
      _sending.remove(questionId);
    }
  }

  /// Re-sends a failed answer.
  Future<void> retry(String questionId) => answer(questionId, _current?.answers[questionId]);

  /// Submits the attempt. [auto]: the countdown reached zero (the server
  /// submits saved answers anyway and records it as automatic).
  Future<void> submit({bool auto = false}) async {
    final cur = _current;
    if (cur == null || cur.busy || !cur.inProgress) return;
    _set(cur.copyWith(busy: true, clearError: true));
    // Let in-flight saves land first so the last taps count.
    for (var i = 0; i < 20 && _sending.isNotEmpty; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 150));
    }
    try {
      final test = await _repo.submit(testId);
      if (!ref.mounted) return;
      _set(TestRunState.fromTest(test, receivedAt: DateTime.now()));
      ref.invalidate(testsListProvider);
    } on ApiException catch (e) {
      if (!ref.mounted) return;
      if (auto) {
        await reload();
      } else {
        _set(_current!.copyWith(busy: false, error: e.message));
      }
    }
  }

  Future<void> reload() async {
    try {
      final test = await _repo.get(testId);
      if (!ref.mounted) return;
      _set(TestRunState.fromTest(test, receivedAt: DateTime.now()));
      ref.invalidate(testsListProvider);
    } on ApiException catch (e) {
      if (!ref.mounted) return;
      final cur = _current;
      if (cur != null) _set(cur.copyWith(busy: false, error: e.message));
    }
  }
}
