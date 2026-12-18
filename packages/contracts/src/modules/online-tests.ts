import { z } from 'zod';
import { route, zDate, zId, zInstant, zOk, zTime } from '../route';
import { zTeachBatch, zTeachTag } from './teaching';

/**
 * Online MCQ tests (PRD §7 "Online quizzes": auto-grading, time limit,
 * randomised question order, one attempt).
 *
 * Teacher side (Teaching module, `teaching:marks.enter`, scoped to the
 * teacher's batches): build a test as a draft, publish it to a batch with an
 * open/close window and a duration, watch attempts, release results, copy the
 * scores into a draft exam for the normal marks publishing flow.
 *
 * Student side (Portal module, `portal:student`, own enrollment): list, start
 * (one attempt), answer (saved per tap), submit; the server enforces the
 * deadline and auto-submits when time runs out. Correct answers never reach the
 * browser before the attempt is over and results are visible.
 */

export const TEST_RESULT_MODES = ['on_submit', 'on_release'] as const;
export type TestResultMode = (typeof TEST_RESULT_MODES)[number];
export const TEST_RESULT_MODE_LABEL: Record<TestResultMode, string> = {
  on_submit: 'Right after submitting',
  on_release: 'When I release results',
};

/** draft → scheduled (published, not open yet) → live → closed; cancelled = withdrawn. */
export const TEST_STATES = ['draft', 'scheduled', 'live', 'closed', 'cancelled'] as const;
export type TestState = (typeof TEST_STATES)[number];

/* ───────────────────────── Teacher ───────────────────────── */

export const zTestQuestionInput = z.object({
  prompt: z.string().max(2000),
  options: z.array(z.string().max(500)).max(6),
  correctIndex: z.number().int().min(0).max(5),
  marks: z.number().int().min(1).max(100).default(1),
  explanation: z.string().max(2000).nullable().optional(),
});
export type TestQuestionInput = z.input<typeof zTestQuestionInput>;

/** Create / update a draft. Drafts may be incomplete; publishing checks every question. */
export const zTestInput = z.object({
  batchId: zId,
  title: z.string().trim().min(3, 'At least 3 characters').max(140),
  instructions: z.string().trim().max(4000).nullable().optional(),
  opensDate: zDate,
  opensTime: zTime,
  closesDate: zDate,
  closesTime: zTime,
  durationMin: z.number().int().min(1, 'At least 1 minute').max(300, 'At most 300 minutes'),
  shuffleQuestions: z.boolean().default(true),
  shuffleOptions: z.boolean().default(true),
  negativeMark: z.number().min(0).max(10).default(0),
  resultMode: z.enum(TEST_RESULT_MODES).default('on_release'),
  questions: z.array(zTestQuestionInput).max(200),
});
export type TestInput = z.input<typeof zTestInput>;

export const zTeachTestCard = z.object({
  id: zId,
  batchId: zId,
  batchCode: z.string(),
  title: z.string(),
  state: z.enum(TEST_STATES),
  tag: z.string(),
  tagVariant: zTeachTag,
  /** "DM-A · 10 questions · 20 min · 12 marks" */
  kicker: z.string(),
  /** "Opens Fri 19 Dec 10:00 · closes Sat 20 Dec 18:00" */
  windowLabel: z.string(),
  opensAt: zInstant,
  closesAt: zInstant,
  questions: z.number().int(),
  attempted: z.number().int(),
  submitted: z.number().int(),
  total: z.number().int(),
  pct: z.number().int(),
  /** "8 / 12 submitted · avg 9.5 / 12 · results released" */
  meta: z.string(),
  resultsReleased: z.boolean(),
  resultMode: z.enum(TEST_RESULT_MODES),
  examId: zId.nullable(),
});
export type TeachTestCard = z.output<typeof zTeachTestCard>;

