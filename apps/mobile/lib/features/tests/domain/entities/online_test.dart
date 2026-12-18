import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/models/tag_variant.dart';

part 'online_test.freezed.dart';
part 'online_test.g.dart';

/// `STUDENT_TEST_STATES` in packages/contracts/src/modules/online-tests.ts.
@JsonEnum()
enum StudentTestState {
  upcoming,
  open,
  @JsonValue('in_progress')
  inProgress,
  submitted,
  missed,
}

@JsonEnum()
enum TestAction { start, resume, view }

/// A row of `GET /api/portal/tests` (`zStudentTestCard`).
@freezed
abstract class StudentTestCard with _$StudentTestCard {
  const factory StudentTestCard({
    required String id,
    required String batchCode,
    required String title,
    @JsonKey(unknownEnumValue: StudentTestState.upcoming) required StudentTestState state,
    required String stateLabel,
    @JsonKey(unknownEnumValue: TagVariant.neutral) required TagVariant tagVariant,
    /// "10 questions · 20 min · 12 marks"
    required String line,
    /// "Open until Sat 20 Dec 18:00"
    required String windowLabel,
    String? resultLabel,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) TestAction? action,
  }) = _StudentTestCard;

  factory StudentTestCard.fromJson(Map<String, dynamic> json) => _$StudentTestCardFromJson(json);
}

@freezed
abstract class TestsList with _$TestsList {
  const factory TestsList({required String kicker, @Default(<StudentTestCard>[]) List<StudentTestCard> items, required String footer}) = _TestsList;

  factory TestsList.fromJson(Map<String, dynamic> json) => _$TestsListFromJson(json);
}

@freezed
abstract class TestOption with _$TestOption {
  const factory TestOption({required int key, required String label, required String text}) = _TestOption;

  factory TestOption.fromJson(Map<String, dynamic> json) => _$TestOptionFromJson(json);
}

@freezed
abstract class TestQuestion with _$TestQuestion {
  const factory TestQuestion({required String id, required int n, required String prompt, required int marks, @Default(<TestOption>[]) List<TestOption> options}) =
      _TestQuestion;

  factory TestQuestion.fromJson(Map<String, dynamic> json) => _$TestQuestionFromJson(json);
}

/// An attempt in progress: shuffled questions without the answer key.
@freezed
abstract class TestAttempt with _$TestAttempt {
  const factory TestAttempt({
    required DateTime startedAt,
    required DateTime deadlineAt,
    /// Server clock at response time — the countdown uses it, not the phone's clock.
    required DateTime serverNow,
    @Default(<TestQuestion>[]) List<TestQuestion> questions,
    /// questionId → chosen option key.
    @Default(<String, int>{}) Map<String, int> answers,
  }) = _TestAttempt;

  factory TestAttempt.fromJson(Map<String, dynamic> json) => _$TestAttemptFromJson(json);
}

@freezed
abstract class ReviewOption with _$ReviewOption {
  const factory ReviewOption({required int key, required String label, required String text, required bool correct, required bool chosen}) = _ReviewOption;

  factory ReviewOption.fromJson(Map<String, dynamic> json) => _$ReviewOptionFromJson(json);
}

@JsonEnum()
enum ReviewOutcome { correct, wrong, unanswered }

@freezed
abstract class ReviewItem with _$ReviewItem {
  const factory ReviewItem({
    required int n,
    required String prompt,
    required int marks,
    @Default(<ReviewOption>[]) List<ReviewOption> options,
    @JsonKey(unknownEnumValue: ReviewOutcome.unanswered) required ReviewOutcome outcome,
    String? explanation,
  }) = _ReviewItem;

  factory ReviewItem.fromJson(Map<String, dynamic> json) => _$ReviewItemFromJson(json);
}

@freezed
abstract class TestResult with _$TestResult {
  const factory TestResult({
    required double score,
    required int max,
    required int pct,
    required int correct,
    required int wrong,
    required int unanswered,
    /// "Submitted Thu 18 Dec 10:24" / "Time ran out — submitted automatically at 10:40"
    required String line,
    /// Only after the test closes.
    List<ReviewItem>? review,
    String? reviewNote,
  }) = _TestResult;

  factory TestResult.fromJson(Map<String, dynamic> json) => _$TestResultFromJson(json);
}

/// `GET /api/portal/tests/:id` (`zStudentTest`).
@freezed
abstract class StudentTest with _$StudentTest {
  const factory StudentTest({
    required String id,
    required String batchCode,
    required String title,
    @JsonKey(unknownEnumValue: StudentTestState.upcoming) required StudentTestState state,
    required String stateLabel,
    @JsonKey(unknownEnumValue: TagVariant.neutral) required TagVariant tagVariant,
    required String line,
    required String windowLabel,
    String? resultLabel,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) TestAction? action,
    String? instructions,
    @Default(<String>[]) List<String> rules,
    required int durationMin,
    required int questionCount,
    required int maxMarks,
    /// Why the test cannot be started (shown verbatim).
    String? blockedReason,
    TestAttempt? attempt,
    TestResult? result,
    /// "Results appear when your teacher releases them".
    String? pendingNote,
  }) = _StudentTest;

  factory StudentTest.fromJson(Map<String, dynamic> json) => _$StudentTestFromJson(json);
}

/// `PUT /api/portal/tests/:id/answers` acknowledgement.
@freezed
abstract class AnswerSaved with _$AnswerSaved {
  const factory AnswerSaved({required int answered, required DateTime savedAt}) = _AnswerSaved;

  factory AnswerSaved.fromJson(Map<String, dynamic> json) => _$AnswerSavedFromJson(json);
}
