import { portalTestsContract } from '@exatech/contracts';
import { notFound } from 'next/navigation';
import { TakeTestScreen } from '@/features/portal/components/take-test-screen';
import { Prefetch, q } from '@/lib/prefetch';

export const metadata = { title: 'Test' };

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

export default async function Page({ params }: { params: Promise<{ id: string }> }) {
  const { id } = await params;
  if (!UUID.test(id)) notFound();
  return (
    <Prefetch queries={[q(portalTestsContract.get, { params: { id } })]}>
      <TakeTestScreen testId={id} />
    </Prefetch>
  );
}
