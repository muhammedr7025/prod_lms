import { portalTestsContract } from '@exatech/contracts';
import { StudentTestsScreen } from '@/features/portal/components/tests-screen';
import { Prefetch, q } from '@/lib/prefetch';

export const metadata = { title: 'Tests' };

export default function Page() {
  return (
    <Prefetch queries={[q(portalTestsContract.list, {})]}>
      <StudentTestsScreen />
    </Prefetch>
  );
}
