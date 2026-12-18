// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AttendanceEntry _$AttendanceEntryFromJson(Map<String, dynamic> json) =>
    _AttendanceEntry(
      id: json['id'] as String,
      date: json['date'] as String,
      dateLabel: json['dateLabel'] as String,
      topic: json['topic'] as String,
      status: json['status'] as String,
      label: json['label'] as String,
      tagVariant: $enumDecode(
        _$TagVariantEnumMap,
        json['tagVariant'],
        unknownValue: TagVariant.neutral,
      ),
    );

Map<String, dynamic> _$AttendanceEntryToJson(_AttendanceEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date': instance.date,
      'dateLabel': instance.dateLabel,
      'topic': instance.topic,
      'status': instance.status,
      'label': instance.label,
      'tagVariant': _$TagVariantEnumMap[instance.tagVariant]!,
    };

const _$TagVariantEnumMap = {
  TagVariant.accent: 'accent',
  TagVariant.neutral: 'neutral',
  TagVariant.outline: 'outline',
  TagVariant.ink: 'ink',
  TagVariant.solid: 'solid',
  TagVariant.plain: 'plain',
};

_PortalAttendance _$PortalAttendanceFromJson(Map<String, dynamic> json) =>
    _PortalAttendance(
      kicker: json['kicker'] as String,
      pct: (json['pct'] as num).toInt(),
      threshold: (json['threshold'] as num).toInt(),
      low: json['low'] as bool,
      history:
          (json['history'] as List<dynamic>?)
              ?.map((e) => AttendanceEntry.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AttendanceEntry>[],
      footer: json['footer'] as String,
    );

Map<String, dynamic> _$PortalAttendanceToJson(_PortalAttendance instance) =>
    <String, dynamic>{
      'kicker': instance.kicker,
      'pct': instance.pct,
      'threshold': instance.threshold,
      'low': instance.low,
      'history': instance.history.map((e) => e.toJson()).toList(),
      'footer': instance.footer,
    };
