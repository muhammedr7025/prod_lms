/**
 * Online MCQ tests (PRD §7 "Online quizzes": auto-grading, time limit,
 * randomised question order, one attempt). Pure rules shared by the teacher
 * (Teaching) and student (Portal) sides so both score an attempt the same way.
 */

export const TEST_MIN_OPTIONS = 2;
export const TEST_MAX_OPTIONS = 6;
export const TEST_MAX_QUESTIONS = 200;
export const TEST_MIN_DURATION = 1;
export const TEST_MAX_DURATION = 300;
/** Answers that arrive this long after the deadline still count (network latency on auto-submit). */
export const TEST_ANSWER_GRACE_MS = 30_000;

export type TestWindow = 'upcoming' | 'open' | 'closed';

/** Where "now" sits relative to the window a test can be started in. */
export function testWindow(opensAt: Date, closesAt: Date, now: Date = new Date()): TestWindow {
  if (now.getTime() < opensAt.getTime()) return 'upcoming';
  if (now.getTime() >= closesAt.getTime()) return 'closed';
  return 'open';
}

/** An attempt ends at start + duration, but never after the test closes. */
export function attemptDeadline(startedAt: Date, durationMin: number, closesAt: Date): Date {
  return new Date(Math.min(startedAt.getTime() + durationMin * 60_000, closesAt.getTime()));
}

/** Whether an answer or submit at `at` is still accepted for an attempt ending at `deadline`. */
export function withinDeadline(deadline: Date, at: Date = new Date()): boolean {
  return at.getTime() <= deadline.getTime() + TEST_ANSWER_GRACE_MS;
}

export interface ScoredQuestion {
  id: string;
  correctIndex: number;
  marks: number;
}

/** Chosen option per question id (original option index); missing or null = unanswered. */
export type TestAnswers = Record<string, number | null | undefined>;

export interface TestScore {
  score: number;
  max: number;
  correct: number;
  wrong: number;
  unanswered: number;
  /** Rounded percentage of max (0 when max is 0). */
  pct: number;
}

const round2 = (n: number) => Math.round(n * 100) / 100;

/**
 * Score an attempt: each correct answer earns the question's marks; each wrong
 * answer loses `negativeMark` (0 = no negative marking); unanswered = 0. The
 * total never goes below zero.
 */
export function scoreAttempt(questions: readonly ScoredQuestion[], answers: TestAnswers, negativeMark = 0): TestScore {
  let score = 0;
  let max = 0;
  let correct = 0;
  let wrong = 0;
  let unanswered = 0;
  for (const q of questions) {
    max += q.marks;
    const a = answers[q.id];
    if (a === null || a === undefined) unanswered++;
    else if (a === q.correctIndex) {
      correct++;
      score += q.marks;
    } else {
      wrong++;
      score -= negativeMark;
    }
  }
  score = Math.max(0, round2(score));
  return { score, max, correct, wrong, unanswered, pct: max > 0 ? Math.round((score / max) * 100) : 0 };
}

/** Small deterministic PRNG (mulberry32) seeded from a string. */
function rng(seed: string): () => number {
  let h = 1779033703 ^ seed.length;
  for (let i = 0; i < seed.length; i++) {
    h = Math.imul(h ^ seed.charCodeAt(i), 3432918353);
    h = (h << 13) | (h >>> 19);
  }
  let a = h >>> 0;
  return () => {
    a = (a + 0x6d2b79f5) | 0;
    let t = Math.imul(a ^ (a >>> 15), 1 | a);
    t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}

/** Fisher–Yates shuffle, deterministic for a given seed (returns a new array). */
export function seededShuffle<T>(items: readonly T[], seed: string): T[] {
  const out = [...items];
  const next = rng(seed);
  for (let i = out.length - 1; i > 0; i--) {
    const j = Math.floor(next() * (i + 1));
    [out[i], out[j]] = [out[j]!, out[i]!];
  }
  return out;
}

export interface DraftQuestion {
  prompt: string;
  options: readonly string[];
  correctIndex: number;
  marks: number;
}

/**
 * Problems that block publishing, one line each, naming the question number:
 * "Question 3: add at least 2 options". Empty = ready.
 */
export function questionProblems(questions: readonly DraftQuestion[]): string[] {
  const out: string[] = [];
  if (questions.length === 0) out.push('Add at least one question');
  if (questions.length > TEST_MAX_QUESTIONS) out.push(`A test can have at most ${TEST_MAX_QUESTIONS} questions`);
  questions.forEach((q, i) => {
    const n = `Question ${i + 1}`;
    if (!q.prompt.trim()) out.push(`${n}: write the question`);
    const opts = q.options.map((o) => o.trim());
    const filled = opts.filter(Boolean);
    if (filled.length < TEST_MIN_OPTIONS) out.push(`${n}: add at least ${TEST_MIN_OPTIONS} options`);
    else if (filled.length !== opts.length) out.push(`${n}: remove the empty option`);
    if (opts.length > TEST_MAX_OPTIONS) out.push(`${n}: at most ${TEST_MAX_OPTIONS} options`);
    if (new Set(filled.map((o) => o.toLowerCase())).size !== filled.length) out.push(`${n}: two options are the same`);
    if (!Number.isInteger(q.correctIndex) || q.correctIndex < 0 || q.correctIndex >= opts.length || !opts[q.correctIndex]) out.push(`${n}: mark the correct option`);
    if (!Number.isInteger(q.marks) || q.marks < 1 || q.marks > 100) out.push(`${n}: marks must be a whole number from 1 to 100`);
  });
  return out;
}

/** "A", "B", … for option labels. */
export function optionLetter(i: number): string {
  return String.fromCharCode(65 + i);
}
