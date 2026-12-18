import { Injectable } from '@nestjs/common';
import {
  type AttemptState,
  type TeachBatch,
  type TeachTag,
  type TeachTestCard,
  type TeachTestDetail,
  type TeachTestResultRow,
  type TeachTestResults,
  type TestResultMode,
  type TestState,
} from '@exatech/contracts';
import * as s from '@exatech/db';
import { and, asc, eq, inArray, ne, sql, type DbOrTx } from '@exatech/db';
import {
  formatWeekdayDate,
  istDateTime,
  isValidISODate,
  optionLetter,
  questionProblems,
  scoreAttempt,
  testWindow,
  TEST_ANSWER_GRACE_MS,
  toISTDate,
  toISTTime,
  type ScoredQuestion,
} from '@exatech/domain';
import { AuditService } from '../../core/audit/audit.service';
import { ctx } from '../../core/context';
import { Db } from '../../core/db';
import { conflict, forbidden, invalid, notFound } from '../../core/errors';
import { EventBus } from '../../core/events/event-bus';
import { NotifyService } from '../../core/notifications/notify.service';
import { plural, TeachingShared } from './teaching.shared';

type TestRow = typeof s.onlineTest.$inferSelect;
type QuestionRow = typeof s.onlineTestQuestion.$inferSelect;
type AttemptRow = typeof s.onlineTestAttempt.$inferSelect;

export interface TestBody {
  batchId: string;
  title: string;
  instructions?: string | null;
  opensDate: string;
  opensTime: string;
  closesDate: string;
  closesTime: string;
  durationMin: number;
  shuffleQuestions: boolean;
  shuffleOptions: boolean;
  negativeMark: number;
  resultMode: TestResultMode;
  questions: { prompt: string; options: string[]; correctIndex: number; marks: number; explanation?: string | null }[];
}

const fmt = (n: number) => String(Math.round(n * 100) / 100);

/** "Fri 19 Dec 10:00" (IST). */
export function at(d: Date): string {
  return `${formatWeekdayDate(toISTDate(d))} ${toISTTime(d)}`;
}

/** "Fri 19 Dec 10:00–12:00" or "Fri 19 Dec 10:00 – Sat 20 Dec 18:00". */
export function windowRange(opensAt: Date, closesAt: Date): string {
  return toISTDate(opensAt) === toISTDate(closesAt) ? `${at(opensAt)}–${toISTTime(closesAt)}` : `${at(opensAt)} – ${at(closesAt)}`;
}

export function testState(t: Pick<TestRow, 'status' | 'opensAt' | 'closesAt'>, now = new Date()): TestState {
  if (t.status === 'draft' || t.status === 'cancelled') return t.status;
  const w = testWindow(t.opensAt, t.closesAt, now);
  return w === 'upcoming' ? 'scheduled' : w === 'open' ? 'live' : 'closed';
}

/** The attempt is over: submitted, or its deadline (plus grace) has passed. */
export function attemptFinished(a: Pick<AttemptRow, 'submittedAt' | 'deadlineAt'>, now = new Date()): boolean {
  return !!a.submittedAt || a.deadlineAt.getTime() + TEST_ANSWER_GRACE_MS < now.getTime();
}

function stateTag(state: TestState, released: boolean, mode: TestResultMode): { tag: string; tagVariant: TeachTag } {
  switch (state) {
    case 'draft':
      return { tag: 'Draft', tagVariant: 'neutral' };
    case 'scheduled':
      return { tag: 'Scheduled', tagVariant: 'outline' };
    case 'live':
      return { tag: 'Live', tagVariant: 'ink' };
    case 'cancelled':
      return { tag: 'Withdrawn', tagVariant: 'neutral' };
    default:
      return released || mode === 'on_submit' ? { tag: 'Results out', tagVariant: 'accent' } : { tag: 'Closed', tagVariant: 'outline' };
  }
}

const scored = (qs: QuestionRow[]): ScoredQuestion[] => qs.map((q) => ({ id: q.id, correctIndex: q.correctIndex, marks: q.marks }));

/**
 * Teacher · Tests: online MCQ tests for the teacher's batches. Teaching owns
 * online_test and its questions; attempts are student-owned (Portal) and only
 * read here. Scores always come from `scoreAttempt` over the saved answers.
 */
