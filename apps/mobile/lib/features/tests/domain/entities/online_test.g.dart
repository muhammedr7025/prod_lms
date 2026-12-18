// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'online_test.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StudentTestCard _$StudentTestCardFromJson(Map<String, dynamic> json) =>
    _StudentTestCard(
      id: json['id'] as String,
      batchCode: json['batchCode'] as String,
      title: json['title'] as String,
      state: $enumDecode(
        _$StudentTestStateEnumMap,
        json['state'],
        unknownValue: StudentTestState.upcoming,
      ),
      stateLabel: json['stateLabel'] as String,
      tagVariant: $enumDecode(
        _$TagVariantEnumMap,
        json['tagVariant'],
        unknownValue: TagVariant.neutral,
      ),
      line: json['line'] as String,
      windowLabel: json['windowLabel'] as String,
      resultLabel: json['resultLabel'] as String?,
      action: $enumDecodeNullable(
        _$TestActionEnumMap,
        json['action'],
        unknownValue: JsonKey.nullForUndefinedEnumValue,
      ),
    );

Map<String, dynamic> _$StudentTestCardToJson(_StudentTestCard instance) =>
    <String, dynamic>{
      'id': instance.id,
      'batchCode': instance.batchCode,
      'title': instance.title,
      'state': _$StudentTestStateEnumMap[instance.state]!,
      'stateLabel': instance.stateLabel,
      'tagVariant': _$TagVariantEnumMap[instance.tagVariant]!,
      'line': instance.line,
      'windowLabel': instance.windowLabel,
      'resultLabel': instance.resultLabel,
      'action': _$TestActionEnumMap[instance.action],
    };

const _$StudentTestStateEnumMap = {
  StudentTestState.upcoming: 'upcoming',
  StudentTestState.open: 'open',
  StudentTestState.inProgress: 'in_progress',
  StudentTestState.submitted: 'submitted',
  StudentTestState.missed: 'missed',
};

const _$TagVariantEnumMap = {
  TagVariant.accent: 'accent',
  TagVariant.neutral: 'neutral',
  TagVariant.outline: 'outline',
  TagVariant.ink: 'ink',
  TagVariant.solid: 'solid',
  TagVariant.plain: 'plain',
};

const _$TestActionEnumMap = {
  TestAction.start: 'start',
  TestAction.resume: 'resume',
  TestAction.view: 'view',
};

_TestsList _$TestsListFromJson(Map<String, dynamic> json) => _TestsList(
  kicker: json['kicker'] as String,
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => StudentTestCard.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <StudentTestCard>[],
  footer: json['footer'] as String,
);

Map<String, dynamic> _$TestsListToJson(_TestsList instance) =>
    <String, dynamic>{
      'kicker': instance.kicker,
      'items': instance.items.map((e) => e.toJson()).toList(),
      'footer': instance.footer,
    };

_TestOption _$TestOptionFromJson(Map<String, dynamic> json) => _TestOption(
  key: (json['key'] as num).toInt(),
  label: json['label'] as String,
  text: json['text'] as String,
);

Map<String, dynamic> _$TestOptionToJson(_TestOption instance) =>
    <String, dynamic>{
      'key': instance.key,
      'label': instance.label,
      'text': instance.text,
    };

