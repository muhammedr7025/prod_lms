'use client';

import { teachingTestsContract, type TeachTestResults } from '@exatech/contracts';
import { Bar, Button, Card, cn, EmptyState, Issue, Kicker, Seg, Skeleton, Tag } from '@exatech/ui';
import Link from 'next/link';
import { useRouter } from 'next/navigation';
import { useState } from 'react';
import { useApi, useApiMutation } from '@/lib/hooks';

const fmt = (n: number) => String(Math.round(n * 100) / 100);

/** Teacher · Test results — summary, per-student scores (live while it runs), per-question analysis, release, copy to Marks. */
export function TestResultsScreen({ testId }: { testId: string }) {
  const { data, error, isPending } = useApi(teachingTestsContract.results, { params: { id: testId } }, { refetchInterval: 30_000 });
  const [view, setView] = useState<'students' | 'questions'>('students');
  if (error) return <EmptyState title="Could not load results" body={error.message} />;
  if (isPending || !data) {
    return (
      <>
        <Skeleton className="h-14" />
        <Skeleton className="h-[96px]" />
        <Skeleton className="h-[360px]" />
      </>
    );
  }
  return (
    <>
      <div data-screen-label="Teacher · Test results" className="min-w-0">
        <Kicker>
          <Link href="/teacher/tests" className="no-underline">
            Tests
          </Link>{' '}
          · {data.kicker}
        </Kicker>
        <h2 className="m-0 text-[32px] leading-[1.12] tracking-[-0.015em]">{data.title}</h2>
      </div>
      <Summary r={data} />
      <Actions r={data} />
      <Seg
        full
        size="lg"
        aria-label="View"
        value={view}
        onChange={setView}
        options={[
          { value: 'students', label: `Students · ${data.summary.total}` },
          { value: 'questions', label: `Questions · ${data.questions.length}` },
        ]}
        className="bg-white"
      />
      {view === 'students' ? <Students r={data} /> : <Questions r={data} />}
    </>
  );
}

function Summary({ r }: { r: TeachTestResults }) {
  const s = r.summary;
  return (
    <div className="grid grid-cols-3 gap-2">
      <Card tone="white" className="p-3 gap-0.5">
        <Kicker>Submitted</Kicker>
        <div className="font-heading font-semibold text-[26px] leading-tight tabular" data-testid="results-submitted">
          {s.submitted}
          <span className="text-base text-neutral-600"> / {s.total}</span>
        </div>
        <div className="text-[11px] text-neutral-600">{s.inProgress ? `${s.inProgress} in progress` : `${s.total - s.attempted} not started`}</div>
      </Card>
      <Card tone="white" className="p-3 gap-0.5">
        <Kicker>Average</Kicker>
        <div className="font-heading font-semibold text-[26px] leading-tight tabular">{s.avg === null ? '—' : fmt(s.avg)}</div>
        <div className="text-[11px] text-neutral-600">{s.avgPct === null ? `out of ${r.max}` : `${s.avgPct}% · out of ${r.max}`}</div>
      </Card>
      <Card tone="white" className="p-3 gap-0.5">
        <Kicker>High · low</Kicker>
        <div className="font-heading font-semibold text-[26px] leading-tight tabular">{s.high === null ? '—' : fmt(s.high)}</div>
        <div className="text-[11px] text-neutral-600">{s.low === null ? 'no scores yet' : `lowest ${fmt(s.low)}`}</div>
      </Card>
    </div>
  );
}

