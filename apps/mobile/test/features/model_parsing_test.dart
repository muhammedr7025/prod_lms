import 'package:exatech_portal/core/models/tag_variant.dart';
import 'package:exatech_portal/features/children/domain/entities/portal_child.dart';
import 'package:exatech_portal/features/fees/domain/entities/fee_models.dart';
import 'package:exatech_portal/features/home/domain/entities/portal_home.dart';
import 'package:exatech_portal/features/marks/domain/entities/marks.dart';
import 'package:exatech_portal/features/tests/domain/entities/online_test.dart';
import 'package:exatech_portal/features/timetable/domain/entities/timetable.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fixtures.dart';

void main() {
  test('student home', () {
    final home = PortalHome.fromJson(fixture('portal_home'));
    expect(home.student.batchCode, 'DM-A');
    expect(home.fee.state, FeeState.overdue);
    expect(home.fee.amount, 1500000, reason: 'money stays integer paise');
    expect(home.pay, isNotNull);
  });

  test('fees with instalments and documents', () {
    final fees = PortalFees.fromJson(fixture('portal_fees'));
    expect(fees.outstanding, 1500000);
    expect(fees.instalments, isNotEmpty);
    expect(fees.instalments.first.tagVariant, TagVariant.accent);
    expect(fees.statementUrl, startsWith('/api/documents/'));
  });

  test('tests list', () {
    final list = TestsList.fromJson(fixture('portal_tests'));
    expect(list.items, hasLength(2));
    expect(list.items.first.state, StudentTestState.open);
    expect(list.items.first.action, TestAction.start);
    expect(list.items.last.state, StudentTestState.submitted);
  });

  test('test detail: open (no attempt) and submitted (result + review)', () {
    final open = StudentTest.fromJson(fixture('portal_test_open'));
    expect(open.attempt, isNull);
    expect(open.rules, isNotEmpty);

    final done = StudentTest.fromJson(fixture('portal_test_result'));
    expect(done.result!.score, 2.5);
    expect(done.result!.correct + done.result!.wrong + done.result!.unanswered, done.questionCount);
    expect(done.result!.review, isNotEmpty);
  });

  test('test attempt with answers map and server clock', () {
    final attempt = TestAttempt.fromJson({
      'startedAt': '2026-12-18T04:30:00.000Z',
      'deadlineAt': '2026-12-18T04:45:00.000Z',
      'serverNow': '2026-12-18T04:31:00.000Z',
      'questions': [
        {'id': 'q1', 'n': 1, 'prompt': 'CTR stands for…', 'marks': 1, 'options': [{'key': 0, 'label': 'A', 'text': 'Click-through rate'}]},
      ],
      'answers': {'q1': 0},
    });
    expect(attempt.answers, {'q1': 0});
    expect(attempt.deadlineAt.difference(attempt.serverNow), const Duration(minutes: 14));
  });

  test('unknown enum values do not break parsing', () {
    final card = StudentTestCard.fromJson({
      ...(fixture('portal_tests')['items'] as List<Object?>).first! as Map<String, dynamic>,
      'state': 'archived',
      'tagVariant': 'sparkly',
      'action': 'teleport',
    });
    expect(card.state, StudentTestState.upcoming);
    expect(card.tagVariant, TagVariant.neutral);
    expect(card.action, isNull);
  });

  test('timetable maps the `class` kind', () {
    final week = PortalTimetable.fromJson(fixture('portal_timetable'));
    expect(week.days, hasLength(7));
    final kinds = week.days.expand((d) => d.items).map((i) => i.kind).toSet();
    expect(kinds, contains(TimetableKind.classSession));
  });

  test('marks', () {
    final marks = PortalMarks.fromJson(fixture('portal_marks'));
    expect(marks.note, isNotEmpty);
    expect(formatMark(42), '42');
    expect(formatMark(41.5), '41.5');
    expect(formatMark(1.75), '1.75');
  });

  test("a parent's children", () {
    final items = (fixture('portal_children')['items'] as List<Object?>).cast<Map<String, dynamic>>().map(PortalChild.fromJson).toList();
    expect(items.map((c) => c.firstName), containsAll(['Anjali', 'Rohan']));
  });
}
