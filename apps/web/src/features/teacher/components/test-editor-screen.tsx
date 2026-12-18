'use client';

import { TEST_RESULT_MODE_LABEL, TEST_RESULT_MODES, teachingTestsContract, type TeachTestDetail, type TestResultMode } from '@exatech/contracts';
import { optionLetter, questionProblems, TEST_MAX_OPTIONS } from '@exatech/domain';
import { Button, Card, CardTitle, Checkbox, cn, EmptyState, Field, Icon, Input, Issue, Kicker, LinkButton, Select, Skeleton, Tag, Textarea, toast } from '@exatech/ui';
import { useQueryClient } from '@tanstack/react-query';
import dynamic from 'next/dynamic';
import Link from 'next/link';
import { useRouter } from 'next/navigation';
import { useEffect, useMemo, useRef, useState } from 'react';
import { ApiError, callApi } from '@/lib/api';
import { invalidatePrefixes, useApi, useApiMutation } from '@/lib/hooks';
import { addDaysClient, NeededList, todayISTClient, toLocalInput } from './parts';

const PublishTestDialog = dynamic(() => import('./test-dialogs').then((m) => m.PublishTestDialog), { ssr: false });

interface QDraft {
  key: string;
  prompt: string;
  options: string[];
  correctIndex: number;
  marks: string;
  explanation: string;
  showExplanation: boolean;
}

let seq = 0;
const nextKey = () => `q${++seq}`;
const blankQuestion = (): QDraft => ({ key: nextKey(), prompt: '', options: ['', '', '', ''], correctIndex: -1, marks: '1', explanation: '', showExplanation: false });

const NEGATIVE = [
  { value: '0', label: 'No penalty' },
  { value: '0.25', label: '−0.25 each' },
  { value: '0.33', label: '−0.33 each' },
  { value: '0.5', label: '−0.5 each' },
  { value: '1', label: '−1 each' },
];

/** Teacher · Test editor — settings, MCQ questions with the correct option marked, save draft, publish. Read-only once published. */
export function TestEditorScreen({ testId }: { testId?: string }) {
  const list = useApi(teachingTestsContract.list, { query: {} });
  const detail = useApi(teachingTestsContract.get, { params: { id: testId ?? '00000000-0000-0000-0000-000000000000' } }, { enabled: !!testId });
  if (list.error) return <EmptyState title="Could not load your batches" body={list.error.message} />;
  if (detail.error) return <EmptyState title="Could not load the test" body={detail.error.message} />;
  if (!list.data || (testId && !detail.data)) return <EditorSkeleton />;
  if (detail.data && !detail.data.editable) return <PublishedView t={detail.data} />;
  return <Editor key={detail.data?.id ?? 'new'} initial={detail.data ?? null} batches={list.data.batches} />;
}

function EditorSkeleton() {
  return (
    <>
      <Skeleton className="h-14" />
      <Skeleton className="h-[300px]" />
      <Skeleton className="h-[260px]" />
    </>
  );
}

