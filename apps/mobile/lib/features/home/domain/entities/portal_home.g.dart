// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'portal_home.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PortalHome _$PortalHomeFromJson(Map<String, dynamic> json) => _PortalHome(
  student: HomeStudent.fromJson(json['student'] as Map<String, dynamic>),
  fee: FeeCard.fromJson(json['fee'] as Map<String, dynamic>),
  pay: json['pay'] == null
      ? null
      : PayInfo.fromJson(json['pay'] as Map<String, dynamic>),
  attendance: HomeAttendance.fromJson(
    json['attendance'] as Map<String, dynamic>,
  ),
  pendingWork: PendingWork.fromJson(
    json['pendingWork'] as Map<String, dynamic>,
  ),
  upcomingExam: json['upcomingExam'] == null
      ? null
      : UpcomingExam.fromJson(json['upcomingExam'] as Map<String, dynamic>),
  latestMarks: json['latestMarks'] == null
      ? null
      : LatestMarks.fromJson(json['latestMarks'] as Map<String, dynamic>),
  today: TodayCard.fromJson(json['today'] as Map<String, dynamic>),
  contact: ContactInfo.fromJson(json['contact'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PortalHomeToJson(_PortalHome instance) =>
    <String, dynamic>{
      'student': instance.student.toJson(),
      'fee': instance.fee.toJson(),
      'pay': instance.pay?.toJson(),
      'attendance': instance.attendance.toJson(),
      'pendingWork': instance.pendingWork.toJson(),
      'upcomingExam': instance.upcomingExam?.toJson(),
      'latestMarks': instance.latestMarks?.toJson(),
      'today': instance.today.toJson(),
      'contact': instance.contact.toJson(),
    };

_HomeStudent _$HomeStudentFromJson(Map<String, dynamic> json) => _HomeStudent(
  studentId: json['studentId'] as String,
  enrollmentId: json['enrollmentId'] as String,
  name: json['name'] as String,
  firstName: json['firstName'] as String,
  admissionNo: json['admissionNo'] as String?,
  batchCode: json['batchCode'] as String,
  courseName: json['courseName'] as String,
  kicker: json['kicker'] as String,
  batchLong: json['batchLong'] as String,
);

Map<String, dynamic> _$HomeStudentToJson(_HomeStudent instance) =>
    <String, dynamic>{
      'studentId': instance.studentId,
      'enrollmentId': instance.enrollmentId,
      'name': instance.name,
      'firstName': instance.firstName,
      'admissionNo': instance.admissionNo,
      'batchCode': instance.batchCode,
      'courseName': instance.courseName,
      'kicker': instance.kicker,
      'batchLong': instance.batchLong,
    };

_HomeAttendance _$HomeAttendanceFromJson(Map<String, dynamic> json) =>
    _HomeAttendance(
      pct: (json['pct'] as num).toInt(),
      attended: (json['attended'] as num).toInt(),
      total: (json['total'] as num).toInt(),
      threshold: (json['threshold'] as num).toInt(),
      low: json['low'] as bool,
      line: json['line'] as String,
      note: json['note'] as String,
      next: json['next'] as String?,
    );

Map<String, dynamic> _$HomeAttendanceToJson(_HomeAttendance instance) =>
    <String, dynamic>{
      'pct': instance.pct,
      'attended': instance.attended,
      'total': instance.total,
      'threshold': instance.threshold,
      'low': instance.low,
      'line': instance.line,
      'note': instance.note,
      'next': instance.next,
    };

_PendingWork _$PendingWorkFromJson(Map<String, dynamic> json) => _PendingWork(
  count: (json['count'] as num).toInt(),
  note: json['note'] as String,
);

Map<String, dynamic> _$PendingWorkToJson(_PendingWork instance) =>
    <String, dynamic>{'count': instance.count, 'note': instance.note};

_UpcomingExam _$UpcomingExamFromJson(Map<String, dynamic> json) =>
    _UpcomingExam(
      date: json['date'] as String,
      day: json['day'] as String,
      label: json['label'] as String,
    );

Map<String, dynamic> _$UpcomingExamToJson(_UpcomingExam instance) =>
    <String, dynamic>{
      'date': instance.date,
      'day': instance.day,
      'label': instance.label,
    };

_LatestMarks _$LatestMarksFromJson(Map<String, dynamic> json) => _LatestMarks(
  score: json['score'] as String,
  label: json['label'] as String,
);

Map<String, dynamic> _$LatestMarksToJson(_LatestMarks instance) =>
    <String, dynamic>{'score': instance.score, 'label': instance.label};

_TodayCard _$TodayCardFromJson(Map<String, dynamic> json) => _TodayCard(
  title: json['title'] as String,
  sub: json['sub'] as String,
  tone: $enumDecode(
    _$TodayToneEnumMap,
    json['tone'],
    unknownValue: TodayTone.none,
  ),
);

Map<String, dynamic> _$TodayCardToJson(_TodayCard instance) =>
    <String, dynamic>{
      'title': instance.title,
      'sub': instance.sub,
      'tone': _$TodayToneEnumMap[instance.tone]!,
    };

const _$TodayToneEnumMap = {
  TodayTone.present: 'present',
  TodayTone.absent: 'absent',
  TodayTone.pending: 'pending',
  TodayTone.none: 'none',
};

_ContactInfo _$ContactInfoFromJson(Map<String, dynamic> json) => _ContactInfo(
  teacherNames:
      (json['teacherNames'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  staffHours: json['staffHours'] as String,
);

Map<String, dynamic> _$ContactInfoToJson(_ContactInfo instance) =>
    <String, dynamic>{
      'teacherNames': instance.teacherNames,
      'staffHours': instance.staffHours,
    };

_CheckInResult _$CheckInResultFromJson(Map<String, dynamic> json) =>
    _CheckInResult(
      sessionLabel: json['sessionLabel'] as String,
      status: json['status'] as String,
      alreadyMarked: json['alreadyMarked'] as bool,
    );

Map<String, dynamic> _$CheckInResultToJson(_CheckInResult instance) =>
    <String, dynamic>{
      'sessionLabel': instance.sessionLabel,
      'status': instance.status,
      'alreadyMarked': instance.alreadyMarked,
    };

_PortalRequestAck _$PortalRequestAckFromJson(Map<String, dynamic> json) =>
    _PortalRequestAck(
      id: json['id'] as String,
      note: json['note'] as String,
      slotLabel: json['slotLabel'] as String?,
    );

Map<String, dynamic> _$PortalRequestAckToJson(_PortalRequestAck instance) =>
    <String, dynamic>{
      'id': instance.id,
      'note': instance.note,
      'slotLabel': instance.slotLabel,
    };
