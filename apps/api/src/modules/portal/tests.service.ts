import { Injectable } from '@nestjs/common';
import type { StudentTest, StudentTestCard, StudentTestState, TeachTag } from '@exatech/contracts';
import * as s from '@exatech/db';
import { and, asc, eq, inArray, isNull, sql } from '@exatech/db';
import {
  attemptDeadline,
  formatWeekdayDate,
  optionLetter,
  scoreAttempt,
  seededShuffle,
  testWindow,
  TEST_ANSWER_GRACE_MS,
  toISTDate,
  toISTTime,
  withinDeadline,
} from '@exatech/domain';
import { uuidv7 } from '@exatech/db';
import { AuditService } from '../../core/audit/audit.service';
import { ctx } from '../../core/context';
import { conflict, invalid, notFound } from '../../core/errors';
import { EventBus } from '../../core/events/event-bus';
import { NotifyService } from '../../core/notifications/notify.service';
import type { StudentScope } from '../../core/scope.service';
import { plural, PortalShared } from './portal.shared';

type TestRow = typeof s.onlineTest.$inferSelect;
type QuestionRow = typeof s.onlineTestQuestion.$inferSelect;
type AttemptRow = typeof s.onlineTestAttempt.$inferSelect;

const fmt = (n: number) => String(Math.round(n * 100) / 100);
const at = (d: Date) => `${formatWeekdayDate(toISTDate(d))} ${toISTTime(d)}`;

function finished(a: AttemptRow, now: Date): boolean {
  return !!a.submittedAt || a.deadlineAt.getTime() + TEST_ANSWER_GRACE_MS < now.getTime();
}

/**
 * Student · Tests: list, start (one attempt), answer (saved per tap), submit.
 * Portal writes the student's own attempt row; Teaching owns the test and its
 * questions. The answer key never leaves the server until the attempt is over
 * and results are visible; the per-question review waits until the test
 * closes so answers are not passed around while others can still take it.
 */
@Injectable()
export class PortalTestsService {
  constructor(
    private readonly shared: PortalShared,
    private readonly audit: AuditService,
    private readonly events: EventBus,
    private readonly notify: NotifyService,
  ) {}

  private get db() {
    return this.shared.db;
  }

  private async load(sc: StudentScope, testId: string) {
    const [t] = await this.db.db
      .select()
      .from(s.onlineTest)
      .where(and(eq(s.onlineTest.id, testId), eq(s.onlineTest.batchId, sc.batchId), eq(s.onlineTest.status, 'published')));
    if (!t) throw notFound('Test');
    const [qs, [attempt]] = await Promise.all([
      this.db.db.select().from(s.onlineTestQuestion).where(eq(s.onlineTestQuestion.testId, t.id)).orderBy(asc(s.onlineTestQuestion.position)),
      this.db.db
        .select()
        .from(s.onlineTestAttempt)
        .where(and(eq(s.onlineTestAttempt.testId, t.id), eq(s.onlineTestAttempt.enrollmentId, sc.enrollmentId))),
    ]);
    return { t, qs, attempt: attempt ?? null };
  }

  /** An attempt past its deadline that was never submitted is closed with its saved answers. */
  private async finalizeIfExpired(sc: StudentScope, t: TestRow, a: AttemptRow | null, now = new Date()): Promise<AttemptRow | null> {
    if (!a || a.submittedAt || a.deadlineAt.getTime() + TEST_ANSWER_GRACE_MS >= now.getTime()) return a;
    if (ctx().readOnly) return a;
    return this.db.tx(async (tx) => {
      const [u] = await tx
        .update(s.onlineTestAttempt)
        .set({ submittedAt: a.deadlineAt, autoSubmitted: true })
        .where(and(eq(s.onlineTestAttempt.id, a.id), isNull(s.onlineTestAttempt.submittedAt)))
        .returning();
      if (!u) return a;
      await this.events.emit(tx, 'OnlineTestSubmitted', { testId: t.id, attemptId: a.id, enrollmentId: sc.enrollmentId, auto: true });
      await this.audit.log(tx, {
        action: 'Online test auto-submitted',
        kind: 'other',
        entityType: 'online_test_attempt',
        entityId: a.id,
        entityLabel: `${sc.name} · ${t.title}`,
        summary: `${sc.batchCode} · ${t.title} · time ran out at ${toISTTime(a.deadlineAt)} · ${plural(Object.keys(a.answers).length, 'saved answer')} submitted`,
        branchId: sc.branchId,
      });
      this.notify.invalidateUsers(tx, [t.teacherUserId], [['teaching']]);
      return u;
    });
  }

