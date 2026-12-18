// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notes.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NoteItem _$NoteItemFromJson(Map<String, dynamic> json) => _NoteItem(
  id: json['id'] as String,
  title: json['title'] as String,
  type: json['type'] as String,
  meta: json['meta'] as String,
  status: $enumDecode(
    _$NoteStatusEnumMap,
    json['status'],
    unknownValue: NoteStatus.scheduled,
  ),
  label: json['label'] as String,
  tagVariant: $enumDecode(
    _$TagVariantEnumMap,
    json['tagVariant'],
    unknownValue: TagVariant.neutral,
  ),
);

Map<String, dynamic> _$NoteItemToJson(_NoteItem instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'type': instance.type,
  'meta': instance.meta,
  'status': _$NoteStatusEnumMap[instance.status]!,
  'label': instance.label,
  'tagVariant': _$TagVariantEnumMap[instance.tagVariant]!,
};

const _$NoteStatusEnumMap = {
  NoteStatus.open: 'open',
  NoteStatus.locked: 'locked',
  NoteStatus.scheduled: 'scheduled',
};

const _$TagVariantEnumMap = {
  TagVariant.accent: 'accent',
  TagVariant.neutral: 'neutral',
  TagVariant.outline: 'outline',
  TagVariant.ink: 'ink',
  TagVariant.solid: 'solid',
  TagVariant.plain: 'plain',
};

_NoteGroup _$NoteGroupFromJson(Map<String, dynamic> json) => _NoteGroup(
  module: json['module'] as String,
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => NoteItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <NoteItem>[],
);

Map<String, dynamic> _$NoteGroupToJson(_NoteGroup instance) =>
    <String, dynamic>{
      'module': instance.module,
      'items': instance.items.map((e) => e.toJson()).toList(),
    };

_LockedBanner _$LockedBannerFromJson(Map<String, dynamic> json) =>
    _LockedBanner(
      text: json['text'] as String,
      payLabel: json['payLabel'] as String,
    );

Map<String, dynamic> _$LockedBannerToJson(_LockedBanner instance) =>
    <String, dynamic>{'text': instance.text, 'payLabel': instance.payLabel};

_PortalNotes _$PortalNotesFromJson(Map<String, dynamic> json) => _PortalNotes(
  kicker: json['kicker'] as String,
  available: (json['available'] as num).toInt(),
  total: (json['total'] as num).toInt(),
  lockedBanner: json['lockedBanner'] == null
      ? null
      : LockedBanner.fromJson(json['lockedBanner'] as Map<String, dynamic>),
  pay: json['pay'] == null
      ? null
      : PayInfo.fromJson(json['pay'] as Map<String, dynamic>),
  groups:
      (json['groups'] as List<dynamic>?)
          ?.map((e) => NoteGroup.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <NoteGroup>[],
);

Map<String, dynamic> _$PortalNotesToJson(_PortalNotes instance) =>
    <String, dynamic>{
      'kicker': instance.kicker,
      'available': instance.available,
      'total': instance.total,
      'lockedBanner': instance.lockedBanner?.toJson(),
      'pay': instance.pay?.toJson(),
      'groups': instance.groups.map((e) => e.toJson()).toList(),
    };

_NoteOpen _$NoteOpenFromJson(Map<String, dynamic> json) => _NoteOpen(
  kind: json['kind'] as String,
  url: json['url'] as String,
  expiresAt: json['expiresAt'] == null
      ? null
      : DateTime.parse(json['expiresAt'] as String),
  watermarked: json['watermarked'] as bool,
);

Map<String, dynamic> _$NoteOpenToJson(_NoteOpen instance) => <String, dynamic>{
  'kind': instance.kind,
  'url': instance.url,
  'expiresAt': instance.expiresAt?.toIso8601String(),
  'watermarked': instance.watermarked,
};