@Injectable()
export class TeachingTestsService {
  constructor(
    private readonly db: Db,
    private readonly shared: TeachingShared,
    private readonly audit: AuditService,
    private readonly events: EventBus,
    private readonly notify: NotifyService,
  ) {}

  private async mine(id: string, dbx: DbOrTx = this.db.db, lock = false) {
    const q = dbx.select().from(s.onlineTest).where(eq(s.onlineTest.id, id));
    const [t] = lock ? await q.for('update') : await q;
    if (!t) throw notFound('Test');
    const b = await this.shared.myBatch(t.batchId, dbx);
    return { t, b };
  }

  private async questions(dbx: DbOrTx, testIds: string[]): Promise<QuestionRow[]> {
    if (!testIds.length) return [];
    return dbx.select().from(s.onlineTestQuestion).where(inArray(s.onlineTestQuestion.testId, testIds)).orderBy(asc(s.onlineTestQuestion.position));
  }

  private async attempts(dbx: DbOrTx, testIds: string[]): Promise<AttemptRow[]> {
    if (!testIds.length) return [];
    return dbx.select().from(s.onlineTestAttempt).where(inArray(s.onlineTestAttempt.testId, testIds));
  }

  /* ───────────── List ───────────── */

  async list(batchId?: string): Promise<{ batches: TeachBatch[]; items: TeachTestCard[]; live: number }> {
    const batches = await this.shared.myBatches();
    const ids = batches.map((b) => b.id);
    if (batchId && !ids.includes(batchId)) throw forbidden('This batch is not assigned to you');
    const filter = batchId ? [batchId] : ids;
    if (!filter.length) return { batches, items: [], live: 0 };
    const tests = await this.db.db
      .select({ t: s.onlineTest, batchCode: s.batch.code })
      .from(s.onlineTest)
      .innerJoin(s.batch, eq(s.batch.id, s.onlineTest.batchId))
      .where(and(inArray(s.onlineTest.batchId, filter), ne(s.onlineTest.status, 'cancelled')));
    const testIds = tests.map((r) => r.t.id);
    const [qs, atts] = await Promise.all([this.questions(this.db.db, testIds), this.attempts(this.db.db, testIds)]);
    const now = new Date();
    const items = tests.map(({ t, batchCode }): TeachTestCard => {
      const tq = qs.filter((q) => q.testId === t.id);
      const ta = atts.filter((a) => a.testId === t.id);
      const max = tq.reduce((acc, q) => acc + q.marks, 0);
      const total = Math.max(batches.find((b) => b.id === t.batchId)?.students ?? 0, ta.length);
      const done = ta.filter((a) => attemptFinished(a, now));
      const state = testState(t, now);
      const released = !!t.resultsReleasedAt;
      const avg = done.length ? done.reduce((acc, a) => acc + scoreAttempt(scored(tq), a.answers, t.negativeMark).score, 0) / done.length : null;
      const metaParts =
        state === 'draft'
          ? [plural(tq.length, 'question'), 'not published']
          : state === 'scheduled'
            ? [`${total} students notified`, `opens ${at(t.opensAt)}`]
            : [
                `${done.length} / ${total} submitted`,
                ...(ta.length > done.length ? [`${ta.length - done.length} in progress`] : []),
                ...(avg !== null ? [`avg ${fmt(avg)} / ${max}`] : []),
                ...(state === 'closed' && t.resultMode === 'on_release' ? [released ? 'results released' : 'results not released'] : []),
              ];
      return {
        id: t.id,
        batchId: t.batchId,
        batchCode,
        title: t.title,
        state,
        ...stateTag(state, released, t.resultMode),
        kicker: `${batchCode} · ${plural(tq.length, 'question')} · ${t.durationMin} min · ${plural(max, 'mark')}`,
        windowLabel: state === 'live' ? `Open until ${at(t.closesAt)}` : windowRange(t.opensAt, t.closesAt),
        opensAt: t.opensAt.toISOString(),
        closesAt: t.closesAt.toISOString(),
        questions: tq.length,
        attempted: ta.length,
        submitted: done.length,
        total,
        pct: total > 0 ? Math.round((done.length / total) * 100) : 0,
        meta: metaParts.join(' · '),
        resultsReleased: released,
        resultMode: t.resultMode,
        examId: t.examId,
      };
    });
    const rank: Record<TestState, number> = { live: 0, draft: 1, scheduled: 2, closed: 3, cancelled: 4 };
    items.sort((x, y) => rank[x.state] - rank[y.state] || (x.state === 'closed' ? Date.parse(String(y.closesAt)) - Date.parse(String(x.closesAt)) : Date.parse(String(x.opensAt)) - Date.parse(String(y.opensAt))));
    return { batches, items, live: items.filter((i) => i.state === 'live').length };
  }