  private card(sc: StudentScope, t: TestRow, qs: QuestionRow[], a: AttemptRow | null, now: Date): StudentTestCard & { _state: StudentTestState } {
    const max = qs.reduce((acc, q) => acc + q.marks, 0);
    const w = testWindow(t.opensAt, t.closesAt, now);
    let state: StudentTestState;
    if (a && finished(a, now)) state = 'submitted';
    else if (a) state = 'in_progress';
    else state = w === 'upcoming' ? 'upcoming' : w === 'open' ? 'open' : 'missed';
    const visible = state === 'submitted' && (t.resultMode === 'on_submit' || !!t.resultsReleasedAt);
    const sc2 = visible && a ? scoreAttempt(qs.map((q) => ({ id: q.id, correctIndex: q.correctIndex, marks: q.marks })), a.answers, t.negativeMark) : null;
    const labels: Record<StudentTestState, [string, TeachTag]> = {
      upcoming: [`Opens ${formatWeekdayDate(toISTDate(t.opensAt))} ${toISTTime(t.opensAt)}`, 'outline'],
      open: ['Open now', 'ink'],
      in_progress: ['In progress', 'ink'],
      submitted: sc2 ? [`Score ${fmt(sc2.score)} / ${sc2.max}`, 'accent'] : ['Submitted', 'outline'],
      missed: ['Missed', 'neutral'],
    };
    const [stateLabel, tagVariant] = labels[state];
    return {
      _state: state,
      id: t.id,
      batchCode: sc.batchCode,
      title: t.title,
      state,
      stateLabel,
      tagVariant,
      line: `${plural(qs.length, 'question')} · ${t.durationMin} min · ${plural(max, 'mark')}`,
      windowLabel:
        state === 'upcoming'
          ? `Opens ${at(t.opensAt)} · closes ${at(t.closesAt)}`
          : state === 'open'
            ? `Open until ${at(t.closesAt)}`
            : state === 'in_progress' && a
              ? `Your time ends ${toISTTime(a.deadlineAt)}`
              : w === 'closed'
                ? `Closed ${at(t.closesAt)}`
                : `Closes ${at(t.closesAt)}`,
      resultLabel: sc2 ? `Score ${fmt(sc2.score)} / ${sc2.max} · ${sc2.pct}%` : null,
      action: state === 'open' ? 'start' : state === 'in_progress' ? 'resume' : state === 'submitted' ? 'view' : null,
    };
  }

