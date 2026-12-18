'use client';

import { teachingTestsContract, type TeachTestCard } from '@exatech/contracts';
import { Bar, Button, Card, CardMeta, CardTitle, EmptyState, Kicker, Seg, Skeleton, Tag } from '@exatech/ui';
import dynamic from 'next/dynamic';
import Link from 'next/link';
import { useState } from 'react';
import { useApi } from '@/lib/hooks';
import { ScreenHeader } from './parts';

/** Opened by a tap — not needed for the first paint. */
const ExtendTestDialog = dynamic(() => import('./test-dialogs').then((m) => m.ExtendTestDialog), { ssr: false });

const linkBtn = 'inline-flex items-center justify-center gap-1.5 font-heading font-semibold text-sm leading-tight border min-h-11 px-4 no-underline transition-colors';

/** Teacher · Tests — online MCQ tests per batch: live first, drafts, scheduled, closed; results, extend, new test. */
export function TestsScreen() {
  const [batch, setBatch] = useState('all');
  const { data, isPending, error } = useApi(teachingTestsContract.list, { query: batch === 'all' ? {} : { batchId: batch } });
  const [extending, setExtending] = useState<TeachTestCard | null>(null);
  const batches = data?.batches ?? [];

  return (
    <>
      <ScreenHeader
        label="Teacher · Tests"
        kicker={data ? (data.live ? `${data.live} live now` : 'Online MCQ tests') : null}
        title="Tests"
        action={
          batches.length ? (
            <Link href="/teacher/tests/new" className={`${linkBtn} bg-accent text-white border-accent hover:bg-accent-600 hover:text-white`} data-testid="new-test">
              New
            </Link>
          ) : null
        }
      />
      {batches.length > 1 && (
        <Seg full size="lg" aria-label="Batch" value={batch} onChange={setBatch} options={[{ value: 'all', label: 'All' }, ...batches.map((b) => ({ value: b.id, label: b.code }))]} className="bg-white" />
      )}
      {error && <EmptyState title="Could not load tests" body={error.message} />}
      {isPending && Array.from({ length: 3 }, (_, i) => <Skeleton key={i} className="h-[170px]" />)}
      {data?.items.length === 0 && (
        <Card tone="white" pad="none">
          <EmptyState className="py-6" title="No tests yet" body="Write multiple-choice questions, set when the test opens and how long students get — they take it in the Tests tab and it is marked automatically." />
        </Card>
      )}
      {data?.items.map((t) => (
        <Card key={t.id} tone="white" className="p-3.5 gap-2" data-testid="test-card" data-state={t.state}>
          <div className="flex justify-between gap-2 items-start">
            <Kicker>{t.kicker}</Kicker>
            <Tag variant={t.tagVariant} className="flex-none">
              {t.tag}
            </Tag>
          </div>
          <CardTitle>{t.title}</CardTitle>
          <div className="text-xs text-neutral-600">{t.windowLabel}</div>
          {(t.state === 'live' || t.state === 'closed') && <Bar value={t.pct} height={6} />}
          <CardMeta className="text-xs text-neutral-600">{t.meta}</CardMeta>
          <div className="flex gap-1.5 flex-wrap">
            {t.state === 'draft' ? (
              <Link href={`/teacher/tests/${t.id}`} className={`${linkBtn} flex-1 bg-accent text-white border-accent hover:bg-accent-600 hover:text-white`}>
                Edit &amp; publish
              </Link>
            ) : (
              <>
                {t.state !== 'scheduled' && (
                  <Link href={`/teacher/tests/${t.id}/results`} className={`${linkBtn} flex-1 bg-accent text-white border-accent hover:bg-accent-600 hover:text-white`}>
                    Results
                  </Link>
                )}
                <Link href={`/teacher/tests/${t.id}`} className={`${linkBtn} flex-1 bg-transparent text-ink border-divider hover:bg-ink/7 hover:text-ink`}>
                  Questions
                </Link>
                {(t.state === 'live' || (t.state === 'closed' && !t.resultsReleased)) && (
                  <Button variant="ghost" size="lg" onClick={() => setExtending(t)}>
                    Extend
                  </Button>
                )}
              </>
            )}
          </div>
        </Card>
      ))}
      {extending && <ExtendTestDialog test={extending} onOpenChange={(o) => !o && setExtending(null)} />}
    </>
  );
}