  /* ───────────── Editor ───────────── */

  private timing(body: TestBody) {
    if (!isValidISODate(body.opensDate)) throw invalid('Pick a valid opening date', { opensDate: 'Invalid date' });
    if (!isValidISODate(body.closesDate)) throw invalid('Pick a valid closing date', { closesDate: 'Invalid date' });
    const opensAt = istDateTime(body.opensDate, body.opensTime);
    const closesAt = istDateTime(body.closesDate, body.closesTime);
    if (closesAt.getTime() <= opensAt.getTime()) throw invalid('The test must close after it opens', { closesDate: 'Before the opening time' });
    const windowMin = Math.round((closesAt.getTime() - opensAt.getTime()) / 60_000);
    if (body.durationMin > windowMin) throw invalid(`The duration (${body.durationMin} min) is longer than the window it is open (${windowMin} min)`, { durationMin: 'Longer than the window' });
    return { opensAt, closesAt };
  }

  private cleanQuestions(body: TestBody) {
    return body.questions.map((q, i) => ({
      position: i,
      prompt: q.prompt.trim(),
      options: q.options.map((o) => o.trim()),
      correctIndex: q.correctIndex,
      marks: q.marks,
      explanation: q.explanation?.trim() || null,
    }));
  }

  async get(id: string): Promise<TeachTestDetail> {
    const { t, b } = await this.mine(id);
    const qs = await this.questions(this.db.db, [t.id]);
    const [{ n } = { n: 0 }] = await this.db.db
      .select({ n: sql<number>`count(*)::int` })
      .from(s.onlineTestAttempt)
      .where(eq(s.onlineTestAttempt.testId, t.id));
    const state = testState(t);
    const problems = questionProblems(qs);
    if (state === 'draft' && t.closesAt.getTime() <= Date.now()) problems.push(`The closing time (${at(t.closesAt)}) has passed — pick a later one`);
    return {
      id: t.id,
      batchId: t.batchId,
      batchCode: b.code,
      state,
      ...stateTag(state, !!t.resultsReleasedAt, t.resultMode),
      title: t.title,
      instructions: t.instructions,
      opensDate: toISTDate(t.opensAt),
      opensTime: toISTTime(t.opensAt),
      closesDate: toISTDate(t.closesAt),
      closesTime: toISTTime(t.closesAt),
      durationMin: t.durationMin,
      shuffleQuestions: t.shuffleQuestions,
      shuffleOptions: t.shuffleOptions,
      negativeMark: t.negativeMark,
      resultMode: t.resultMode,
      questions: qs.map((q) => ({ id: q.id, prompt: q.prompt, options: q.options, correctIndex: q.correctIndex, marks: q.marks, explanation: q.explanation })),
      maxMarks: qs.reduce((acc, q) => acc + q.marks, 0),
      attempts: Number(n),
      editable: t.status === 'draft',
      problems,
    };
  }

  async create(body: TestBody): Promise<{ id: string }> {
    const b = await this.shared.myBatch(body.batchId);
    const { opensAt, closesAt } = this.timing(body);
    const c = ctx();
    const questions = this.cleanQuestions(body);
    return this.db.tx(async (tx) => {
      const [row] = await tx
        .insert(s.onlineTest)
        .values({
          batchId: b.id,
          branchId: b.branchId,
          teacherUserId: c.userId,
          title: body.title.trim(),
          instructions: body.instructions?.trim() || null,
          opensAt,
          closesAt,
          durationMin: body.durationMin,
          shuffleQuestions: body.shuffleQuestions,
          shuffleOptions: body.shuffleOptions,
          negativeMark: body.negativeMark,
          resultMode: body.resultMode,
          status: 'draft',
        })
        .returning({ id: s.onlineTest.id });
      const id = row!.id;
      if (questions.length) await tx.insert(s.onlineTestQuestion).values(questions.map((q) => ({ ...q, testId: id })));
      await this.audit.log(tx, {
        action: 'Online test created',
        kind: 'create',
        entityType: 'online_test',
        entityId: id,
        entityLabel: `${b.code} · ${body.title.trim()}`,
        after: { opensAt, closesAt, durationMin: body.durationMin, questions: questions.length },
        summary: `${b.code} · ${body.title.trim()} · draft · ${plural(questions.length, 'question')} · ${body.durationMin} min · ${windowRange(opensAt, closesAt)}`,
        branchId: b.branchId,
      });
      this.notify.invalidateUsers(tx, [c.userId], [['teaching']]);
      return { id };
    });
  }

