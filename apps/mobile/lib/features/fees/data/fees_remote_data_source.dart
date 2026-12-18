import '../../../core/network/api_client.dart';
import '../../../core/network/api_paths.dart';
import '../domain/entities/fee_models.dart';

class FeesRemoteDataSource {
  FeesRemoteDataSource(this._api);
  final ApiClient _api;

  Future<PortalFees> fees(String? studentId) => _api.get(ApiPaths.fees, (j) => PortalFees.fromJson(asJson(j)), query: {'studentId': studentId});

  Future<PaymentOrder> createOrder(Map<String, Object?> body) => _api.post(ApiPaths.paymentOrders, (j) => PaymentOrder.fromJson(asJson(j)), body: body);

  Future<OrderStatus> orderStatus(String id) => _api.get(ApiPaths.paymentOrder(id), (j) => OrderStatus.fromJson(asJson(j)));

  Future<OrderStatus> sandbox(String id, Map<String, Object?> body) =>
      _api.post(ApiPaths.paymentSandbox(id), (j) => OrderStatus.fromJson(asJson(j)), body: body);

  Future<List<int>> bytes(String path) => _api.getBytes(path);
}