export const zTeachTestDetail = z.object({
  id: zId,
  batchId: zId,
  batchCode: z.string(),
  state: z.enum(TEST_STATES),
  tag: z.string(),
  tagVariant: zTeachTag,
  title: z.string(),
  instructions: z.string().nullable(),
  opensDate: zDate,
  opensTime: zTime,
  closesDate: zDate,
  closesTime: zTime,
  durationMin: z.number().int(),
  shuffleQuestions: z.boolean(),
  shuffleOptions: z.boolean(),
  negativeMark: z.number(),
  resultMode: z.enum(TEST_RESULT_MODES),
  questions: z.array(
    z.object({
      id: zId,
      prompt: z.string(),
      options: z.array(z.string()),
      correctIndex: z.number().int(),
      marks: z.number().int(),
      explanation: z.string().nullable(),
    }),
  ),
  maxMarks: z.number().int(),
  attempts: z.number().int(),
  /** Questions and settings can change only while a draft. */
  editable: z.boolean(),
  /** Lines that block publishing ("Question 3: mark the correct option"). */
  problems: z.array(z.string()),
});
export type TeachTestDetail = z.output<typeof zTeachTestDetail>;

export const ATTEMPT_STATES = ['not_started', 'in_progress', 'submitted', 'auto_submitted'] as const;
export type AttemptState = (typeof ATTEMPT_STATES)[number];

export const zTeachTestResultRow = z.object({
  enrollmentId: zId,
  name: z.string(),
  admissionNo: z.string().nullable(),
  state: z.enum(ATTEMPT_STATES),
  stateLabel: z.string(),
  tagVariant: zTeachTag,
  score: z.number().nullable(),
  pct: z.number().int().nullable(),
  correct: z.number().int(),
  wrong: z.number().int(),
  unanswered: z.number().int(),
  /** "Submitted Thu 18 Dec 10:24 · 14 min" */
  line: z.string().nullable(),
});
export type TeachTestResultRow = z.output<typeof zTeachTestResultRow>;

export const zTeachTestResults = z.object({
  id: zId,
  title: z.string(),
  batchCode: z.string(),
  state: z.enum(TEST_STATES),
  /** "DM-A · closed Sat 20 Dec 18:00 · out of 12" */
  kicker: z.string(),
  max: z.number().int(),
  summary: z.object({
    attempted: z.number().int(),
    submitted: z.number().int(),
    inProgress: z.number().int(),
    total: z.number().int(),
    avg: z.number().nullable(),
    high: z.number().nullable(),
    low: z.number().nullable(),
    avgPct: z.number().int().nullable(),
  }),
  resultsReleased: z.boolean(),
  resultMode: z.enum(TEST_RESULT_MODES),
  canRelease: z.boolean(),
  /** Why release is not possible yet (shown next to the disabled button). */
  releaseBlocked: z.string().nullable(),
  canCopyToMarks: z.boolean(),
  copyBlocked: z.string().nullable(),
  examId: zId.nullable(),
  rows: z.array(zTeachTestResultRow),
  questions: z.array(
    z.object({
      id: zId,
      n: z.number().int(),
      prompt: z.string(),
      answered: z.number().int(),
      correctPct: z.number().int().nullable(),
      options: z.array(z.object({ label: z.string(), text: z.string(), picks: z.number().int(), correct: z.boolean() })),
    }),
  ),
});
export type TeachTestResults = z.output<typeof zTeachTestResults>;

export const teachingTestsContract = {
  list: route({
    method: 'GET',
    path: '/api/teaching/tests',
    query: z.object({ batchId: zId.optional() }),
    response: z.object({ batches: z.array(zTeachBatch), items: z.array(zTeachTestCard), live: z.number().int() }),
  }),
  get: route({ method: 'GET', path: '/api/teaching/tests/:id', response: zTeachTestDetail }),
  create: route({ method: 'POST', path: '/api/teaching/tests', body: zTestInput, response: z.object({ id: zId }) }),
  update: route({ method: 'PUT', path: '/api/teaching/tests/:id', body: zTestInput, response: zTeachTestDetail }),
  remove: route({ method: 'DELETE', path: '/api/teaching/tests/:id', response: zOk }),
  publish: route({ method: 'POST', path: '/api/teaching/tests/:id/publish', response: z.object({ notified: z.number().int() }) }),
  unpublish: route({ method: 'POST', path: '/api/teaching/tests/:id/unpublish', response: zOk }),
  extend: route({
    method: 'POST',
    path: '/api/teaching/tests/:id/extend',
    body: z.object({ closesDate: zDate, closesTime: zTime }),
    response: zOk,
  }),
  results: route({ method: 'GET', path: '/api/teaching/tests/:id/results', response: zTeachTestResults }),
  release: route({ method: 'POST', path: '/api/teaching/tests/:id/release', response: z.object({ notified: z.number().int() }) }),
  copyToMarks: route({ method: 'POST', path: '/api/teaching/tests/:id/copy-to-marks', response: z.object({ examId: zId, filled: z.number().int() }) }),
};

