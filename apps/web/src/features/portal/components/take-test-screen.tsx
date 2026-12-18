'use client';

import { portalTestsContract, type StudentTest } from '@exatech/contracts';
import { Button, Card, CardTitle, cn, Dialog, Issue, Kicker, Skeleton, Tag, toast } from '@exatech/ui';
import { useQueryClient } from '@tanstack/react-query';
import Link from 'next/link';
import { useCallback, useEffect, useRef, useState } from 'react';
import { useMe } from '@/components/me-context';
import { ApiError, callApi, keyFor } from '@/lib/api';
import { invalidatePrefixes, useApi, useApiMutation } from '@/lib/hooks';
import { LoadError } from './parts';

const fmt = (n: number) => String(Math.round(n * 100) / 100);

function clock(ms: number): string {
  const s = Math.max(0, Math.ceil(ms / 1000));
  const h = Math.floor(s / 3600);
  const m = Math.floor((s % 3600) / 60);
  const sec = s % 60;
  const mm = String(m).padStart(h ? 2 : 1, '0');
  return `${h ? `${h}:` : ''}${mm}:${String(sec).padStart(2, '0')}`;
}

/** Student · Test — rules and start, the timed attempt (answers save per tap), submit, then score and review. */
export function TakeTestScreen({ testId }: { testId: string }) {
  const { data, error, isPending, refetch } = useApi(portalTestsContract.get, { params: { id: testId } }, { staleTime: 0 });
  if (error && !data) return <LoadError what="the test" error={error} onRetry={() => void refetch()} />;
  if (isPending || !data) {
    return (
      <>
        <Skeleton className="h-14" />
        <Skeleton className="h-[220px]" />
      </>
    );
  }
  return (
    <>
      <div data-screen-label="Student · Test" className="min-w-0">
        <Kicker>
          <Link href="/student/tests" className="no-underline">
            Tests
          </Link>{' '}
          · {data.batchCode} · {data.line}
        </Kicker>
        <h2 className="m-0 text-[28px] leading-[1.12] tracking-[-0.015em]">{data.title}</h2>
      </div>
      {data.attempt ? <Attempt key={String(data.attempt.startedAt)} t={data} /> : data.state === 'submitted' ? <Result t={data} /> : <Intro t={data} />}
    </>
  );
}

function useSetTest(testId: string) {
  const qc = useQueryClient();
  return useCallback(
    async (view: StudentTest) => {
      qc.setQueryData(keyFor(portalTestsContract.get, { params: { id: testId } }), view);
      await invalidatePrefixes(qc, [['portal', 'tests']]);
    },
    [qc, testId],
  );
}

/* ───────────────────────── Before starting ───────────────────────── */

function Intro({ t }: { t: StudentTest }) {
  const me = useMe();
  const setTest = useSetTest(t.id);
  const [confirm, setConfirm] = useState(false);
  const start = useApiMutation(portalTestsContract.start, {
    toastError: true,
    onSuccess: (view) => {
      setConfirm(false);
      void setTest(view);
    },
    onError: () => setConfirm(false),
  });
  return (
    <>
      <Card tone="white" className="p-3.5 gap-2">
        <div className="flex justify-between gap-2 items-start">
          <Kicker>{t.windowLabel}</Kicker>
          <Tag variant={t.tagVariant} className="flex-none">
            {t.stateLabel}
          </Tag>
        </div>
        <div className="grid grid-cols-3 gap-2 text-center border-y border-divider py-2.5">
          <div>
            <div className="font-heading font-semibold text-2xl tabular">{t.questionCount}</div>
            <div className="text-[11px] text-neutral-600">questions</div>
          </div>
          <div>
            <div className="font-heading font-semibold text-2xl tabular">{t.durationMin}</div>
            <div className="text-[11px] text-neutral-600">minutes</div>
          </div>
          <div>
            <div className="font-heading font-semibold text-2xl tabular">{t.maxMarks}</div>
            <div className="text-[11px] text-neutral-600">marks</div>
          </div>
        </div>
        {t.instructions && <div className="text-[13px] whitespace-pre-line">{t.instructions}</div>}
        <ul className="m-0 pl-4 grid gap-1 text-[13px] text-neutral-700">
          {t.rules.map((r) => (
            <li key={r}>{r}</li>
          ))}
        </ul>
      </Card>
      {t.blockedReason && <Issue kind="blocked">{t.blockedReason}</Issue>}
      {t.action === 'start' && !me.readOnly && (
        <Button variant="primary" size="xl" blueprint onClick={() => setConfirm(true)} data-testid="start-test">
          Start test
        </Button>
      )}
      {me.readOnly && <div className="text-xs text-neutral-600">Read-only view — starting the test is disabled.</div>}
      <Dialog
        open={confirm}
        onOpenChange={setConfirm}
        kicker={`${t.durationMin} minutes · one attempt`}
        title="Start the test now?"
        width={400}
        footer={
          <>
            <Button variant="secondary" size="lg" onClick={() => setConfirm(false)}>
              Not yet
            </Button>
            <Button variant="primary" size="lg" loading={start.isPending} onClick={() => start.mutate({ params: { id: t.id } })} data-testid="confirm-start">
              Start
            </Button>
          </>
        }
      >
        <div className="text-[13px] text-neutral-700">The timer starts as soon as you tap Start and keeps running even if you leave this page. Make sure your connection is steady.</div>
      </Dialog>
    </>
  );
}

