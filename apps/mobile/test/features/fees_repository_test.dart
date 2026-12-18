import 'package:exatech_portal/features/fees/data/fees_remote_data_source.dart';
import 'package:exatech_portal/features/fees/data/fees_repository_impl.dart';
import 'package:exatech_portal/features/fees/domain/entities/fee_models.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRemote extends Mock implements FeesRemoteDataSource {}

OrderStatus _status(OrderState s) => OrderStatus(orderId: 'o1', status: s, amount: 1500000, feeCleared: s == OrderState.paid);

void main() {
  late _MockRemote remote;
  late List<Duration> waits;
  late FeesRepositoryImpl repo;

  setUp(() {
    remote = _MockRemote();
    waits = [];
    repo = FeesRepositoryImpl(remote, delay: (d) async => waits.add(d));
  });

  test('polls until the order is paid', () async {
    final answers = [OrderState.created, OrderState.created, OrderState.paid];
    when(() => remote.orderStatus('o1')).thenAnswer((_) async => _status(answers.removeAt(0)));
    final result = await repo.waitForOutcome('o1', interval: const Duration(seconds: 2));
    expect(result.status, OrderState.paid);
    expect(waits, [const Duration(seconds: 2), const Duration(seconds: 2)]);
  });

  test('stops at a failure', () async {
    when(() => remote.orderStatus('o1')).thenAnswer((_) async => _status(OrderState.failed));
    expect((await repo.waitForOutcome('o1')).status, OrderState.failed);
    expect(waits, isEmpty);
  });

  test('gives up after the timeout with the last known state', () async {
    when(() => remote.orderStatus('o1')).thenAnswer((_) async => _status(OrderState.created));
    final result = await repo.waitForOutcome('o1', timeout: Duration.zero);
    expect(result.status, OrderState.created);
  });

  test('custom amounts only go with the custom purpose', () async {
    when(() => remote.createOrder(any())).thenAnswer((_) async => throw UnimplementedError());
    await expectLater(repo.createOrder(purpose: PayPurpose.nextDue, amount: 500), throwsUnimplementedError);
    await expectLater(repo.createOrder(studentId: 's1', purpose: PayPurpose.custom, amount: 500), throwsUnimplementedError);
    final bodies = verify(() => remote.createOrder(captureAny())).captured;
    expect(bodies, [
      {'purpose': 'next_due'},
      {'studentId': 's1', 'purpose': 'custom', 'amount': 500},
    ]);
  });
}
