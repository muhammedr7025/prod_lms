import 'entities/alerts.dart';

abstract interface class AlertsRepository {
  /// Alerts across all linked children.
  Future<PortalAlerts> alerts();
}
