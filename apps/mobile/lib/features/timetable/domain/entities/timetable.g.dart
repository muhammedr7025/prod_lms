// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'timetable.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TimetableItem _$TimetableItemFromJson(Map<String, dynamic> json) =>
    _TimetableItem(
      id: json['id'] as String,
      kind: $enumDecode(
        _$TimetableKindEnumMap,
        json['kind'],
        unknownValue: TimetableKind.classSession,
      ),
      title: json['title'] as String,
      sub: json['sub'] as String,
      tag: json['tag'] as String,
      tagVariant: $enumDecode(
        _$TagVariantEnumMap,
        json['tagVariant'],
        unknownValue: TagVariant.neutral,
      ),
    );

Map<String, dynamic> _$TimetableItemToJson(_TimetableItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kind': _$TimetableKindEnumMap[instance.kind]!,
      'title': instance.title,
      'sub': instance.sub,
      'tag': instance.tag,
      'tagVariant': _$TagVariantEnumMap[instance.tagVariant]!,
    };

const _$TimetableKindEnumMap = {
  TimetableKind.classSession: 'class',
  TimetableKind.exam: 'exam',
  TimetableKind.holiday: 'holiday',
};

const _$TagVariantEnumMap = {
  TagVariant.accent: 'accent',
  TagVariant.neutral: 'neutral',
  TagVariant.outline: 'outline',
  TagVariant.ink: 'ink',
  TagVariant.solid: 'solid',
  TagVariant.plain: 'plain',
};

_TimetableDay _$TimetableDayFromJson(Map<String, dynamic> json) =>
    _TimetableDay(
      date: json['date'] as String,
      label: json['label'] as String,
      today: json['today'] as bool,
      past: json['past'] as bool,
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => TimetableItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <TimetableItem>[],
    );

Map<String, dynamic> _$TimetableDayToJson(_TimetableDay instance) =>
    <String, dynamic>{
      'date': instance.date,
      'label': instance.label,
      'today': instance.today,
      'past': instance.past,
      'items': instance.items.map((e) => e.toJson()).toList(),
    };

_PortalTimetable _$PortalTimetableFromJson(Map<String, dynamic> json) =>
    _PortalTimetable(
      kicker: json['kicker'] as String,
      monday: json['monday'] as String,
      prev: json['prev'] as String,
      next: json['next'] as String,
      isCurrent: json['isCurrent'] as bool,
      days:
          (json['days'] as List<dynamic>?)
              ?.map((e) => TimetableDay.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <TimetableDay>[],
    );

Map<String, dynamic> _$PortalTimetableToJson(_PortalTimetable instance) =>
    <String, dynamic>{
      'kicker': instance.kicker,
      'monday': instance.monday,
      'prev': instance.prev,
      'next': instance.next,
      'isCurrent': instance.isCurrent,
      'days': instance.days.map((e) => e.toJson()).toList(),
    };