_TestQuestion _$TestQuestionFromJson(Map<String, dynamic> json) =>
    _TestQuestion(
      id: json['id'] as String,
      n: (json['n'] as num).toInt(),
      prompt: json['prompt'] as String,
      marks: (json['marks'] as num).toInt(),
      options:
          (json['options'] as List<dynamic>?)
              ?.map((e) => TestOption.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <TestOption>[],
    );

Map<String, dynamic> _$TestQuestionToJson(_TestQuestion instance) =>
    <String, dynamic>{
      'id': instance.id,
      'n': instance.n,
      'prompt': instance.prompt,
      'marks': instance.marks,
      'options': instance.options.map((e) => e.toJson()).toList(),
    };

_TestAttempt _$TestAttemptFromJson(Map<String, dynamic> json) => _TestAttempt(
  startedAt: DateTime.parse(json['startedAt'] as String),
  deadlineAt: DateTime.parse(json['deadlineAt'] as String),
  serverNow: DateTime.parse(json['serverNow'] as String),
  questions:
      (json['questions'] as List<dynamic>?)
          ?.map((e) => TestQuestion.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <TestQuestion>[],
  answers:
      (json['answers'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ) ??
      const <String, int>{},
);

Map<String, dynamic> _$TestAttemptToJson(_TestAttempt instance) =>
    <String, dynamic>{
      'startedAt': instance.startedAt.toIso8601String(),
      'deadlineAt': instance.deadlineAt.toIso8601String(),
      'serverNow': instance.serverNow.toIso8601String(),
      'questions': instance.questions.map((e) => e.toJson()).toList(),
      'answers': instance.answers,
    };

_ReviewOption _$ReviewOptionFromJson(Map<String, dynamic> json) =>
    _ReviewOption(
      key: (json['key'] as num).toInt(),
      label: json['label'] as String,
      text: json['text'] as String,
      correct: json['correct'] as bool,
      chosen: json['chosen'] as bool,
    );

Map<String, dynamic> _$ReviewOptionToJson(_ReviewOption instance) =>
    <String, dynamic>{
      'key': instance.key,
      'label': instance.label,
      'text': instance.text,
      'correct': instance.correct,
      'chosen': instance.chosen,
    };

_ReviewItem _$ReviewItemFromJson(Map<String, dynamic> json) => _ReviewItem(
  n: (json['n'] as num).toInt(),
  prompt: json['prompt'] as String,
  marks: (json['marks'] as num).toInt(),
  options:
      (json['options'] as List<dynamic>?)
          ?.map((e) => ReviewOption.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ReviewOption>[],
  outcome: $enumDecode(
    _$ReviewOutcomeEnumMap,
    json['outcome'],
    unknownValue: ReviewOutcome.unanswered,
  ),
  explanation: json['explanation'] as String?,
);

Map<String, dynamic> _$ReviewItemToJson(_ReviewItem instance) =>
    <String, dynamic>{
      'n': instance.n,
      'prompt': instance.prompt,
      'marks': instance.marks,
      'options': instance.options.map((e) => e.toJson()).toList(),
      'outcome': _$ReviewOutcomeEnumMap[instance.outcome]!,
      'explanation': instance.explanation,
    };

const _$ReviewOutcomeEnumMap = {
  ReviewOutcome.correct: 'correct',
  ReviewOutcome.wrong: 'wrong',
  ReviewOutcome.unanswered: 'unanswered',
};

_TestResult _$TestResultFromJson(Map<String, dynamic> json) => _TestResult(
  score: (json['score'] as num).toDouble(),
  max: (json['max'] as num).toInt(),
  pct: (json['pct'] as num).toInt(),
  correct: (json['correct'] as num).toInt(),
  wrong: (json['wrong'] as num).toInt(),
  unanswered: (json['unanswered'] as num).toInt(),
  line: json['line'] as String,
  review: (json['review'] as List<dynamic>?)
      ?.map((e) => ReviewItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  reviewNote: json['reviewNote'] as String?,
);

Map<String, dynamic> _$TestResultToJson(_TestResult instance) =>
    <String, dynamic>{
      'score': instance.score,
      'max': instance.max,
      'pct': instance.pct,
      'correct': instance.correct,
      'wrong': instance.wrong,
      'unanswered': instance.unanswered,
      'line': instance.line,
      'review': instance.review?.map((e) => e.toJson()).toList(),
      'reviewNote': instance.reviewNote,
    };

_StudentTest _$StudentTestFromJson(Map<String, dynamic> json) => _StudentTest(
  id: json['id'] as String,
  batchCode: json['batchCode'] as String,
  title: json['title'] as String,
  state: $enumDecode(
    _$StudentTestStateEnumMap,
    json['state'],
    unknownValue: StudentTestState.upcoming,
  ),
  stateLabel: json['stateLabel'] as String,
  tagVariant: $enumDecode(
    _$TagVariantEnumMap,
    json['tagVariant'],
    unknownValue: TagVariant.neutral,
  ),
  line: json['line'] as String,
  windowLabel: json['windowLabel'] as String,
  resultLabel: json['resultLabel'] as String?,
  action: $enumDecodeNullable(
    _$TestActionEnumMap,
    json['action'],
    unknownValue: JsonKey.nullForUndefinedEnumValue,
  ),
  instructions: json['instructions'] as String?,
  rules:
      (json['rules'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  durationMin: (json['durationMin'] as num).toInt(),
  questionCount: (json['questionCount'] as num).toInt(),
  maxMarks: (json['maxMarks'] as num).toInt(),
  blockedReason: json['blockedReason'] as String?,
  attempt: json['attempt'] == null
      ? null
      : TestAttempt.fromJson(json['attempt'] as Map<String, dynamic>),
  result: json['result'] == null
      ? null
      : TestResult.fromJson(json['result'] as Map<String, dynamic>),
  pendingNote: json['pendingNote'] as String?,
);

Map<String, dynamic> _$StudentTestToJson(_StudentTest instance) =>
    <String, dynamic>{
      'id': instance.id,
      'batchCode': instance.batchCode,
      'title': instance.title,
      'state': _$StudentTestStateEnumMap[instance.state]!,
      'stateLabel': instance.stateLabel,
      'tagVariant': _$TagVariantEnumMap[instance.tagVariant]!,
      'line': instance.line,
      'windowLabel': instance.windowLabel,
      'resultLabel': instance.resultLabel,
      'action': _$TestActionEnumMap[instance.action],
      'instructions': instance.instructions,
      'rules': instance.rules,
      'durationMin': instance.durationMin,
      'questionCount': instance.questionCount,
      'maxMarks': instance.maxMarks,
      'blockedReason': instance.blockedReason,
      'attempt': instance.attempt?.toJson(),
      'result': instance.result?.toJson(),
      'pendingNote': instance.pendingNote,
    };

_AnswerSaved _$AnswerSavedFromJson(Map<String, dynamic> json) => _AnswerSaved(
  answered: (json['answered'] as num).toInt(),
  savedAt: DateTime.parse(json['savedAt'] as String),
);

Map<String, dynamic> _$AnswerSavedToJson(_AnswerSaved instance) =>
    <String, dynamic>{
      'answered': instance.answered,
      'savedAt': instance.savedAt.toIso8601String(),
    };