  async update(id: string, body: TestBody): Promise<TeachTestDetail> {
    const { t } = await this.mine(id);
    if (t.status !== 'draft') throw conflict('Published tests cannot be edited — unpublish it first (only possible before anyone starts)', 'TEST_NOT_DRAFT');
    const b = await this.shared.myBatch(body.batchId);
    const { opensAt, closesAt } = this.timing(body);
    const questions = this.cleanQuestions(body);
    await this.db.tx(async (tx) => {
      const [locked] = await tx.select({ status: s.onlineTest.status }).from(s.onlineTest).where(eq(s.onlineTest.id, id)).for('update');
      if (locked?.status !== 'draft') throw conflict('This test was published meanwhile — reload', 'TEST_NOT_DRAFT');
      await tx
        .update(s.onlineTest)
        .set({
          batchId: b.id,
          branchId: b.branchId,
          title: body.title.trim(),
          instructions: body.instructions?.trim() || null,
          opensAt,
          closesAt,
          durationMin: body.durationMin,
          shuffleQuestions: body.shuffleQuestions,
          shuffleOptions: body.shuffleOptions,
          negativeMark: body.negativeMark,
          resultMode: body.resultMode,
        })
        .where(eq(s.onlineTest.id, id));
      await tx.delete(s.onlineTestQuestion).where(eq(s.onlineTestQuestion.testId, id));
      if (questions.length) await tx.insert(s.onlineTestQuestion).values(questions.map((q) => ({ ...q, testId: id })));
      await this.audit.log(tx, {
        action: 'Online test edited',
        kind: 'update',
        entityType: 'online_test',
        entityId: id,
        entityLabel: `${b.code} · ${body.title.trim()}`,
        before: { title: t.title, opensAt: t.opensAt, closesAt: t.closesAt, durationMin: t.durationMin },
        after: { title: body.title.trim(), opensAt, closesAt, durationMin: body.durationMin, questions: questions.length },
        summary: `${b.code} · ${body.title.trim()} · ${windowRange(t.opensAt, t.closesAt)} → ${windowRange(opensAt, closesAt)} · ${plural(questions.length, 'question')}`,
        branchId: b.branchId,
      });
      this.notify.invalidateUsers(tx, [ctx().userId], [['teaching']]);
    });
    return this.get(id);
  }

  async remove(id: string): Promise<void> {
    const { t, b } = await this.mine(id);
    if (t.status !== 'draft') throw conflict('Only drafts can be deleted — unpublish the test first', 'TEST_NOT_DRAFT');
    await this.db.tx(async (tx) => {
      await tx.delete(s.onlineTest).where(and(eq(s.onlineTest.id, id), eq(s.onlineTest.status, 'draft')));
      await this.audit.log(tx, {
        action: 'Online test deleted',
        kind: 'delete',
        entityType: 'online_test',
        entityId: id,
        entityLabel: `${b.code} · ${t.title}`,
        summary: `${b.code} · ${t.title} · draft deleted`,
        branchId: t.branchId,
      });
      this.notify.invalidateUsers(tx, [ctx().userId], [['teaching']]);
    });
  }

  /* ───────────── Publish / unpublish / extend ───────────── */

