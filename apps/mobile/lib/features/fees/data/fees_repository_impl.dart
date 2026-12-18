import '../domain/entities/fee_models.dart';
import '../domain/fees_repository.dart';
import 'fees_remote_data_source.dart';

class FeesRepositoryImpl implements FeesRepository {
  FeesRepositoryImpl(this._remote, {Future<void> Function(Duration)? delay}) : _delay = delay ?? Future<void>.delayed;
  final FeesRemoteDataSource _remote;
  final Future<void> Function(Duration) _delay;

  @override
  Future<PortalFees> fees({String? studentId}) => _remote.fees(studentId);

  @override
  Future<PaymentOrder> createOrder({String? studentId, required PayPurpose purpose, int? amount}) => _remote.createOrder({
        'studentId': ?studentId,
        'purpose': purpose.wire,
        if (purpose == PayPurpose.custom) 'amount': ?amount,
      });

  @override
  Future<OrderStatus> orderStatus(String orderId) => _remote.orderStatus(orderId);

  @override
  Future<OrderStatus> completeSandbox(String orderId, {required bool success, String method = 'upi'}) =>
      _remote.sandbox(orderId, {'outcome': success ? 'success' : 'failure', 'method': method});

  @override
  Future<OrderStatus> waitForOutcome(String orderId, {Duration interval = const Duration(seconds: 2), Duration timeout = const Duration(minutes: 3)}) async {
    final deadline = DateTime.now().add(timeout);
    while (true) {
      final s = await _remote.orderStatus(orderId);
      if (s.status != OrderState.created || DateTime.now().isAfter(deadline)) return s;
      await _delay(interval);
    }
  }

  @override
  Future<List<int>> document(String path) => _remote.bytes(path);
}