/* ───────────────────────── Student ───────────────────────── */

export const STUDENT_TEST_STATES = ['upcoming', 'open', 'in_progress', 'submitted', 'missed'] as const;
export type StudentTestState = (typeof STUDENT_TEST_STATES)[number];

export const zStudentTestCard = z.object({
  id: zId,
  batchCode: z.string(),
  title: z.string(),
  state: z.enum(STUDENT_TEST_STATES),
  stateLabel: z.string(),
  tagVariant: zTeachTag,
  /** "10 questions · 20 min · 12 marks" */
  line: z.string(),
  /** "Open until Sat 20 Dec 18:00" / "Opens Fri 19 Dec 10:00" */
  windowLabel: z.string(),
  /** "Score 9 / 12 · 75%" once visible. */
  resultLabel: z.string().nullable(),
  action: z.enum(['start', 'resume', 'view']).nullable(),
});
export type StudentTestCard = z.output<typeof zStudentTestCard>;

export const zStudentTestOption = z.object({ key: z.number().int(), label: z.string(), text: z.string() });

export const zStudentTest = zStudentTestCard.extend({
  instructions: z.string().nullable(),
  /** Plain-language rules shown before starting. */
  rules: z.array(z.string()),
  durationMin: z.number().int(),
  questionCount: z.number().int(),
  maxMarks: z.number().int(),
  /** Why the test cannot be started (shown verbatim). */
  blockedReason: z.string().nullable(),
  /** While in progress: shuffled questions without the answer key. */
  attempt: z
    .object({
      startedAt: zInstant,
      deadlineAt: zInstant,
      /** Server clock, so the countdown is right even if the phone's clock is off. */
      serverNow: zInstant,
      questions: z.array(z.object({ id: zId, n: z.number().int(), prompt: z.string(), marks: z.number().int(), options: z.array(zStudentTestOption) })),
      answers: z.record(z.string(), z.number().int()),
    })
    .nullable(),
  /** After the attempt, once results are visible. */
  result: z
    .object({
      score: z.number(),
      max: z.number().int(),
      pct: z.number().int(),
      correct: z.number().int(),
      wrong: z.number().int(),
      unanswered: z.number().int(),
      /** "Submitted Thu 18 Dec 10:24" / "Time ran out — submitted automatically at 10:40" */
      line: z.string(),
      /** Per-question review (after the test closes, so answers are not shared while it is open). */
      review: z
        .array(
          z.object({
            n: z.number().int(),
            prompt: z.string(),
            marks: z.number().int(),
            options: z.array(zStudentTestOption.extend({ correct: z.boolean(), chosen: z.boolean() })),
            outcome: z.enum(['correct', 'wrong', 'unanswered']),
            explanation: z.string().nullable(),
          }),
        )
        .nullable(),
      reviewNote: z.string().nullable(),
    })
    .nullable(),
  /** Submitted but results not visible yet: "Results appear when your teacher releases them". */
  pendingNote: z.string().nullable(),
});
export type StudentTest = z.output<typeof zStudentTest>;

export const portalTestsContract = {
  list: route({
    method: 'GET',
    path: '/api/portal/tests',
    response: z.object({ kicker: z.string(), items: z.array(zStudentTestCard), footer: z.string() }),
  }),
  get: route({ method: 'GET', path: '/api/portal/tests/:id', response: zStudentTest }),
  start: route({ method: 'POST', path: '/api/portal/tests/:id/start', response: zStudentTest }),
  answer: route({
    method: 'PUT',
    path: '/api/portal/tests/:id/answers',
    body: z.object({ questionId: zId, option: z.number().int().min(0).max(5).nullable() }),
    response: z.object({ answered: z.number().int(), savedAt: zInstant }),
  }),
  submit: route({ method: 'POST', path: '/api/portal/tests/:id/submit', response: zStudentTest }),
};