  async publish(id: string): Promise<{ notified: number }> {
    const { t, b } = await this.mine(id);
    if (t.status !== 'draft') throw conflict('This test is already published', 'TEST_NOT_DRAFT');
    const qs = await this.questions(this.db.db, [t.id]);
    const problems = questionProblems(qs);
    if (problems.length) throw invalid(`Fix before publishing: ${problems.slice(0, 3).join(' · ')}${problems.length > 3 ? ` (+${problems.length - 3} more)` : ''}`);
    if (t.closesAt.getTime() <= Date.now()) throw invalid(`The closing time (${at(t.closesAt)}) has passed — pick a later one`, { closesDate: 'In the past' });
    const max = qs.reduce((acc, q) => acc + q.marks, 0);
    return this.db.tx(async (tx) => {
      const [u] = await tx
        .update(s.onlineTest)
        .set({ status: 'published', publishedAt: new Date() })
        .where(and(eq(s.onlineTest.id, id), eq(s.onlineTest.status, 'draft')))
        .returning({ id: s.onlineTest.id });
      if (!u) throw conflict('This test is already published', 'TEST_NOT_DRAFT');
      const userIds = await this.shared.batchStudentUserIds(tx, t.batchId);
      const live = t.opensAt.getTime() <= Date.now();
      await this.notify.notify(tx, {
        userIds,
        category: 'exam_schedule',
        title: `${live ? 'Test open now' : 'New test'} · ${b.code}`,
        body: `${t.title} · ${live ? `open until ${at(t.closesAt)}` : `opens ${at(t.opensAt)}`} · ${t.durationMin} min · ${plural(max, 'mark')}`,
        link: `/student/tests/${t.id}`,
        entityType: 'online_test',
        entityId: t.id,
        whatsapp: {
          template: 'online_test_published',
          body: `Exatech: online test "${t.title}" (${b.code}) ${live ? 'is open now' : `opens ${at(t.opensAt)}`} until ${at(t.closesAt)} · ${t.durationMin} min. Take it from the student portal → Tests.`,
        },
      });
      await this.events.emit(tx, 'OnlineTestPublished', { testId: t.id, batchId: t.batchId, branchId: t.branchId, opensAt: t.opensAt.toISOString(), closesAt: t.closesAt.toISOString() });
      await this.audit.log(tx, {
        action: 'Online test published',
        kind: 'publish',
        entityType: 'online_test',
        entityId: t.id,
        entityLabel: `${b.code} · ${t.title}`,
        after: { opensAt: t.opensAt, closesAt: t.closesAt, questions: qs.length, max },
        summary: `${b.code} · ${t.title} · ${windowRange(t.opensAt, t.closesAt)} · ${t.durationMin} min · ${plural(qs.length, 'question')} · ${plural(userIds.length, 'student')} notified`,
        branchId: t.branchId,
      });
      this.notify.invalidate(tx, t.branchId, [['teaching'], ['portal']]);
      return { notified: userIds.length };
    });
  }

  async unpublish(id: string): Promise<void> {
    const { t, b } = await this.mine(id);
    if (t.status !== 'published') throw conflict('This test is not published', 'TEST_NOT_PUBLISHED');
    await this.db.tx(async (tx) => {
      const [{ n } = { n: 0 }] = await tx.select({ n: sql<number>`count(*)::int` }).from(s.onlineTestAttempt).where(eq(s.onlineTestAttempt.testId, id));
      if (Number(n) > 0) throw conflict(`${plural(Number(n), 'student has', 'students have')} already started — the test can no longer be unpublished`, 'TEST_STARTED');
      await tx.update(s.onlineTest).set({ status: 'draft', publishedAt: null }).where(eq(s.onlineTest.id, id));
      await this.notify.notify(tx, {
        userIds: await this.shared.batchStudentUserIds(tx, t.batchId),
        category: 'exam_schedule',
        title: `Test withdrawn · ${b.code}`,
        body: `${t.title} was taken down for changes — you will be notified when it is back`,
        link: '/student/tests',
        entityType: 'online_test',
        entityId: t.id,
      });
      await this.audit.log(tx, {
        action: 'Online test unpublished',
        kind: 'update',
        entityType: 'online_test',
        entityId: t.id,
        entityLabel: `${b.code} · ${t.title}`,
        before: { status: 'published' },
        after: { status: 'draft' },
        summary: `${b.code} · ${t.title} · published → draft (no attempts yet)`,
        branchId: t.branchId,
      });
      this.notify.invalidate(tx, t.branchId, [['teaching'], ['portal']]);
    });
  }

