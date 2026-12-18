import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/models/tag_variant.dart';

part 'attendance.freezed.dart';
part 'attendance.g.dart';

@freezed
abstract class AttendanceEntry with _$AttendanceEntry {
  const factory AttendanceEntry({
    required String id,
    required String date,
    /// "Fri 9 Oct · 09:00"
    required String dateLabel,
    required String topic,
    /// P | A | L | E
    required String status,
    required String label,
    @JsonKey(unknownEnumValue: TagVariant.neutral) required TagVariant tagVariant,
  }) = _AttendanceEntry;

  factory AttendanceEntry.fromJson(Map<String, dynamic> json) => _$AttendanceEntryFromJson(json);
}

/// `GET /api/portal/attendance` (`zPortalAttendance`).
@freezed
abstract class PortalAttendance with _$PortalAttendance {
  const factory PortalAttendance({
    required String kicker,
    required int pct,
    required int threshold,
    required bool low,
    @Default(<AttendanceEntry>[]) List<AttendanceEntry> history,
    required String footer,
  }) = _PortalAttendance;

  factory PortalAttendance.fromJson(Map<String, dynamic> json) => _$PortalAttendanceFromJson(json);
}
