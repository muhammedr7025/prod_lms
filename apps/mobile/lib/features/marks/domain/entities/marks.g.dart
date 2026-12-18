// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'marks.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MarkComponent _$MarkComponentFromJson(Map<String, dynamic> json) =>
    _MarkComponent(
      name: json['name'] as String,
      score: (json['score'] as num?)?.toDouble(),
      max: (json['max'] as num).toDouble(),
    );

Map<String, dynamic> _$MarkComponentToJson(_MarkComponent instance) =>
    <String, dynamic>{
      'name': instance.name,
      'score': instance.score,
      'max': instance.max,
    };

_MarkItem _$MarkItemFromJson(Map<String, dynamic> json) => _MarkItem(
  examId: json['examId'] as String,
  when: json['when'] as String,
  name: json['name'] as String,
  score: (json['score'] as num).toDouble(),
  max: (json['max'] as num).toDouble(),
  pct: (json['pct'] as num).toInt(),
  grade: json['grade'] as String,
  meta: json['meta'] as String,
  components:
      (json['components'] as List<dynamic>?)
          ?.map((e) => MarkComponent.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <MarkComponent>[],
);

Map<String, dynamic> _$MarkItemToJson(_MarkItem instance) => <String, dynamic>{
  'examId': instance.examId,
  'when': instance.when,
  'name': instance.name,
  'score': instance.score,
  'max': instance.max,
  'pct': instance.pct,
  'grade': instance.grade,
  'meta': instance.meta,
  'components': instance.components.map((e) => e.toJson()).toList(),
};

_TrendPoint _$TrendPointFromJson(Map<String, dynamic> json) => _TrendPoint(
  label: json['label'] as String,
  pct: (json['pct'] as num).toInt(),
);

Map<String, dynamic> _$TrendPointToJson(_TrendPoint instance) =>
    <String, dynamic>{'label': instance.label, 'pct': instance.pct};

_PortalMarks _$PortalMarksFromJson(Map<String, dynamic> json) => _PortalMarks(
  kicker: json['kicker'] as String,
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => MarkItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <MarkItem>[],
  trend:
      (json['trend'] as List<dynamic>?)
          ?.map((e) => TrendPoint.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <TrendPoint>[],
  nextExam: json['nextExam'] as String?,
  reportCardUrl: json['reportCardUrl'] as String?,
  note: json['note'] as String,
);

Map<String, dynamic> _$PortalMarksToJson(_PortalMarks instance) =>
    <String, dynamic>{
      'kicker': instance.kicker,
      'items': instance.items.map((e) => e.toJson()).toList(),
      'trend': instance.trend.map((e) => e.toJson()).toList(),
      'nextExam': instance.nextExam,
      'reportCardUrl': instance.reportCardUrl,
      'note': instance.note,
    };