  async extend(id: string, closesDate: string, closesTime: string): Promise<void> {
    const { t, b } = await this.mine(id);
    if (t.status !== 'published') throw conflict('Only published tests can be extended — edit the draft instead', 'TEST_NOT_PUBLISHED');
    if (!isValidISODate(closesDate)) throw invalid('Pick a valid date', { closesDate: 'Invalid date' });
    const closesAt = istDateTime(closesDate, closesTime);
    if (closesAt.getTime() <= t.closesAt.getTime()) throw invalid(`Pick a time after the current close (${at(t.closesAt)})`, { closesDate: 'Not later' });
    if (closesAt.getTime() <= Date.now()) throw invalid('Pick a closing time in the future', { closesDate: 'In the past' });
    if (t.resultsReleasedAt) throw conflict('Results are already released — the test cannot be reopened', 'RESULTS_RELEASED');
    await this.db.tx(async (tx) => {
      await tx.update(s.onlineTest).set({ closesAt }).where(eq(s.onlineTest.id, id));
      await this.notify.notify(tx, {
        userIds: await this.shared.batchStudentUserIds(tx, t.batchId),
        category: 'exam_schedule',
        title: `Test extended · ${b.code}`,
        body: `${t.title} · now open until ${at(closesAt)}`,
        link: `/student/tests/${t.id}`,
        entityType: 'online_test',
        entityId: t.id,
      });
      await this.audit.log(tx, {
        action: 'Online test extended',
        kind: 'update',
        entityType: 'online_test',
        entityId: t.id,
        entityLabel: `${b.code} · ${t.title}`,
        before: { closesAt: t.closesAt },
        after: { closesAt },
        summary: `${b.code} · ${t.title} · closes ${at(t.closesAt)} → ${at(closesAt)}`,
        branchId: t.branchId,
      });
      this.notify.invalidate(tx, t.branchId, [['teaching'], ['portal']]);
    });
  }

  /* ───────────── Results ───────────── */

