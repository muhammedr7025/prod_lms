'use client';

import { portalContract, PTM_PART_LABEL, PTM_PARTS, type PortalHome } from '@exatech/contracts';
import { Button, Dialog, Field, Input, Issue, Textarea } from '@exatech/ui';
import { useState } from 'react';
import { useMe } from '@/components/me-context';
import { useApiMutation } from '@/lib/hooks';
import { ChoiceSeg } from './parts';

/** Parent · Home dialogs, loaded on first tap (next/dynamic) to keep the parent routes inside the bundle budget. */
export function MessageDialog({ open, onOpenChange, home }: { open: boolean; onOpenChange: (o: boolean) => void; home: PortalHome }) {
  const me = useMe();
  const [body, setBody] = useState('');
  const [err, setErr] = useState<string | null>(null);
  const send = useApiMutation(portalContract.messageTeacher, {
    success: (r) => r.note,
    toastError: false,
    onSuccess: () => {
      setBody('');
      setErr(null);
      onOpenChange(false);
    },
    onError: (e) => setErr(e.fields?.body ?? e.message),
  });
  const teachers = home.contact.teacherNames.join(', ') || 'the class teacher';
  const short = body.trim().length < 10;
  return (
    <Dialog
      open={open}
      onOpenChange={onOpenChange}
      kicker={`${home.student.firstName} · ${home.student.batchCode}`}
      title="Message class teacher"
      footer={
        <>
          <Button size="lg" onClick={() => onOpenChange(false)}>
            Cancel
          </Button>
          <Button variant="primary" size="lg" disabled={short || me.readOnly} loading={send.isPending} onClick={() => send.mutate({ body: { studentId: home.student.studentId, body: body.trim() } })}>
            Send message
          </Button>
        </>
      }
    >
      <Field label={`To ${teachers}`} error={err}>
        <Textarea value={body} onChange={(e) => setBody(e.target.value)} maxLength={1000} placeholder={`How is ${home.student.firstName} doing this week?`} />
      </Field>
      <div className="text-xs text-neutral-600">
        Messages are moderated and delivered during staff hours ({home.contact.staffHours}). {short ? 'Write at least a sentence to send.' : `${body.trim().length} / 1000`}
      </div>
      {me.readOnly && <Issue kind="blocked">You are viewing as this user (read-only) — messages cannot be sent</Issue>}
    </Dialog>
  );
}

function tomorrowIST(): string {
  return new Date(Date.now() + 330 * 60_000 + 86_400_000).toISOString().slice(0, 10);
}
function plusDaysIST(n: number): string {
  return new Date(Date.now() + 330 * 60_000 + n * 86_400_000).toISOString().slice(0, 10);
}

export function PtmDialog({ open, onOpenChange, home }: { open: boolean; onOpenChange: (o: boolean) => void; home: PortalHome }) {
  const me = useMe();
  const [date, setDate] = useState(tomorrowIST());
  const [part, setPart] = useState<(typeof PTM_PARTS)[number]>('morning');
  const [note, setNote] = useState('');
  const [err, setErr] = useState<string | null>(null);
  const req = useApiMutation(portalContract.requestPtm, {
    success: (r) => r.note,
    toastError: false,
    onSuccess: () => {
      setNote('');
      setErr(null);
      onOpenChange(false);
    },
    onError: (e) => setErr(e.message),
  });
  return (
    <Dialog
      open={open}
      onOpenChange={onOpenChange}
      kicker={`${home.student.firstName} · ${home.student.batchCode}`}
      title="Request PTM slot"
      footer={
        <>
          <Button size="lg" onClick={() => onOpenChange(false)}>
            Cancel
          </Button>
          <Button variant="primary" size="lg" disabled={!date || me.readOnly} loading={req.isPending} onClick={() => req.mutate({ body: { studentId: home.student.studentId, date, part, note: note.trim() || undefined } })}>
            Request slot
          </Button>
        </>
      }
    >
      <Field label="Preferred date">
        <Input type="date" value={date} min={tomorrowIST()} max={plusDaysIST(60)} onChange={(e) => setDate(e.target.value)} className="min-h-11" />
      </Field>
      <div className="grid gap-[5px]">
        <span className="text-xs text-ink/70">Part of day</span>
        <ChoiceSeg
          label="Part of day"
          value={part}
          onChange={setPart}
          options={PTM_PARTS.map((p) => {
            const [top, bottom] = PTM_PART_LABEL[p].split(' (');
            return { value: p, top: top!, bottom: bottom ? bottom.replace(')', '') : undefined };
          })}
        />
      </div>
      <Field label="Note for the teacher (optional)">
        <Textarea value={note} onChange={(e) => setNote(e.target.value)} maxLength={500} placeholder="What would you like to discuss?" className="min-h-[70px]" />
      </Field>
      <div className="text-xs text-neutral-600">{home.contact.teacherNames.join(', ') || 'The class teacher'} and the branch office are notified; the teacher confirms the exact time.</div>
      {err && <Issue kind="blocked">{err}</Issue>}
      {me.readOnly && <Issue kind="blocked">You are viewing as this user (read-only) — requests cannot be sent</Issue>}
    </Dialog>
  );
}