  async list() {
    const sc = await this.shared.ownEnrollment();
    const now = new Date();
    const tests = await this.db.db
      .select()
      .from(s.onlineTest)
      .where(and(eq(s.onlineTest.batchId, sc.batchId), eq(s.onlineTest.status, 'published')))
      .orderBy(asc(s.onlineTest.opensAt));
    const ids = tests.map((t) => t.id);
    const [qs, atts] = ids.length
      ? await Promise.all([
          this.db.db.select().from(s.onlineTestQuestion).where(inArray(s.onlineTestQuestion.testId, ids)),
          this.db.db.select().from(s.onlineTestAttempt).where(and(eq(s.onlineTestAttempt.enrollmentId, sc.enrollmentId), inArray(s.onlineTestAttempt.testId, ids))),
        ])
      : [[], []];
    const items = tests.map((t) =>
      this.card(
        sc,
        t,
        qs.filter((q) => q.testId === t.id),
        atts.find((a) => a.testId === t.id) ?? null,
        now,
      ),
    );
    const rank: Record<StudentTestState, number> = { in_progress: 0, open: 1, upcoming: 2, submitted: 3, missed: 4 };
    items.sort((x, y) => rank[x._state] - rank[y._state]);
    return {
      kicker: `${sc.batchCode} · online tests`,
      items: items.map(({ _state, ...rest }) => rest),
      footer: 'One attempt per test · the timer keeps running once you start · answers save as you tap',
    };
  }

  private view(sc: StudentScope, t: TestRow, qs: QuestionRow[], a: AttemptRow | null, now = new Date()): StudentTest {
    const { _state: state, ...card } = this.card(sc, t, qs, a, now);
    const max = qs.reduce((acc, q) => acc + q.marks, 0);
    const neg = t.negativeMark;
    const remainingMin = Math.floor((t.closesAt.getTime() - now.getTime()) / 60_000);
    const rules = [
      `${t.durationMin} minutes once you start — the clock keeps running if you leave or close the app`,
      'One attempt only — you cannot restart',
      'Answers save as you tap; when time runs out, your saved answers are submitted',
      neg > 0 ? `Each wrong answer loses ${fmt(neg)} ${neg === 1 ? 'mark' : 'marks'} · unanswered questions lose nothing` : 'No negative marking — answer every question',
      ...(t.shuffleQuestions ? ['Questions appear in a random order'] : []),
      ...(state === 'open' && remainingMin < t.durationMin ? [`Only ${plural(Math.max(remainingMin, 0), 'minute')} left before the test closes — your attempt ends at ${toISTTime(t.closesAt)}`] : []),
    ];
    let blockedReason: string | null = null;
    if (state === 'upcoming') blockedReason = `The test opens ${at(t.opensAt)}`;
    else if (state === 'missed') blockedReason = `The test closed ${at(t.closesAt)} — you did not take it`;

    let attempt: StudentTest['attempt'] = null;
    if (state === 'in_progress' && a) {
      const byId = new Map(qs.map((q) => [q.id, q]));
      attempt = {
        startedAt: a.startedAt.toISOString(),
        deadlineAt: a.deadlineAt.toISOString(),
        serverNow: now.toISOString(),
        questions: a.questionOrder
          .map((id) => byId.get(id))
          .filter((q): q is QuestionRow => !!q)
          .map((q, i) => ({
            id: q.id,
            n: i + 1,
            prompt: q.prompt,
            marks: q.marks,
            options: (a.optionOrders[q.id] ?? q.options.map((_, oi) => oi)).map((key, pos) => ({ key, label: optionLetter(pos), text: q.options[key] ?? '' })),
          })),
        answers: a.answers,
      };
    }

    let result: StudentTest['result'] = null;
    let pendingNote: string | null = null;
    if (state === 'submitted' && a) {
      const visible = t.resultMode === 'on_submit' || !!t.resultsReleasedAt;
      const endAt = a.submittedAt ?? a.deadlineAt;
      const line = a.autoSubmitted ? `Time ran out — submitted automatically at ${toISTTime(endAt)} on ${formatWeekdayDate(toISTDate(endAt))}` : `Submitted ${at(endAt)}`;
      if (!visible) {
        pendingNote = `${line} · ${plural(Object.keys(a.answers).length, 'answer')} recorded. Your score appears here when your teacher releases the results.`;
      } else {
        const sc2 = scoreAttempt(qs.map((q) => ({ id: q.id, correctIndex: q.correctIndex, marks: q.marks })), a.answers, neg);
        const closed = now.getTime() >= t.closesAt.getTime();
        const byId = new Map(qs.map((q) => [q.id, q]));
        result = {
          score: sc2.score,
          max: sc2.max,
          pct: sc2.pct,
          correct: sc2.correct,
          wrong: sc2.wrong,
          unanswered: sc2.unanswered,
          line,
          review: closed
            ? a.questionOrder
                .map((id) => byId.get(id))
                .filter((q): q is QuestionRow => !!q)
                .map((q, i) => {
                  const chosen = a.answers[q.id];
                  return {
                    n: i + 1,
                    prompt: q.prompt,
                    marks: q.marks,
                    options: (a.optionOrders[q.id] ?? q.options.map((_, oi) => oi)).map((key, pos) => ({
                      key,
                      label: optionLetter(pos),
                      text: q.options[key] ?? '',
                      correct: key === q.correctIndex,
                      chosen: key === chosen,
                    })),
                    outcome: chosen === undefined || chosen === null ? ('unanswered' as const) : chosen === q.correctIndex ? ('correct' as const) : ('wrong' as const),
                    explanation: q.explanation,
                  };
                })
            : null,
          reviewNote: closed ? null : `Correct answers appear after the test closes (${at(t.closesAt)})`,
        };
      }
    }
    return {
      ...card,
      instructions: t.instructions,
      rules,
      durationMin: t.durationMin,
      questionCount: qs.length,
      maxMarks: max,
      blockedReason,
      attempt,
      result,
      pendingNote,
    };
  }