function Actions({ r }: { r: TeachTestResults }) {
  const router = useRouter();
  const release = useApiMutation(teachingTestsContract.release, {
    invalidate: [['teaching'], ['portal']],
    success: (d) => `Results released · ${d.notified} student${d.notified === 1 ? '' : 's'} notified`,
  });
  const copy = useApiMutation(teachingTestsContract.copyToMarks, {
    invalidate: [['teaching']],
    success: (d) => `Draft exam created in Marks · ${d.filled} score${d.filled === 1 ? '' : 's'} filled`,
    onSuccess: (d) => router.push(`/teacher/marks?exam=${d.examId}`),
  });
  return (
    <Card tone="white" className="p-3.5 gap-2">
      <div className="flex gap-1.5 flex-wrap">
        {r.resultMode === 'on_release' && (
          <Button variant="primary" size="lg" className="flex-1" disabled={!r.canRelease} loading={release.isPending} onClick={() => release.mutate({ params: { id: r.id } })} data-testid="release-results">
            {r.resultsReleased ? 'Results released' : 'Release results'}
          </Button>
        )}
        {r.examId ? (
          <Link href={`/teacher/marks?exam=${r.examId}`} className="flex-1 inline-flex items-center justify-center font-heading font-semibold text-sm border border-divider min-h-11 px-4 no-underline text-ink hover:bg-ink/7">
            Open in Marks
          </Link>
        ) : (
          <Button size="lg" className="flex-1" disabled={!r.canCopyToMarks} loading={copy.isPending} onClick={() => copy.mutate({ params: { id: r.id } })} data-testid="copy-to-marks">
            Copy scores to Marks
          </Button>
        )}
      </div>
      {r.resultMode === 'on_submit' && <div className="text-xs text-neutral-600">Students see their score as soon as they submit; correct answers show after the test closes.</div>}
      {r.resultMode === 'on_release' && r.releaseBlocked && <div className="text-xs text-neutral-600">{r.releaseBlocked}</div>}
      {!r.examId && r.copyBlocked && <div className="text-xs text-neutral-600">{r.copyBlocked}</div>}
      {!r.examId && r.canCopyToMarks && <div className="text-xs text-neutral-600">Creates a draft exam with these scores; it reaches students and parents only after it is submitted and published, like any exam.</div>}
    </Card>
  );
}

function Students({ r }: { r: TeachTestResults }) {
  return (
    <Card tone="white" pad="none">
      {r.rows.map((row, i) => (
        <div key={row.enrollmentId} className={cn('flex justify-between items-center gap-2.5 px-3.5 py-2.5', i > 0 && 'border-t border-divider')} data-testid="result-row" data-state={row.state}>
          <div className="min-w-0">
            <div className="font-medium text-sm">{row.name}</div>
            <div className="text-[11px] text-neutral-600">
              {row.admissionNo ?? '—'}
              {row.line ? ` · ${row.line}` : ''}
            </div>
            {row.score !== null && (
              <div className="text-[11px] text-neutral-600">
                {row.correct} correct · {row.wrong} wrong · {row.unanswered} unanswered
              </div>
            )}
          </div>
          <div className="flex-none text-right grid justify-items-end gap-0.5">
            {row.score !== null ? (
              <span className="font-heading font-semibold text-lg tabular">
                {fmt(row.score)}
                <span className="text-xs text-neutral-600"> / {r.max}</span>
              </span>
            ) : null}
            <Tag variant={row.tagVariant}>{row.stateLabel}</Tag>
          </div>
        </div>
      ))}
      {r.rows.length === 0 && <EmptyState className="py-6" title="No students in this batch" />}
    </Card>
  );
}

function Questions({ r }: { r: TeachTestResults }) {
  if (r.summary.submitted === 0) {
    return (
      <Card tone="white" pad="none">
        <EmptyState className="py-6" title="No submissions yet" body="How the batch answered each question shows here as attempts finish." />
      </Card>
    );
  }
  return (
    <>
      {r.questions.map((q) => (
        <Card key={q.id} tone={q.correctPct !== null && q.correctPct < 40 ? 'ink' : 'white'} className="p-3.5 gap-2">
          <div className="flex justify-between gap-2">
            <Kicker>Question {q.n}</Kicker>
            <span className="text-xs tabular">{q.correctPct === null ? '—' : `${q.correctPct}% correct`}</span>
          </div>
          <div className="text-sm whitespace-pre-line">{q.prompt}</div>
          <div className="grid gap-1.5">
            {q.options.map((o) => {
              const pct = r.summary.submitted ? Math.round((o.picks / r.summary.submitted) * 100) : 0;
              return (
                <div key={o.label} className="grid gap-0.5">
                  <div className="flex justify-between gap-2 text-xs">
                    <span className={cn('min-w-0', o.correct && 'font-medium text-accent-800')}>
                      {o.label}. {o.text}
                      {o.correct ? ' ✓' : ''}
                    </span>
                    <span className="tabular text-neutral-600 flex-none">{o.picks}</span>
                  </div>
                  <Bar value={pct} height={4} tone={o.correct ? 'accent' : 'muted'} />
                </div>
              );
            })}
          </div>
          {q.correctPct !== null && q.correctPct < 40 && <Issue kind="needed">Most of the batch missed this — worth revisiting in class</Issue>}
        </Card>
      ))}
    </>
  );
}