  async results(id: string): Promise<TeachTestResults> {
    const { t, b } = await this.mine(id);
    const now = new Date();
    const [qs, atts, roster] = await Promise.all([this.questions(this.db.db, [t.id]), this.attempts(this.db.db, [t.id]), this.shared.roster(t.batchId)]);
    const key = scored(qs);
    const max = key.reduce((acc, q) => acc + q.marks, 0);
    const state = testState(t, now);
    const byEnrollment = new Map(atts.map((a) => [a.enrollmentId, a]));
    // Students who left the batch after attempting still appear.
    const extra = atts.filter((a) => !roster.some((r) => r.enrollmentId === a.enrollmentId)).map((a) => a.enrollmentId);
    const others = extra.length
      ? await this.db.db
          .select({ enrollmentId: s.enrollment.id, name: s.student.name, admissionNo: s.student.admissionNo })
          .from(s.enrollment)
          .innerJoin(s.student, eq(s.student.id, s.enrollment.studentId))
          .where(inArray(s.enrollment.id, extra))
      : [];
    const people = [...roster.map((r) => ({ enrollmentId: r.enrollmentId, name: r.name, admissionNo: r.admissionNo })), ...others];

    const rows = people.map((p): TeachTestResultRow => {
      const a = byEnrollment.get(p.enrollmentId);
      if (!a) {
        return {
          ...p,
          state: 'not_started',
          stateLabel: state === 'closed' ? 'Missed' : 'Not started',
          tagVariant: state === 'closed' ? 'ink' : 'neutral',
          score: null,
          pct: null,
          correct: 0,
          wrong: 0,
          unanswered: 0,
          line: null,
        };
      }
      const sc = scoreAttempt(key, a.answers, t.negativeMark);
      const finished = attemptFinished(a, now);
      const auto = finished && (a.autoSubmitted || !a.submittedAt);
      const st: AttemptState = !finished ? 'in_progress' : auto ? 'auto_submitted' : 'submitted';
      const endAt = a.submittedAt ?? a.deadlineAt;
      const mins = Math.max(1, Math.round((endAt.getTime() - a.startedAt.getTime()) / 60_000));
      return {
        ...p,
        state: st,
        stateLabel: st === 'in_progress' ? 'In progress' : st === 'auto_submitted' ? 'Time up' : 'Submitted',
        tagVariant: st === 'in_progress' ? 'outline' : 'accent',
        score: finished ? sc.score : null,
        pct: finished ? sc.pct : null,
        correct: sc.correct,
        wrong: sc.wrong,
        unanswered: sc.unanswered,
        line: finished
          ? `${st === 'auto_submitted' ? 'Auto-submitted' : 'Submitted'} ${at(endAt)} · ${plural(mins, 'min')}`
          : `Started ${toISTTime(a.startedAt)} · ${plural(Object.keys(a.answers).length, 'answer')} so far · ends ${toISTTime(a.deadlineAt)}`,
      };
    });
    const rank: Record<AttemptState, number> = { in_progress: 0, submitted: 1, auto_submitted: 1, not_started: 2 };
    rows.sort((x, y) => rank[x.state] - rank[y.state] || (y.score ?? -1) - (x.score ?? -1) || x.name.localeCompare(y.name));

    const done = rows.filter((r) => r.score !== null);
    const scores = done.map((r) => r.score!);
    const avg = scores.length ? scores.reduce((acc, x) => acc + x, 0) / scores.length : null;
    const finishedAttempts = atts.filter((a) => attemptFinished(a, now));
    const questions = qs.map((q, i) => {
      const picks = q.options.map(() => 0);
      let answered = 0;
      let right = 0;
      for (const a of finishedAttempts) {
        const v = a.answers[q.id];
        if (v === undefined || v === null) continue;
        answered++;
        if (v >= 0 && v < picks.length) picks[v]!++;
        if (v === q.correctIndex) right++;
      }
      return {
        id: q.id,
        n: i + 1,
        prompt: q.prompt,
        answered,
        correctPct: finishedAttempts.length ? Math.round((right / finishedAttempts.length) * 100) : null,
        options: q.options.map((text, oi) => ({ label: optionLetter(oi), text, picks: picks[oi] ?? 0, correct: oi === q.correctIndex })),
      };
    });

    const everyoneDone = rows.every((r) => r.state === 'submitted' || r.state === 'auto_submitted');
    const released = !!t.resultsReleasedAt;
    let releaseBlocked: string | null = null;
    if (t.resultMode === 'on_submit') releaseBlocked = null;
    else if (released) releaseBlocked = `Released ${at(t.resultsReleasedAt!)}`;
    else if (t.status !== 'published') releaseBlocked = 'Publish the test first';
    else if (state !== 'closed' && !everyoneDone) releaseBlocked = `Results can be released once the test closes (${at(t.closesAt)}) or everyone has submitted`;
    else if (!finishedAttempts.length) releaseBlocked = 'Nobody has taken the test';
    let copyBlocked: string | null = null;
    if (t.examId) copyBlocked = 'Scores are already in Marks';
    else if (state !== 'closed') copyBlocked = `Scores can be copied to Marks after the test closes (${at(t.closesAt)})`;

    return {
      id: t.id,
      title: t.title,
      batchCode: b.code,
      state,
      kicker: `${b.code} · ${state === 'closed' ? `closed ${at(t.closesAt)}` : state === 'live' ? `open until ${at(t.closesAt)}` : windowRange(t.opensAt, t.closesAt)} · out of ${max}`,
      max,
      summary: {
        attempted: atts.length,
        submitted: finishedAttempts.length,
        inProgress: atts.length - finishedAttempts.length,
        total: people.length,
        avg: avg === null ? null : Math.round(avg * 100) / 100,
        high: scores.length ? Math.max(...scores) : null,
        low: scores.length ? Math.min(...scores) : null,
        avgPct: avg === null || max === 0 ? null : Math.round((avg / max) * 100),
      },
      resultsReleased: released,
      resultMode: t.resultMode,
      canRelease: t.resultMode === 'on_release' && !released && releaseBlocked === null,
      releaseBlocked,
      canCopyToMarks: copyBlocked === null,
      copyBlocked,
      examId: t.examId,
      rows,
      questions,
    };
  }

