import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/models/tag_variant.dart';

part 'alerts.freezed.dart';
part 'alerts.g.dart';

@freezed
abstract class PortalAlert with _$PortalAlert {
  const factory PortalAlert({
    required String id,
    /// "Absence" / "Fee overdue" / "Payment" / "Marks" …
    required String kind,
    @JsonKey(unknownEnumValue: TagVariant.neutral) required TagVariant tagVariant,
    /// Ink border for absence & overdue.
    required bool attention,
    required String when,
    required String title,
    required String body,
    String? link,
  }) = _PortalAlert;

  factory PortalAlert.fromJson(Map<String, dynamic> json) => _$PortalAlertFromJson(json);
}

@freezed
abstract class AlertChannel with _$AlertChannel {
  const factory AlertChannel({required String label, required String value, @JsonKey(unknownEnumValue: TagVariant.neutral) required TagVariant tagVariant}) =
      _AlertChannel;

  factory AlertChannel.fromJson(Map<String, dynamic> json) => _$AlertChannelFromJson(json);
}

/// `GET /api/portal/alerts` (`zPortalAlerts`).
@freezed
abstract class PortalAlerts with _$PortalAlerts {
  const factory PortalAlerts({required String kicker, @Default(<PortalAlert>[]) List<PortalAlert> items, @Default(<AlertChannel>[]) List<AlertChannel> channels}) =
      _PortalAlerts;

  factory PortalAlerts.fromJson(Map<String, dynamic> json) => _$PortalAlertsFromJson(json);
}
