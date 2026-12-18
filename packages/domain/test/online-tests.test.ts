import { describe, expect, it } from 'vitest';
import { attemptDeadline, questionProblems, scoreAttempt, seededShuffle, testWindow, withinDeadline } from '../src/online-tests';

const qs = [
  { id: 'a', correctIndex: 0, marks: 1 },
  { id: 'b', correctIndex: 2, marks: 2 },
  { id: 'c', correctIndex: 1, marks: 1 },
  { id: 'd', correctIndex: 3, marks: 1 },
];

describe('online tests · scoring', () => {
  it('awards marks per correct answer and counts wrong / unanswered', () => {
    expect(scoreAttempt(qs, { a: 0, b: 2, c: 0 })).toEqual({ score: 3, max: 5, correct: 2, wrong: 1, unanswered: 1, pct: 60 });
  });
  it('applies negative marking for wrong answers only', () => {
    expect(scoreAttempt(qs, { a: 0, b: 1, c: 0, d: null }, 0.25).score).toBe(0.5);
  });
  it('never goes below zero', () => {
    expect(scoreAttempt(qs, { a: 1, b: 1, c: 0, d: 0 }, 1).score).toBe(0);
  });
  it('scores an empty test as 0 / 0', () => {
    expect(scoreAttempt([], {})).toEqual({ score: 0, max: 0, correct: 0, wrong: 0, unanswered: 0, pct: 0 });
  });
});

describe('online tests · timing', () => {
  const opens = new Date('2026-12-18T04:30:00Z');
  const closes = new Date('2026-12-18T06:30:00Z');
  it('knows the window', () => {
    expect(testWindow(opens, closes, new Date('2026-12-18T04:00:00Z'))).toBe('upcoming');
    expect(testWindow(opens, closes, opens)).toBe('open');
    expect(testWindow(opens, closes, closes)).toBe('closed');
  });
  it('ends an attempt at start + duration, capped at the close', () => {
    expect(attemptDeadline(new Date('2026-12-18T05:00:00Z'), 30, closes).toISOString()).toBe('2026-12-18T05:30:00.000Z');
    expect(attemptDeadline(new Date('2026-12-18T06:15:00Z'), 30, closes).toISOString()).toBe(closes.toISOString());
  });
  it('accepts answers up to 30 s after the deadline', () => {
    const d = new Date('2026-12-18T05:30:00Z');
    expect(withinDeadline(d, new Date('2026-12-18T05:30:20Z'))).toBe(true);
    expect(withinDeadline(d, new Date('2026-12-18T05:30:31Z'))).toBe(false);
  });
});

describe('online tests · shuffle & validation', () => {
  it('shuffles deterministically per seed and keeps every item', () => {
    const items = Array.from({ length: 20 }, (_, i) => i);
    const a = seededShuffle(items, 'attempt-1');
    expect(seededShuffle(items, 'attempt-1')).toEqual(a);
    expect(seededShuffle(items, 'attempt-2')).not.toEqual(a);
    expect([...a].sort((x, y) => x - y)).toEqual(items);
  });
  it('names the question that blocks publishing', () => {
    expect(questionProblems([])).toEqual(['Add at least one question']);
    expect(
      questionProblems([
        { prompt: 'What is SEO?', options: ['Search', 'Social'], correctIndex: 0, marks: 1 },
        { prompt: ' ', options: ['Only one'], correctIndex: 1, marks: 0 },
        { prompt: 'Dup?', options: ['Yes', 'yes'], correctIndex: 0, marks: 1 },
      ]),
    ).toEqual(['Question 2: write the question', 'Question 2: add at least 2 options', 'Question 2: mark the correct option', 'Question 2: marks must be a whole number from 1 to 100', 'Question 3: two options are the same']);
  });
});