  async get(testId: string): Promise<StudentTest> {
    const sc = await this.shared.ownEnrollment();
    const { t, qs, attempt } = await this.load(sc, testId);
    const a = await this.finalizeIfExpired(sc, t, attempt);
    return this.view(sc, t, qs, a);
  }

  async start(testId: string): Promise<StudentTest> {
    const sc = await this.shared.ownEnrollment();
    const { t, qs, attempt } = await this.load(sc, testId);
    const now = new Date();
    if (attempt) {
      const a = await this.finalizeIfExpired(sc, t, attempt, now);
      if (a && finished(a, now)) throw conflict('You have already taken this test — one attempt only', 'ALREADY_ATTEMPTED');
      return this.view(sc, t, qs, a, now);
    }
    const w = testWindow(t.opensAt, t.closesAt, now);
    if (w === 'upcoming') throw invalid(`The test opens ${at(t.opensAt)}`);
    if (w === 'closed') throw invalid(`The test closed ${at(t.closesAt)}`);
    if (!qs.length) throw invalid('This test has no questions — tell your teacher');
    const id = uuidv7();
    const ids = qs.map((q) => q.id);
    const questionOrder = t.shuffleQuestions ? seededShuffle(ids, `${id}:q`) : ids;
    const optionOrders: Record<string, number[]> = {};
    for (const q of qs) {
      const keys = q.options.map((_, i) => i);
      optionOrders[q.id] = t.shuffleOptions ? seededShuffle(keys, `${id}:${q.id}`) : keys;
    }
    const deadlineAt = attemptDeadline(now, t.durationMin, t.closesAt);
    await this.db.tx(async (tx) => {
      const [ins] = await tx
        .insert(s.onlineTestAttempt)
        .values({ id, testId: t.id, enrollmentId: sc.enrollmentId, startedAt: now, deadlineAt, questionOrder, optionOrders, answers: {} })
        .onConflictDoNothing({ target: [s.onlineTestAttempt.testId, s.onlineTestAttempt.enrollmentId] })
        .returning({ id: s.onlineTestAttempt.id });
      if (!ins) return; // a double tap started it already — the view below shows that attempt
      await this.audit.log(tx, {
        action: 'Online test started',
        kind: 'create',
        entityType: 'online_test_attempt',
        entityId: id,
        entityLabel: `${sc.name} · ${t.title}`,
        summary: `${sc.batchCode} · ${t.title} · started ${toISTTime(now)} · ends ${toISTTime(deadlineAt)}`,
        branchId: sc.branchId,
      });
      this.notify.invalidateUsers(tx, [t.teacherUserId], [['teaching']]);
    });
    return this.get(testId);
  }

