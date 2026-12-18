import { teachingTestsContract } from '@exatech/contracts';
import { TestsScreen } from '@/features/teacher/components/tests-screen';
import { Prefetch, q } from '@/lib/prefetch';

export const metadata = { title: 'Tests' };

export default function Page() {
  return (
    <Prefetch queries={[q(teachingTestsContract.list, { query: {} })]}>
      <TestsScreen />
    </Prefetch>
  );
}