  async release(id: string): Promise<{ notified: number }> {
    const r = await this.results(id);
    if (!r.canRelease) throw invalid(r.releaseBlocked ?? 'Results are shown to students as they submit — nothing to release');
    const { t, b } = await this.mine(id);
    const [qs, atts] = await Promise.all([this.questions(this.db.db, [t.id]), this.attempts(this.db.db, [t.id])]);
    const key = scored(qs);
    return this.db.tx(async (tx) => {
      const [u] = await tx
        .update(s.onlineTest)
        .set({ resultsReleasedAt: new Date() })
        .where(and(eq(s.onlineTest.id, id), sql`${s.onlineTest.resultsReleasedAt} is null`))
        .returning({ id: s.onlineTest.id });
      if (!u) throw conflict('Results are already released', 'RESULTS_RELEASED');
      const users = await this.shared.guardians(atts.map((a) => a.enrollmentId));
      let notified = 0;
      for (const a of atts) {
        const userId = users.find((x) => x.enrollmentId === a.enrollmentId)?.studentUserId;
        if (!userId) continue;
        const sc = scoreAttempt(key, a.answers, t.negativeMark);
        await this.notify.notify(tx, {
          userIds: [userId],
          category: 'marks',
          title: `Test results · ${t.title}`,
          body: `${b.code} · ${fmt(sc.score)} / ${sc.max} · ${sc.correct} correct, ${sc.wrong} wrong, ${sc.unanswered} unanswered`,
          link: `/student/tests/${t.id}`,
          entityType: 'online_test',
          entityId: t.id,
        });
        notified++;
      }
      await this.events.emit(tx, 'OnlineTestResultsReleased', { testId: t.id, batchId: t.batchId, branchId: t.branchId });
      await this.audit.log(tx, {
        action: 'Online test results released',
        kind: 'publish',
        entityType: 'online_test',
        entityId: t.id,
        entityLabel: `${b.code} · ${t.title}`,
        after: { released: notified, avg: r.summary.avg },
        summary: `${b.code} · ${t.title} · results released to ${plural(notified, 'student')}${r.summary.avg !== null ? ` · avg ${fmt(r.summary.avg)} / ${r.max}` : ''}`,
        branchId: t.branchId,
      });
      this.notify.invalidate(tx, t.branchId, [['teaching'], ['portal']]);
      return { notified };
    });
  }

  /**
   * Copy final scores into a new draft exam (one component, max = test marks)
   * so they flow through the normal two-step marks publishing (PRD §12):
   * students and parents see them in Marks only after a Branch Admin publishes.
   */
  async copyToMarks(id: string): Promise<{ examId: string; filled: number }> {
    const r = await this.results(id);
    if (!r.canCopyToMarks) throw invalid(r.copyBlocked ?? 'Scores cannot be copied yet');
    const { t, b } = await this.mine(id);
    const c = ctx();
    return this.db.tx(async (tx) => {
      const [locked] = await tx.select({ examId: s.onlineTest.examId }).from(s.onlineTest).where(eq(s.onlineTest.id, id)).for('update');
      if (locked?.examId) throw conflict('Scores are already in Marks', 'ALREADY_COPIED');
      const [dup] = await tx
        .select({ id: s.exam.id })
        .from(s.exam)
        .where(and(eq(s.exam.batchId, t.batchId), sql`lower(${s.exam.name}) = ${t.title.toLowerCase()}`));
      if (dup) throw conflict(`An exam called "${t.title}" already exists for ${b.code} — rename the existing exam in Marks first`, 'DUPLICATE_EXAM');
      const date = toISTDate(t.closesAt);
      const [exam] = await tx
        .insert(s.exam)
        .values({ batchId: t.batchId, branchId: t.branchId, teacherUserId: c.userId, name: t.title, date, startTime: toISTTime(t.opensAt), status: 'draft' })
        .returning({ id: s.exam.id });
      const examId = exam!.id;
      const [comp] = await tx.insert(s.examComponent).values({ examId, position: 0, name: 'Online MCQ', maxMarks: r.max }).returning({ id: s.examComponent.id });
      const roster = await this.shared.roster(t.batchId, tx);
      const scoreBy = new Map(r.rows.map((x) => [x.enrollmentId, x.score]));
      if (roster.length) {
        await tx.insert(s.mark).values(roster.map((p) => ({ examId, examComponentId: comp!.id, enrollmentId: p.enrollmentId, value: scoreBy.get(p.enrollmentId) ?? null, updatedBy: c.userId })));
      }
      const filled = roster.filter((p) => scoreBy.get(p.enrollmentId) != null).length;
      await tx.update(s.onlineTest).set({ examId }).where(eq(s.onlineTest.id, id));
      await this.audit.log(tx, {
        action: 'Online test copied to marks',
        kind: 'create',
        entityType: 'exam',
        entityId: examId,
        entityLabel: `${b.code}/${t.title}`,
        after: { testId: t.id, max: r.max, filled },
        summary: `${b.code} · ${t.title} · draft exam created from online test · ${filled} of ${plural(roster.length, 'score')} filled (blank = did not take it) · out of ${r.max}`,
        branchId: t.branchId,
      });
      this.notify.invalidateUsers(tx, [c.userId], [['teaching']]);
      return { examId, filled };
    });
  }
}
