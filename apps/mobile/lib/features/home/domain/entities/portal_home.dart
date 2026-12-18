import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../fees/domain/entities/fee_models.dart';

part 'portal_home.freezed.dart';
part 'portal_home.g.dart';

/// `GET /api/portal/home` (`zPortalHome`) — student Home and parent Home per child.
@freezed
abstract class PortalHome with _$PortalHome {
  const factory PortalHome({
    required HomeStudent student,
    required FeeCard fee,
    PayInfo? pay,
    required HomeAttendance attendance,
    required PendingWork pendingWork,
    UpcomingExam? upcomingExam,
    LatestMarks? latestMarks,
    required TodayCard today,
    required ContactInfo contact,
  }) = _PortalHome;

  factory PortalHome.fromJson(Map<String, dynamic> json) => _$PortalHomeFromJson(json);
}

@freezed
abstract class HomeStudent with _$HomeStudent {
  const factory HomeStudent({
    required String studentId,
    required String enrollmentId,
    required String name,
    required String firstName,
    String? admissionNo,
    required String batchCode,
    required String courseName,
    required String kicker,
    required String batchLong,
  }) = _HomeStudent;

  factory HomeStudent.fromJson(Map<String, dynamic> json) => _$HomeStudentFromJson(json);
}

@freezed
abstract class HomeAttendance with _$HomeAttendance {
  const factory HomeAttendance({
    required int pct,
    required int attended,
    required int total,
    required int threshold,
    required bool low,
    required String line,
    required String note,
    String? next,
  }) = _HomeAttendance;

  factory HomeAttendance.fromJson(Map<String, dynamic> json) => _$HomeAttendanceFromJson(json);
}

@freezed
abstract class PendingWork with _$PendingWork {
  const factory PendingWork({required int count, required String note}) = _PendingWork;

  factory PendingWork.fromJson(Map<String, dynamic> json) => _$PendingWorkFromJson(json);
}

@freezed
abstract class UpcomingExam with _$UpcomingExam {
  const factory UpcomingExam({required String date, required String day, required String label}) = _UpcomingExam;

  factory UpcomingExam.fromJson(Map<String, dynamic> json) => _$UpcomingExamFromJson(json);
}

@freezed
abstract class LatestMarks with _$LatestMarks {
  const factory LatestMarks({required String score, required String label}) = _LatestMarks;

  factory LatestMarks.fromJson(Map<String, dynamic> json) => _$LatestMarksFromJson(json);
}

@JsonEnum()
enum TodayTone { present, absent, pending, none }

@freezed
abstract class TodayCard with _$TodayCard {
  const factory TodayCard({required String title, required String sub, @JsonKey(unknownEnumValue: TodayTone.none) required TodayTone tone}) = _TodayCard;

  factory TodayCard.fromJson(Map<String, dynamic> json) => _$TodayCardFromJson(json);
}

@freezed
abstract class ContactInfo with _$ContactInfo {
  const factory ContactInfo({@Default(<String>[]) List<String> teacherNames, required String staffHours}) = _ContactInfo;

  factory ContactInfo.fromJson(Map<String, dynamic> json) => _$ContactInfoFromJson(json);
}

/// `POST /api/portal/checkin` result.
@freezed
abstract class CheckInResult with _$CheckInResult {
  const factory CheckInResult({required String sessionLabel, required String status, required bool alreadyMarked}) = _CheckInResult;

  const CheckInResult._();

  /// "Marked present · DM-A Room 1" (same wording as the web toast).
  String get message {
    final parts = sessionLabel.split(' · ');
    final where = '${parts.first} ${parts.length > 1 ? parts.last : ''}'.trim();
    final what = status == 'L' ? 'late' : 'present';
    return alreadyMarked ? 'Already marked $what · $where' : 'Marked $what · $where';
  }

  factory CheckInResult.fromJson(Map<String, dynamic> json) => _$CheckInResultFromJson(json);
}

/// `POST /api/portal/messages` / `POST /api/portal/ptm` acknowledgement.
@freezed
abstract class PortalRequestAck with _$PortalRequestAck {
  const factory PortalRequestAck({required String id, required String note, String? slotLabel}) = _PortalRequestAck;

  factory PortalRequestAck.fromJson(Map<String, dynamic> json) => _$PortalRequestAckFromJson(json);
}
