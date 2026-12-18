import '../../../core/network/api_client.dart';
import '../../../core/network/api_paths.dart';
import '../domain/entities/alerts.dart';

class AlertsRemoteDataSource {
  AlertsRemoteDataSource(this._api);
  final ApiClient _api;

  Future<PortalAlerts> alerts() => _api.get(ApiPaths.alerts, (j) => PortalAlerts.fromJson(asJson(j)));
}
