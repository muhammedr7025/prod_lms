import { teachingTestsContract } from '@exatech/contracts';
import { notFound } from 'next/navigation';
import { TestEditorScreen } from '@/features/teacher/components/test-editor-screen';
import { Prefetch, q } from '@/lib/prefetch';

export const metadata = { title: 'Test' };

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

/** /teacher/tests/new → empty editor; /teacher/tests/<id> → draft editor or the locked questions of a published test. */
export default async function Page({ params }: { params: Promise<{ id: string }> }) {
  const { id } = await params;
  if (id !== 'new' && !UUID.test(id)) notFound();
  const testId = id === 'new' ? undefined : id;
  return (
    <Prefetch queries={[q(teachingTestsContract.list, { query: {} }), ...(testId ? [q(teachingTestsContract.get, { params: { id: testId } })] : [])]}>
      <TestEditorScreen testId={testId} />
    </Prefetch>
  );
}