function Editor({ initial, batches }: { initial: TeachTestDetail | null; batches: { id: string; code: string; students: number }[] }) {
  const router = useRouter();
  const qc = useQueryClient();
  const tomorrow = addDaysClient(todayISTClient(), 1);
  const [id, setId] = useState(initial?.id ?? null);
  const [title, setTitle] = useState(initial?.title ?? '');
  const [batchId, setBatchId] = useState(initial?.batchId ?? batches[0]?.id ?? '');
  const [opens, setOpens] = useState(initial ? `${initial.opensDate}T${initial.opensTime}` : `${tomorrow}T10:00`);
  const [closes, setCloses] = useState(initial ? `${initial.closesDate}T${initial.closesTime}` : `${tomorrow}T18:00`);
  const [duration, setDuration] = useState(String(initial?.durationMin ?? 30));
  const [negative, setNegative] = useState(String(initial?.negativeMark ?? 0));
  const [resultMode, setResultMode] = useState<TestResultMode>(initial?.resultMode ?? 'on_release');
  const [shuffleQ, setShuffleQ] = useState(initial?.shuffleQuestions ?? true);
  const [shuffleO, setShuffleO] = useState(initial?.shuffleOptions ?? true);
  const [instructions, setInstructions] = useState(initial?.instructions ?? '');
  const [questions, setQuestions] = useState<QDraft[]>(() =>
    initial?.questions.length
      ? initial.questions.map((q) => ({ key: nextKey(), prompt: q.prompt, options: [...q.options], correctIndex: q.correctIndex, marks: String(q.marks), explanation: q.explanation ?? '', showExplanation: !!q.explanation }))
      : [blankQuestion()],
  );
  const [errors, setErrors] = useState<Record<string, string>>({});
  const [dirty, setDirty] = useState(false);
  const [saving, setSaving] = useState(false);
  const [confirm, setConfirm] = useState(false);
  const lastAdded = useRef<string | null>(null);

  // Mark dirty on any edit after the first render.
  const first = useRef(true);
  useEffect(() => {
    if (first.current) {
      first.current = false;
      return;
    }
    setDirty(true);
  }, [title, batchId, opens, closes, duration, negative, resultMode, shuffleQ, shuffleO, instructions, questions]);

  useEffect(() => {
    if (!lastAdded.current) return;
    document.getElementById(`prompt-${lastAdded.current}`)?.focus();
    lastAdded.current = null;
  }, [questions.length]);

  const batch = batches.find((b) => b.id === batchId);
  const durationN = Number(duration);
  const maxMarks = questions.reduce((acc, q) => acc + (Number(q.marks) || 0), 0);
  const body = () => ({
    batchId,
    title: title.trim(),
    instructions: instructions.trim() || null,
    opensDate: opens.slice(0, 10),
    opensTime: opens.slice(11, 16),
    closesDate: closes.slice(0, 10),
    closesTime: closes.slice(11, 16),
    durationMin: durationN,
    shuffleQuestions: shuffleQ,
    shuffleOptions: shuffleO,
    negativeMark: Number(negative),
    resultMode,
    questions: questions.map((q) => ({
      prompt: q.prompt,
      // Trailing blank options are dropped; the correct index is kept in range.
      options: trimOptions(q).options,
      correctIndex: Math.max(0, trimOptions(q).correctIndex),
      marks: Math.max(1, Math.min(100, Math.round(Number(q.marks) || 1))),
      explanation: q.explanation.trim() || null,
    })),
  });

  // Settings that block saving at all (the API rejects them); question problems only block publishing.
  const windowMin = (Date.parse(`${closes}:00+05:30`) - Date.parse(`${opens}:00+05:30`)) / 60_000;
  const settingsIssues = [
    ...(title.trim().length < 3 ? ['Title (at least 3 characters)'] : []),
    ...(!batchId ? ['Batch'] : []),
    ...(!opens || !closes ? ['Opening and closing time'] : windowMin <= 0 ? ['A closing time after the opening time'] : []),
    ...(!Number.isInteger(durationN) || durationN < 1 || durationN > 300 ? ['Duration (1–300 minutes)'] : windowMin > 0 && durationN > windowMin ? [`A duration that fits the window (${Math.round(windowMin)} min)`] : []),
  ];
  const publishIssues = useMemo(
    () => [
      ...questionProblems(questions.map((q) => ({ prompt: q.prompt, options: trimOptions(q).options, correctIndex: trimOptions(q).correctIndex, marks: Number(q.marks) }))),
      ...(closes && closes <= toLocalInput(new Date().toISOString()) ? ['A closing time in the future'] : []),
    ],
    [questions, closes],
  );

  /** Create or update the draft; true when saved. */
  const save = async (): Promise<boolean> => {
    setSaving(true);
    setErrors({});
    try {
      if (id) {
        await callApi(teachingTestsContract.update, { params: { id }, body: body() });
      } else {
        const r = await callApi(teachingTestsContract.create, { body: body() });
        setId(r.id);
        router.replace(`/teacher/tests/${r.id}`, { scroll: false });
      }
      setDirty(false);
      await invalidatePrefixes(qc, [['teaching', 'tests']]);
      return true;
    } catch (e) {
      if (e instanceof ApiError && e.fields) setErrors(e.fields);
      toast.error((e as Error).message);
      return false;
    } finally {
      setSaving(false);
    }
  };

  const publish = useApiMutation(teachingTestsContract.publish, {
    invalidate: [['teaching'], ['portal']],
    success: (d) => `Published · ${d.notified} student${d.notified === 1 ? '' : 's'} notified`,
    onSuccess: () => router.push('/teacher/tests'),
  });

  const saveDraft = async () => {
    const wasNew = !id;
    if (await save()) toast(wasNew ? 'Draft saved · publish when it is ready' : 'Draft saved');
  };

  const confirmPublish = async () => {
    let target = id;
    if (dirty || !target) {
      setSaving(true);
      setErrors({});
      try {
        if (target) await callApi(teachingTestsContract.update, { params: { id: target }, body: body() });
        else target = (await callApi(teachingTestsContract.create, { body: body() })).id;
        setId(target);
        setDirty(false);
      } catch (e) {
        if (e instanceof ApiError && e.fields) setErrors(e.fields);
        toast.error((e as Error).message);
        setConfirm(false);
        return;
      } finally {
        setSaving(false);
      }
    }
    publish.mutate({ params: { id: target } }, { onError: () => setConfirm(false) });
  };

  const remove = useApiMutation(teachingTestsContract.remove, {
    invalidate: [['teaching', 'tests']],
    success: 'Draft deleted',
    onSuccess: () => router.push('/teacher/tests'),
  });

  const update = (key: string, patch: Partial<QDraft>) => setQuestions((qs) => qs.map((q) => (q.key === key ? { ...q, ...patch } : q)));
  const move = (i: number, d: -1 | 1) =>
    setQuestions((qs) => {
      const j = i + d;
      if (j < 0 || j >= qs.length) return qs;
      const out = [...qs];
      [out[i], out[j]] = [out[j]!, out[i]!];
      return out;
    });

  return (
    <>
      <div data-screen-label="Teacher · Test editor" className="flex justify-between items-end gap-2">
        <div className="min-w-0">
          <Kicker>
            <Link href="/teacher/tests" className="no-underline">
              Tests
            </Link>{' '}
            · {id ? 'Draft' : 'New test'}
          </Kicker>
          <h2 className="m-0 text-[32px] leading-[1.12] tracking-[-0.015em]">{title.trim() || 'New test'}</h2>
        </div>
        <Tag variant="neutral" className="flex-none mb-1.5">
          {dirty ? 'Unsaved' : id ? 'Saved' : 'Draft'}
        </Tag>
      </div>

      <Card tone="white" className="p-3.5 gap-2.5">
        <Kicker>Settings</Kicker>
        <div className="grid grid-cols-2 gap-2.5">
          <Field label="Title" className="col-span-2" error={errors.title}>
            <Input className="min-h-11" value={title} onChange={(e) => setTitle(e.target.value)} placeholder="Module 2 · SEO basics quiz" maxLength={140} autoFocus={!id} data-testid="test-title" />
          </Field>
          <Field label={`Batch (${batch?.students ?? 0} students)`} className="col-span-2" error={errors.batchId}>
            <Select className="min-h-11" value={batchId} onChange={(e) => setBatchId(e.target.value)} options={batches.map((b) => ({ value: b.id, label: b.code }))} />
          </Field>
          <Field label="Opens" className="max-[420px]:col-span-2" error={errors.opensDate}>
            <Input type="datetime-local" className="min-h-11" value={opens} onChange={(e) => setOpens(e.target.value)} data-testid="test-opens" />
          </Field>
          <Field label="Closes" className="max-[420px]:col-span-2" error={errors.closesDate}>
            <Input type="datetime-local" className="min-h-11" value={closes} min={opens} onChange={(e) => setCloses(e.target.value)} data-testid="test-closes" />
          </Field>
          <Field label="Time to answer (min)" error={errors.durationMin}>
            <Input className="min-h-11" inputMode="numeric" value={duration} onChange={(e) => setDuration(e.target.value.replace(/[^\d]/g, ''))} data-testid="test-duration" />
          </Field>
          <Field label="Wrong answers">
            <Select className="min-h-11" value={negative} onChange={(e) => setNegative(e.target.value)} options={NEGATIVE} />
          </Field>
          <Field label="Students see their score" className="col-span-2">
            <Select className="min-h-11" value={resultMode} onChange={(e) => setResultMode(e.target.value as TestResultMode)} options={TEST_RESULT_MODES.map((m) => ({ value: m, label: TEST_RESULT_MODE_LABEL[m] }))} />
          </Field>
          <div className="col-span-2 grid gap-2 py-1">
            <Checkbox checked={shuffleQ} onChange={setShuffleQ} label="Shuffle question order for each student" className="min-h-8" />
            <Checkbox checked={shuffleO} onChange={setShuffleO} label="Shuffle the options of each question" className="min-h-8" />
          </div>
          <Field label="Instructions (optional)" className="col-span-2">
            <Textarea value={instructions} onChange={(e) => setInstructions(e.target.value)} placeholder="Covers Module 2 · Search. Calculators not needed." maxLength={4000} />
          </Field>
        </div>
        <div className="text-xs text-neutral-600">
          Students can start any time the test is open and get {Number.isInteger(durationN) && durationN > 0 ? `${durationN} minutes` : 'the set time'} from when they start (less if they start close to the closing time). One attempt each.
        </div>
      </Card>

      {questions.map((q, i) => (
        <QuestionCard
          key={q.key}
          q={q}
          n={i + 1}
          count={questions.length}
          onChange={(patch) => update(q.key, patch)}
          onMove={(d) => move(i, d)}
          onRemove={() => setQuestions((qs) => (qs.length === 1 ? [blankQuestion()] : qs.filter((x) => x.key !== q.key)))}
        />
      ))}
      <Button
        size="xl"
        className="border-dashed"
        onClick={() => {
          const nq = blankQuestion();
          lastAdded.current = nq.key;
          setQuestions((qs) => [...qs, nq]);
        }}
        data-testid="add-question"
      >
        <Icon name="plus" size={16} /> Add question
      </Button>

      <Card tone="white" className="p-3.5 gap-2.5 sticky bottom-[66px] z-10 shadow-md">
        <div className="flex justify-between gap-2 text-[13px]">
          <span>
            {questions.length} question{questions.length === 1 ? '' : 's'} · {maxMarks} mark{maxMarks === 1 ? '' : 's'}
          </span>
          <span className="text-neutral-600">{batch ? `${batch.code} · ${batch.students} students` : ''}</span>
        </div>
        <NeededList items={settingsIssues} />
        {settingsIssues.length === 0 && publishIssues.length > 0 && (
          <details className="text-[13px]">
            <summary className="cursor-pointer min-h-8 text-neutral-700">
              {publishIssues.length} thing{publishIssues.length === 1 ? '' : 's'} to fix before publishing
            </summary>
            <NeededList items={publishIssues} />
          </details>
        )}
        <div className="flex gap-1.5">
          {id && (
            <Button variant="ghost" size="lg" loading={remove.isPending} onClick={() => remove.mutate({ params: { id } })} aria-label="Delete draft">
              <Icon name="trash" size={16} />
            </Button>
          )}
          <Button size="lg" className="flex-1" disabled={settingsIssues.length > 0} loading={saving && !confirm} onClick={() => void saveDraft()} data-testid="save-draft">
            Save draft
          </Button>
          <Button variant="primary" size="lg" className="flex-1" disabled={settingsIssues.length > 0 || publishIssues.length > 0} onClick={() => setConfirm(true)} data-testid="publish-test">
            Publish
          </Button>
        </div>
      </Card>
      {confirm && (
        <PublishTestDialog
          open
          onOpenChange={setConfirm}
          title={title.trim()}
          batchCode={batch?.code ?? ''}
          students={batch?.students ?? 0}
          windowLine={`Open ${opens.replace('T', ' ')} → ${closes.replace('T', ' ')} · ${durationN} minutes from when each student starts.`}
          questions={questions.length}
          loading={saving || publish.isPending}
          onConfirm={() => void confirmPublish()}
        />
      )}
    </>
  );
}

