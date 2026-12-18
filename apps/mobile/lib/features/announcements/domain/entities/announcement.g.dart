// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'announcement.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Announcement _$AnnouncementFromJson(Map<String, dynamic> json) =>
    _Announcement(
      id: json['id'] as String,
      kicker: json['kicker'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      pinned: json['pinned'] as bool,
      publishAt: DateTime.parse(json['publishAt'] as String),
      expiresAt: json['expiresAt'] == null
          ? null
          : DateTime.parse(json['expiresAt'] as String),
      ackRequired: json['ackRequired'] as bool,
      readAt: json['readAt'] == null
          ? null
          : DateTime.parse(json['readAt'] as String),
      ackedAt: json['ackedAt'] == null
          ? null
          : DateTime.parse(json['ackedAt'] as String),
      authorName: json['authorName'] as String,
    );

Map<String, dynamic> _$AnnouncementToJson(_Announcement instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kicker': instance.kicker,
      'title': instance.title,
      'body': instance.body,
      'pinned': instance.pinned,
      'publishAt': instance.publishAt.toIso8601String(),
      'expiresAt': instance.expiresAt?.toIso8601String(),
      'ackRequired': instance.ackRequired,
      'readAt': instance.readAt?.toIso8601String(),
      'ackedAt': instance.ackedAt?.toIso8601String(),
      'authorName': instance.authorName,
    };

_AnnouncementFeed _$AnnouncementFeedFromJson(Map<String, dynamic> json) =>
    _AnnouncementFeed(
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => Announcement.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Announcement>[],
      unread: (json['unread'] as num).toInt(),
    );

Map<String, dynamic> _$AnnouncementFeedToJson(_AnnouncementFeed instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'unread': instance.unread,
    };
