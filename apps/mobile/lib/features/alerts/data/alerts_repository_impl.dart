import '../domain/alerts_repository.dart';
import '../domain/entities/alerts.dart';
import 'alerts_remote_data_source.dart';

class AlertsRepositoryImpl implements AlertsRepository {
  AlertsRepositoryImpl(this._remote);
  final AlertsRemoteDataSource _remote;

  @override
  Future<PortalAlerts> alerts() => _remote.alerts();
}