/* ───────────────────────── The attempt ───────────────────────── */

type SaveState = 'saving' | 'saved' | 'error';

function Attempt({ t }: { t: StudentTest }) {
  const a = t.attempt!;
  const me = useMe();
  const setTest = useSetTest(t.id);
  // Server clock offset, so the countdown is right even if the phone's clock is wrong.
  const offset = useRef(Date.parse(String(a.serverNow)) - Date.now());
  const deadline = Date.parse(String(a.deadlineAt));
  const [now, setNow] = useState(() => Date.now() + offset.current);
  const [answers, setAnswers] = useState<Record<string, number>>(() => ({ ...a.answers }));
  const [status, setStatus] = useState<Record<string, SaveState>>({});
  const [confirm, setConfirm] = useState(false);
  const seqs = useRef<Record<string, number>>({});
  const submitted = useRef(false);

  const submit = useApiMutation(portalTestsContract.submit, {
    toastError: false,
    success: (v) => (v.result ? `Submitted · ${fmt(v.result.score)} / ${v.result.max}` : 'Submitted'),
    onSuccess: (view) => {
      setConfirm(false);
      void setTest(view);
    },
    onError: (e) => {
      submitted.current = false;
      toast.error(e.message);
    },
  });

  const doSubmit = useCallback(() => {
    if (submitted.current) return;
    submitted.current = true;
    submit.mutate({ params: { id: t.id } });
  }, [submit, t.id]);

  const remaining = deadline - now;
  useEffect(() => {
    const iv = setInterval(() => setNow(Date.now() + offset.current), 1000);
    return () => clearInterval(iv);
  }, []);
  useEffect(() => {
    if (remaining <= 0 && !submitted.current && !me.readOnly) {
      toast('Time is up — submitting your answers');
      doSubmit();
    }
  }, [remaining, doSubmit, me.readOnly]);

  const save = async (questionId: string, option: number | null) => {
    const seq = (seqs.current[questionId] ?? 0) + 1;
    seqs.current[questionId] = seq;
    setStatus((s) => ({ ...s, [questionId]: 'saving' }));
    try {
      await callApi(portalTestsContract.answer, { params: { id: t.id }, body: { questionId, option } });
      if (seqs.current[questionId] === seq) setStatus((s) => ({ ...s, [questionId]: 'saved' }));
    } catch (e) {
      if (seqs.current[questionId] !== seq) return;
      setStatus((s) => ({ ...s, [questionId]: 'error' }));
      if (e instanceof ApiError && (e.code === 'TIME_UP' || e.code === 'ALREADY_SUBMITTED')) doSubmit();
    }
  };

  const choose = (questionId: string, key: number) => {
    if (me.readOnly || submitted.current) return;
    setAnswers((x) => ({ ...x, [questionId]: key }));
    void save(questionId, key);
  };
  const clear = (questionId: string) => {
    setAnswers((x) => {
      const { [questionId]: _drop, ...rest } = x;
      return rest;
    });
    void save(questionId, null);
  };

  const answered = a.questions.filter((q) => answers[q.id] !== undefined).length;
  const unanswered = a.questions.length - answered;
  const failed = a.questions.filter((q) => status[q.id] === 'error');
  const low = remaining < 60_000;

  return (
    <>
      <div className={cn('sticky top-14 z-10 -mx-4 px-4 py-2 border-b flex items-center justify-between gap-3', low ? 'bg-ink text-white border-ink' : 'bg-white border-divider')} data-testid="test-timer-bar">
        <div className="min-w-0">
          <div className={cn('text-[10px] tracking-[0.1em] uppercase', low ? 'text-white/80' : 'text-neutral-600')}>Time left</div>
          <div className="font-heading font-semibold text-2xl leading-none tabular" role="timer" aria-label={`Time left ${clock(remaining)}`} data-testid="test-timer">
            {clock(remaining)}
          </div>
        </div>
        <div className="text-right">
          <div className={cn('text-[10px] tracking-[0.1em] uppercase', low ? 'text-white/80' : 'text-neutral-600')}>Answered</div>
          <div className="font-heading font-semibold text-xl leading-none tabular" data-testid="test-answered">
            {answered} / {a.questions.length}
          </div>
        </div>
      </div>

      <nav aria-label="Questions" className="flex flex-wrap gap-1.5">
        {a.questions.map((q) => (
          <button
            key={q.id}
            type="button"
            onClick={() => document.getElementById(`q-${q.n}`)?.scrollIntoView({ behavior: 'smooth', block: 'center' })}
            className={cn(
              'w-10 h-10 grid place-items-center border font-heading font-semibold text-sm tabular cursor-pointer',
              status[q.id] === 'error' ? 'bg-ink text-white border-ink' : answers[q.id] !== undefined ? 'bg-accent text-white border-accent' : 'bg-white border-divider',
            )}
            aria-label={`Question ${q.n}${answers[q.id] !== undefined ? ' (answered)' : ''}`}
          >
            {q.n}
          </button>
        ))}
      </nav>

      {a.questions.map((q) => {
        const st = status[q.id];
        return (
          <Card key={q.id} id={`q-${q.n}`} tone="white" className="p-3.5 gap-2 scroll-mt-28" data-testid="test-question">
            <div className="flex justify-between gap-2">
              <Kicker>
                Question {q.n} of {a.questions.length}
              </Kicker>
              <span className="text-xs text-neutral-600">
                {q.marks} mark{q.marks === 1 ? '' : 's'}
              </span>
            </div>
            <CardTitle className="text-base whitespace-pre-line">{q.prompt}</CardTitle>
            <div role="radiogroup" aria-label={`Question ${q.n}`} className="grid gap-1.5">
              {q.options.map((o) => {
                const on = answers[q.id] === o.key;
                return (
                  <button
                    key={o.key}
                    type="button"
                    role="radio"
                    aria-checked={on}
                    disabled={me.readOnly}
                    onClick={() => choose(q.id, o.key)}
                    className={cn(
                      'flex items-center gap-2.5 min-h-12 px-2.5 py-2 border text-left text-sm cursor-pointer transition-colors focus-visible:outline-2 focus-visible:outline-accent font-[inherit] text-[inherit]',
                      on ? 'border-accent bg-accent-100' : 'border-divider bg-white hover:bg-ink/5',
                    )}
                  >
                    <span className={cn('w-8 h-8 flex-none grid place-items-center font-heading font-semibold text-sm border', on ? 'bg-accent text-white border-accent' : 'border-divider text-neutral-700')}>{o.label}</span>
                    <span className="flex-1 min-w-0">{o.text}</span>
                  </button>
                );
              })}
            </div>
            <div className="flex justify-between items-center gap-2 text-xs text-neutral-600 min-h-6">
              <span data-testid="save-state">{st === 'saving' ? 'Saving…' : st === 'saved' ? 'Saved' : st === 'error' ? '' : answers[q.id] !== undefined ? 'Saved' : 'Not answered'}</span>
              {answers[q.id] !== undefined && !me.readOnly && (
                <button type="button" className="border-0 bg-transparent p-0 font-[inherit] text-accent-800 underline underline-offset-[3px] cursor-pointer min-h-11" onClick={() => clear(q.id)}>
                  Clear answer
                </button>
              )}
            </div>
            {st === 'error' && (
              <Issue kind="blocked">
                Not saved — check your connection.{' '}
                <button type="button" className="border-0 bg-transparent p-0 font-[inherit] underline cursor-pointer" onClick={() => void save(q.id, answers[q.id] ?? null)}>
                  Try again
                </button>
              </Issue>
            )}
          </Card>
        );
      })}

      {!me.readOnly && (
        <Card tone="white" className="p-3.5 gap-2">
          <div className="text-[13px]">
            {unanswered === 0 ? 'All questions answered.' : `${unanswered} question${unanswered === 1 ? '' : 's'} not answered yet.`} You cannot change answers after submitting.
          </div>
          <Button variant="primary" size="xl" blueprint loading={submit.isPending} onClick={() => setConfirm(true)} data-testid="submit-test">
            Submit test
          </Button>
        </Card>
      )}
      <Dialog
        open={confirm}
        onOpenChange={setConfirm}
        kicker={`${clock(remaining)} left`}
        title="Submit your answers?"
        width={400}
        footer={
          <>
            <Button variant="secondary" size="lg" onClick={() => setConfirm(false)}>
              Keep answering
            </Button>
            <Button variant="primary" size="lg" loading={submit.isPending} onClick={doSubmit} data-testid="confirm-submit">
              Submit
            </Button>
          </>
        }
      >
        <div className="grid gap-1.5 text-[13px] text-neutral-700">
          <div>
            {answered} of {a.questions.length} answered.
          </div>
          {unanswered > 0 && <Issue kind="needed">{`${unanswered} unanswered question${unanswered === 1 ? '' : 's'} — they score 0`}</Issue>}
          {failed.length > 0 && <Issue kind="blocked">{`${failed.length} answer${failed.length === 1 ? ' was' : 's were'} not saved — tap Try again on ${failed.length === 1 ? 'it' : 'them'} first`}</Issue>}
          <div>This is your only attempt; answers cannot change after submitting.</div>
        </div>
      </Dialog>
    </>
  );
}

