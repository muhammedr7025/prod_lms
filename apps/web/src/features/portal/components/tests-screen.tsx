'use client';

import { portalTestsContract } from '@exatech/contracts';
import { Card, CardTitle, Kicker, Skeleton, Tag } from '@exatech/ui';
import Link from 'next/link';
import { useApi } from '@/lib/hooks';
import { LoadError, ScreenHeader } from './parts';

const ACTION = { start: 'Start test', resume: 'Resume', view: 'View result' } as const;

/** Student · Tests — online MCQ tests of the batch: open and in-progress first, then upcoming, done, missed. */
export function StudentTestsScreen() {
  const { data, error, isPending, refetch } = useApi(portalTestsContract.list, {}, { refetchInterval: 60_000 });
  return (
    <>
      <ScreenHeader label="Student · Tests" kicker={data?.kicker} title="Tests" />
      {error && !data && <LoadError what="tests" error={error} onRetry={() => void refetch()} />}
      {isPending && !data && Array.from({ length: 3 }, (_, i) => <Skeleton key={i} className="h-[132px]" />)}
      {data && data.items.length === 0 && (
        <Card pad="none">
          <div className="px-4 py-6 text-center text-[13px] text-neutral-600">No tests yet — online tests from your teachers appear here.</div>
        </Card>
      )}
      {data?.items.map((t) => (
        <Card key={t.id} tone={t.state === 'open' || t.state === 'in_progress' ? 'ink' : 'white'} className="p-3.5 gap-1.5" data-testid="student-test-card" data-state={t.state}>
          <div className="flex justify-between gap-2 items-start">
            <Kicker>
              {t.batchCode} · {t.line}
            </Kicker>
            <Tag variant={t.tagVariant} className="flex-none">
              {t.stateLabel}
            </Tag>
          </div>
          <CardTitle>{t.title}</CardTitle>
          <div className="text-xs text-neutral-600">{t.windowLabel}</div>
          {t.resultLabel && <div className="text-[13px] font-medium">{t.resultLabel}</div>}
          {t.action && (
            <Link
              href={`/student/tests/${t.id}`}
              className={
                t.action === 'view'
                  ? 'mt-1 inline-flex items-center justify-center min-h-11 px-4 border border-divider font-heading font-semibold text-sm no-underline text-ink hover:bg-ink/7 hover:text-ink'
                  : 'mt-1 inline-flex items-center justify-center min-h-12 px-4 border border-accent bg-accent text-white font-heading font-semibold text-[15px] no-underline hover:bg-accent-600 hover:text-white'
              }
            >
              {ACTION[t.action]}
            </Link>
          )}
        </Card>
      ))}
      {data && <div className="text-xs text-neutral-600 text-center">{data.footer}</div>}
    </>
  );
}