/** Drop trailing empty options (keep at least 2 slots) and keep the correct index pointing at the same option. */
function trimOptions(q: QDraft): { options: string[]; correctIndex: number } {
  let end = q.options.length;
  while (end > 2 && !q.options[end - 1]!.trim() && end - 1 !== q.correctIndex) end--;
  return { options: q.options.slice(0, end), correctIndex: q.correctIndex };
}

function QuestionCard({ q, n, count, onChange, onMove, onRemove }: { q: QDraft; n: number; count: number; onChange: (p: Partial<QDraft>) => void; onMove: (d: -1 | 1) => void; onRemove: () => void }) {
  const setOption = (oi: number, text: string) => onChange({ options: q.options.map((o, j) => (j === oi ? text : o)) });
  const removeOption = (oi: number) =>
    onChange({
      options: q.options.filter((_, j) => j !== oi),
      correctIndex: q.correctIndex === oi ? -1 : q.correctIndex > oi ? q.correctIndex - 1 : q.correctIndex,
    });
  return (
    <Card tone="white" className="p-3.5 gap-2" data-testid="question-card">
      <div className="flex justify-between items-center gap-2">
        <Kicker>Question {n}</Kicker>
        <div className="flex items-center gap-0.5">
          <Button variant="ghost" size="iconSm" disabled={n === 1} onClick={() => onMove(-1)} aria-label={`Move question ${n} up`}>
            <Icon name="chevronDown" size={16} className="rotate-180" />
          </Button>
          <Button variant="ghost" size="iconSm" disabled={n === count} onClick={() => onMove(1)} aria-label={`Move question ${n} down`}>
            <Icon name="chevronDown" size={16} />
          </Button>
          <Button variant="ghost" size="iconSm" onClick={onRemove} aria-label={`Remove question ${n}`}>
            <Icon name="trash" size={15} />
          </Button>
        </div>
      </div>
      <Textarea id={`prompt-${q.key}`} value={q.prompt} onChange={(e) => onChange({ prompt: e.target.value })} placeholder="Type the question" maxLength={2000} aria-label={`Question ${n}`} className="min-h-[72px]" />
      <div className="grid gap-1.5" role="radiogroup" aria-label={`Correct option for question ${n}`}>
        {q.options.map((o, oi) => {
          const correct = q.correctIndex === oi;
          return (
            <div key={oi} className={cn('flex items-center gap-1.5 border px-1.5', correct ? 'border-accent bg-accent-100' : 'border-divider')}>
              <button
                type="button"
                role="radio"
                aria-checked={correct}
                aria-label={`Option ${optionLetter(oi)} is correct`}
                onClick={() => onChange({ correctIndex: oi })}
                className={cn(
                  'w-9 h-9 flex-none grid place-items-center font-heading font-semibold text-sm border cursor-pointer focus-visible:outline-2 focus-visible:outline-accent',
                  correct ? 'bg-accent text-white border-accent' : 'bg-white border-divider text-neutral-700 hover:border-accent',
                )}
              >
                {correct ? <Icon name="tick" size={16} /> : optionLetter(oi)}
              </button>
              <Input tone="white" className="min-h-11 flex-1 min-w-0 border-0 bg-transparent" value={o} onChange={(e) => setOption(oi, e.target.value)} placeholder={`Option ${optionLetter(oi)}`} maxLength={500} aria-label={`Question ${n} option ${optionLetter(oi)}`} />
              {q.options.length > 2 && (
                <Button variant="ghost" size="iconSm" onClick={() => removeOption(oi)} aria-label={`Remove option ${optionLetter(oi)}`}>
                  <Icon name="x" size={14} />
                </Button>
              )}
            </div>
          );
        })}
      </div>
      <div className="flex justify-between items-center gap-2 flex-wrap">
        <div className="flex items-center gap-3">
          {q.options.length < TEST_MAX_OPTIONS && <LinkButton className="min-h-11" onClick={() => onChange({ options: [...q.options, ''] })}>Add option</LinkButton>}
          {!q.showExplanation && <LinkButton className="min-h-11" onClick={() => onChange({ showExplanation: true })}>Add explanation</LinkButton>}
        </div>
        <label className="flex items-center gap-1.5 text-[13px] text-neutral-700">
          Marks
          <Input className="w-16 min-h-11 text-center" inputMode="numeric" value={q.marks} onChange={(e) => onChange({ marks: e.target.value.replace(/[^\d]/g, '') })} aria-label={`Marks for question ${n}`} />
        </label>
      </div>
      {q.correctIndex < 0 && <div className="text-xs text-neutral-600">Tap a letter to mark the correct option.</div>}
      {q.showExplanation && (
        <Field label="Explanation (shown to students after the test closes)">
          <Textarea value={q.explanation} onChange={(e) => onChange({ explanation: e.target.value })} maxLength={2000} placeholder="Why this answer is right" />
        </Field>
      )}
    </Card>
  );
}

