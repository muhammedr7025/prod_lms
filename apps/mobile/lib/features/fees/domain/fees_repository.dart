import 'entities/fee_models.dart';

abstract interface class FeesRepository {
  Future<PortalFees> fees({String? studentId});

  /// Creates a payment order. Amounts are recomputed by the server; [amount]
  /// (paise) only for [PayPurpose.custom].
  Future<PaymentOrder> createOrder({String? studentId, required PayPurpose purpose, int? amount});

  Future<OrderStatus> orderStatus(String orderId);

  /// Sandbox gateway only (dev): simulate the payer finishing checkout.
  Future<OrderStatus> completeSandbox(String orderId, {required bool success, String method = 'upi'});

  /// Polls until the order is paid/failed/expired or [timeout] passes.
  Future<OrderStatus> waitForOutcome(String orderId, {Duration interval = const Duration(seconds: 2), Duration timeout = const Duration(minutes: 3)});

  /// A PDF the server renders (receipt, invoice, statement, report card).
  Future<List<int>> document(String path);
}
