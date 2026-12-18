'use client';

import { teachingTestsContract, type TeachTestCard } from '@exatech/contracts';
import { Button, Dialog, Field, Input } from '@exatech/ui';
import { useState } from 'react';
import { useApiMutation } from '@/lib/hooks';
import { addDaysClient, NeededList, todayISTClient, toLocalInput } from './parts';

/** Keep a published test open longer (attempts already running keep their end time). */
export function ExtendTestDialog({ test, onOpenChange }: { test: Pick<TeachTestCard, 'id' | 'title' | 'batchCode' | 'closesAt' | 'windowLabel'>; onOpenChange: (o: boolean) => void }) {
  const current = toLocalInput(String(test.closesAt));
  const [due, setDue] = useState(() => {
    const base = current.slice(0, 10) < todayISTClient() ? todayISTClient() : current.slice(0, 10);
    return `${addDaysClient(base, 1)}T${current.slice(11, 16)}`;
  });
  const extend = useApiMutation(teachingTestsContract.extend, {
    invalidate: [['teaching']],
    success: 'Test extended · batch notified',
    onSuccess: () => onOpenChange(false),
  });
  const nowLocal = toLocalInput(new Date().toISOString());
  const issues = !due ? ['New closing time'] : due <= current ? ['A time after the current close'] : due <= nowLocal ? ['A time in the future'] : [];
  return (
    <Dialog
      open
      onOpenChange={onOpenChange}
      kicker={`${test.batchCode} · ${test.windowLabel}`}
      title={`Extend · ${test.title}`}
      width={420}
      footer={
        <>
          <Button variant="secondary" size="lg" onClick={() => onOpenChange(false)}>
            Cancel
          </Button>
          <Button variant="primary" size="lg" disabled={issues.length > 0} loading={extend.isPending} onClick={() => extend.mutate({ params: { id: test.id }, body: { closesDate: due.slice(0, 10), closesTime: due.slice(11, 16) } })}>
            Extend
          </Button>
        </>
      }
    >
      <Field label="Closes">
        <Input type="datetime-local" className="min-h-11" value={due} min={current} onChange={(e) => setDue(e.target.value)} />
      </Field>
      <div className="text-[13px] text-neutral-700">Students who have not started yet get more time to take it. Anyone already taking it keeps their current end time.</div>
      <NeededList items={issues} />
    </Dialog>
  );
}

/** Confirm before publishing: students are notified and questions lock. */
export function PublishTestDialog({
  open,
  onOpenChange,
  title,
  batchCode,
  students,
  windowLine,
  questions,
  loading,
  onConfirm,
}: {
  open: boolean;
  onOpenChange: (o: boolean) => void;
  title: string;
  batchCode: string;
  students: number;
  windowLine: string;
  questions: number;
  loading: boolean;
  onConfirm: () => void;
}) {
  return (
    <Dialog
      open={open}
      onOpenChange={onOpenChange}
      kicker={`${batchCode} · ${questions} question${questions === 1 ? '' : 's'}`}
      title={`Publish “${title}”?`}
      width={440}
      footer={
        <>
          <Button variant="secondary" size="lg" onClick={() => onOpenChange(false)}>
            Keep editing
          </Button>
          <Button variant="primary" size="lg" loading={loading} onClick={onConfirm} data-testid="confirm-publish">
            Publish to {batchCode}
          </Button>
        </>
      }
    >
      <ul className="m-0 pl-4 text-[13px] text-neutral-700 grid gap-1">
        <li>
          {students} student{students === 1 ? ' is' : 's are'} notified in the app and on WhatsApp.
        </li>
        <li>{windowLine}</li>
        <li>Questions and answers lock once published. You can unpublish only until the first student starts.</li>
      </ul>
    </Dialog>
  );
}