/* ───────────────────────── After submitting ───────────────────────── */

function Result({ t }: { t: StudentTest }) {
  const r = t.result;
  if (!r) {
    return (
      <Card tone="white" className="p-3.5 gap-2" data-testid="test-pending">
        <div className="flex justify-between gap-2">
          <Kicker>Submitted</Kicker>
          <Tag variant={t.tagVariant}>{t.stateLabel}</Tag>
        </div>
        <div className="text-[13px]">{t.pendingNote}</div>
      </Card>
    );
  }
  return (
    <>
      <Card tone="white" className="p-3.5 gap-2" data-testid="test-result">
        <Kicker>Your score</Kicker>
        <div className="font-heading font-semibold text-[40px] leading-none tabular">
          {fmt(r.score)}
          <span className="text-xl text-neutral-600"> / {r.max}</span>
          <span className="text-xl text-neutral-600 ml-2">{r.pct}%</span>
        </div>
        <div className="grid grid-cols-3 gap-2 text-center border-y border-divider py-2">
          <div>
            <div className="font-heading font-semibold text-xl tabular">{r.correct}</div>
            <div className="text-[11px] text-neutral-600">correct</div>
          </div>
          <div>
            <div className="font-heading font-semibold text-xl tabular">{r.wrong}</div>
            <div className="text-[11px] text-neutral-600">wrong</div>
          </div>
          <div>
            <div className="font-heading font-semibold text-xl tabular">{r.unanswered}</div>
            <div className="text-[11px] text-neutral-600">unanswered</div>
          </div>
        </div>
        <div className="text-xs text-neutral-600">{r.line}</div>
        {r.reviewNote && <div className="text-xs text-neutral-700">{r.reviewNote}</div>}
      </Card>
      {r.review?.map((q) => (
        <Card key={q.n} tone="white" className="p-3.5 gap-2" data-testid="review-question">
          <div className="flex justify-between gap-2">
            <Kicker>
              Question {q.n} · {q.marks} mark{q.marks === 1 ? '' : 's'}
            </Kicker>
            <Tag variant={q.outcome === 'correct' ? 'accent' : q.outcome === 'wrong' ? 'ink' : 'neutral'}>{q.outcome === 'correct' ? 'Correct' : q.outcome === 'wrong' ? 'Wrong' : 'Not answered'}</Tag>
          </div>
          <div className="text-sm whitespace-pre-line">{q.prompt}</div>
          <div className="grid gap-1">
            {q.options.map((o) => (
              <div key={o.key} className={cn('flex items-center gap-2 border px-2 py-1.5 text-[13px]', o.correct ? 'border-accent bg-accent-100' : o.chosen ? 'border-ink' : 'border-divider')}>
                <span className={cn('w-6 h-6 grid place-items-center flex-none font-heading font-semibold text-xs', o.correct ? 'bg-accent text-white' : o.chosen ? 'bg-ink text-white' : 'border border-divider')}>{o.label}</span>
                <span className="flex-1 min-w-0">{o.text}</span>
                {o.correct && <span className="text-[11px] text-accent-800 flex-none">Correct answer</span>}
                {o.chosen && !o.correct && <span className="text-[11px] flex-none">Your answer</span>}
              </div>
            ))}
          </div>
          {q.explanation && <div className="text-xs text-neutral-700 bg-surface px-2.5 py-1.5">{q.explanation}</div>}
        </Card>
      ))}
    </>
  );
}
