import '../../../core/network/api_client.dart';
import '../../../core/network/api_paths.dart';
import '../domain/entities/portal_home.dart';

class HomeRemoteDataSource {
  HomeRemoteDataSource(this._api);
  final ApiClient _api;

  Future<PortalHome> home(String? studentId) =>
      _api.get(ApiPaths.home, (j) => PortalHome.fromJson(asJson(j)), query: {'studentId': studentId});

  Future<CheckInResult> checkIn(String code) => _api.post(ApiPaths.checkin, (j) => CheckInResult.fromJson(asJson(j)), body: {'code': code});

  Future<PortalRequestAck> message(Map<String, Object?> body) => _api.post(ApiPaths.messages, (j) => PortalRequestAck.fromJson(asJson(j)), body: body);

  Future<PortalRequestAck> ptm(Map<String, Object?> body) => _api.post(ApiPaths.ptm, (j) => PortalRequestAck.fromJson(asJson(j)), body: body);
}