/** Published / withdrawn: questions are locked. Shows the key and the actions that still apply. */
function PublishedView({ t }: { t: TeachTestDetail }) {
  const router = useRouter();
  const unpublish = useApiMutation(teachingTestsContract.unpublish, {
    invalidate: [['teaching'], ['portal']],
    success: 'Unpublished · back to draft',
  });
  return (
    <>
      <div data-screen-label="Teacher · Test questions" className="flex justify-between items-end gap-2">
        <div className="min-w-0">
          <Kicker>
            <Link href="/teacher/tests" className="no-underline">
              Tests
            </Link>{' '}
            · {t.batchCode} · {t.durationMin} min · {t.maxMarks} marks
          </Kicker>
          <h2 className="m-0 text-[32px] leading-[1.12] tracking-[-0.015em]">{t.title}</h2>
        </div>
        <Tag variant={t.tagVariant} className="flex-none mb-1.5">
          {t.tag}
        </Tag>
      </div>
      <Card tone="white" className="p-3.5 gap-2">
        <div className="text-[13px]">
          Open {t.opensDate} {t.opensTime} → {t.closesDate} {t.closesTime} · {TEST_RESULT_MODE_LABEL[t.resultMode].toLowerCase()} · {t.negativeMark > 0 ? `−${t.negativeMark} per wrong answer` : 'no negative marking'}
        </div>
        <div className="text-xs text-neutral-600">
          {t.attempts} attempt{t.attempts === 1 ? '' : 's'} so far. Questions are locked after publishing{t.attempts === 0 ? ' — unpublish to edit them (only until the first student starts).' : '.'}
        </div>
        <div className="flex gap-1.5 flex-wrap">
          {t.state !== 'scheduled' && (
            <Button variant="primary" size="lg" className="flex-1" onClick={() => router.push(`/teacher/tests/${t.id}/results`)}>
              Results
            </Button>
          )}
          {t.attempts === 0 && t.state !== 'cancelled' && (
            <Button size="lg" className="flex-1" loading={unpublish.isPending} onClick={() => unpublish.mutate({ params: { id: t.id } })} data-testid="unpublish">
              Unpublish to edit
            </Button>
          )}
        </div>
        {t.attempts > 0 && <Issue kind="blocked">Students have started — questions can no longer change</Issue>}
      </Card>
      {t.questions.map((q, i) => (
        <Card key={q.id} tone="white" className="p-3.5 gap-2">
          <div className="flex justify-between gap-2">
            <Kicker>Question {i + 1}</Kicker>
            <span className="text-xs text-neutral-600">
              {q.marks} mark{q.marks === 1 ? '' : 's'}
            </span>
          </div>
          <CardTitle className="whitespace-pre-line text-base">{q.prompt}</CardTitle>
          <div className="grid gap-1">
            {q.options.map((o, oi) => (
              <div key={oi} className={cn('flex items-center gap-2 border px-2 py-1.5 text-[13px]', oi === q.correctIndex ? 'border-accent bg-accent-100' : 'border-divider')}>
                <span className={cn('w-6 h-6 grid place-items-center flex-none font-heading font-semibold text-xs', oi === q.correctIndex ? 'bg-accent text-white' : 'border border-divider')}>{optionLetter(oi)}</span>
                <span className="flex-1 min-w-0">{o}</span>
                {oi === q.correctIndex && <Tag variant="accent">Correct</Tag>}
              </div>
            ))}
          </div>
          {q.explanation && <div className="text-xs text-neutral-700 bg-surface px-2.5 py-1.5">{q.explanation}</div>}
        </Card>
      ))}
    </>
  );
}
