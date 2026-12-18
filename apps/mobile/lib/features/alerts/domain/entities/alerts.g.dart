// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alerts.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PortalAlert _$PortalAlertFromJson(Map<String, dynamic> json) => _PortalAlert(
  id: json['id'] as String,
  kind: json['kind'] as String,
  tagVariant: $enumDecode(
    _$TagVariantEnumMap,
    json['tagVariant'],
    unknownValue: TagVariant.neutral,
  ),
  attention: json['attention'] as bool,
  when: json['when'] as String,
  title: json['title'] as String,
  body: json['body'] as String,
  link: json['link'] as String?,
);

Map<String, dynamic> _$PortalAlertToJson(_PortalAlert instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kind': instance.kind,
      'tagVariant': _$TagVariantEnumMap[instance.tagVariant]!,
      'attention': instance.attention,
      'when': instance.when,
      'title': instance.title,
      'body': instance.body,
      'link': instance.link,
    };

const _$TagVariantEnumMap = {
  TagVariant.accent: 'accent',
  TagVariant.neutral: 'neutral',
  TagVariant.outline: 'outline',
  TagVariant.ink: 'ink',
  TagVariant.solid: 'solid',
  TagVariant.plain: 'plain',
};

_AlertChannel _$AlertChannelFromJson(Map<String, dynamic> json) =>
    _AlertChannel(
      label: json['label'] as String,
      value: json['value'] as String,
      tagVariant: $enumDecode(
        _$TagVariantEnumMap,
        json['tagVariant'],
        unknownValue: TagVariant.neutral,
      ),
    );

Map<String, dynamic> _$AlertChannelToJson(_AlertChannel instance) =>
    <String, dynamic>{
      'label': instance.label,
      'value': instance.value,
      'tagVariant': _$TagVariantEnumMap[instance.tagVariant]!,
    };

_PortalAlerts _$PortalAlertsFromJson(Map<String, dynamic> json) =>
    _PortalAlerts(
      kicker: json['kicker'] as String,
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => PortalAlert.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <PortalAlert>[],
      channels:
          (json['channels'] as List<dynamic>?)
              ?.map((e) => AlertChannel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AlertChannel>[],
    );

Map<String, dynamic> _$PortalAlertsToJson(_PortalAlerts instance) =>
    <String, dynamic>{
      'kicker': instance.kicker,
      'items': instance.items.map((e) => e.toJson()).toList(),
      'channels': instance.channels.map((e) => e.toJson()).toList(),
    };