  async answer(testId: string, questionId: string, option: number | null): Promise<{ answered: number; savedAt: Date }> {
    const sc = await this.shared.ownEnrollment();
    const { qs, attempt } = await this.load(sc, testId);
    if (!attempt) throw invalid('Start the test first');
    if (attempt.submittedAt) throw conflict('This test is already submitted — answers can no longer change', 'ALREADY_SUBMITTED');
    const now = new Date();
    if (!withinDeadline(attempt.deadlineAt, now)) throw conflict(`Time is up (${toISTTime(attempt.deadlineAt)}) — your saved answers were submitted`, 'TIME_UP');
    const q = qs.find((x) => x.id === questionId);
    if (!q) throw notFound('Question');
    if (option !== null && (option < 0 || option >= q.options.length)) throw invalid('That option is not part of this question');
    const patch = option === null ? sql`${s.onlineTestAttempt.answers} - ${questionId}::text` : sql`${s.onlineTestAttempt.answers} || jsonb_build_object(${questionId}::text, ${option}::int)`;
    const [u] = await this.db.db
      .update(s.onlineTestAttempt)
      .set({ answers: patch })
      .where(and(eq(s.onlineTestAttempt.id, attempt.id), isNull(s.onlineTestAttempt.submittedAt)))
      .returning({ answers: s.onlineTestAttempt.answers, updatedAt: s.onlineTestAttempt.updatedAt });
    if (!u) throw conflict('This test is already submitted — answers can no longer change', 'ALREADY_SUBMITTED');
    return { answered: Object.keys(u.answers).length, savedAt: u.updatedAt };
  }

  async submit(testId: string): Promise<StudentTest> {
    const sc = await this.shared.ownEnrollment();
    const { t, qs, attempt } = await this.load(sc, testId);
    if (!attempt) throw invalid('Start the test first');
    if (attempt.submittedAt) return this.view(sc, t, qs, attempt);
    const now = new Date();
    const late = !withinDeadline(attempt.deadlineAt, now);
    const auto = late || now.getTime() > attempt.deadlineAt.getTime();
    const submittedAt = late ? attempt.deadlineAt : now;
    const key = qs.map((q) => ({ id: q.id, correctIndex: q.correctIndex, marks: q.marks }));
    await this.db.tx(async (tx) => {
      const [u] = await tx
        .update(s.onlineTestAttempt)
        .set({ submittedAt, autoSubmitted: auto })
        .where(and(eq(s.onlineTestAttempt.id, attempt.id), isNull(s.onlineTestAttempt.submittedAt)))
        .returning();
      if (!u) return;
      const sc2 = scoreAttempt(key, u.answers, t.negativeMark);
      await this.events.emit(tx, 'OnlineTestSubmitted', { testId: t.id, attemptId: u.id, enrollmentId: sc.enrollmentId, auto });
      await this.audit.log(tx, {
        action: auto ? 'Online test auto-submitted' : 'Online test submitted',
        kind: 'create',
        entityType: 'online_test_attempt',
        entityId: u.id,
        entityLabel: `${sc.name} · ${t.title}`,
        after: { score: sc2.score, max: sc2.max, correct: sc2.correct, wrong: sc2.wrong, unanswered: sc2.unanswered },
        summary: `${sc.batchCode} · ${t.title} · ${sc2.correct} correct, ${sc2.wrong} wrong, ${sc2.unanswered} unanswered · ${fmt(sc2.score)} / ${sc2.max}${auto ? ' · time ran out' : ''}`,
        branchId: sc.branchId,
      });
      this.notify.invalidateUsers(tx, [t.teacherUserId], [['teaching']]);
    });
    return this.get(testId);
  }
}
