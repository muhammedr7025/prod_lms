// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WorkSubmission _$WorkSubmissionFromJson(Map<String, dynamic> json) =>
    _WorkSubmission(
      submittedAt: DateTime.parse(json['submittedAt'] as String),
      line: json['line'] as String,
      fileName: json['fileName'] as String?,
      text: json['text'] as String?,
      feedback: json['feedback'] as String?,
    );

Map<String, dynamic> _$WorkSubmissionToJson(_WorkSubmission instance) =>
    <String, dynamic>{
      'submittedAt': instance.submittedAt.toIso8601String(),
      'line': instance.line,
      'fileName': instance.fileName,
      'text': instance.text,
      'feedback': instance.feedback,
    };

_WorkItem _$WorkItemFromJson(Map<String, dynamic> json) => _WorkItem(
  id: json['id'] as String,
  batchCode: json['batchCode'] as String,
  title: json['title'] as String,
  instructions: json['instructions'] as String?,
  dueLabel: json['dueLabel'] as String,
  max: (json['max'] as num).toInt(),
  status: $enumDecode(
    _$WorkStatusEnumMap,
    json['status'],
    unknownValue: WorkStatus.closed,
  ),
  statusLabel: json['statusLabel'] as String,
  tagVariant: $enumDecode(
    _$TagVariantEnumMap,
    json['tagVariant'],
    unknownValue: TagVariant.neutral,
  ),
  canSubmit: json['canSubmit'] as bool,
  blockedReason: json['blockedReason'] as String?,
  submission: json['submission'] == null
      ? null
      : WorkSubmission.fromJson(json['submission'] as Map<String, dynamic>),
);

Map<String, dynamic> _$WorkItemToJson(_WorkItem instance) => <String, dynamic>{
  'id': instance.id,
  'batchCode': instance.batchCode,
  'title': instance.title,
  'instructions': instance.instructions,
  'dueLabel': instance.dueLabel,
  'max': instance.max,
  'status': _$WorkStatusEnumMap[instance.status]!,
  'statusLabel': instance.statusLabel,
  'tagVariant': _$TagVariantEnumMap[instance.tagVariant]!,
  'canSubmit': instance.canSubmit,
  'blockedReason': instance.blockedReason,
  'submission': instance.submission?.toJson(),
};

const _$WorkStatusEnumMap = {
  WorkStatus.pending: 'pending',
  WorkStatus.submitted: 'submitted',
  WorkStatus.graded: 'graded',
  WorkStatus.late: 'late',
  WorkStatus.closed: 'closed',
};

const _$TagVariantEnumMap = {
  TagVariant.accent: 'accent',
  TagVariant.neutral: 'neutral',
  TagVariant.outline: 'outline',
  TagVariant.ink: 'ink',
  TagVariant.solid: 'solid',
  TagVariant.plain: 'plain',
};

_PortalWork _$PortalWorkFromJson(Map<String, dynamic> json) => _PortalWork(
  kicker: json['kicker'] as String,
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => WorkItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <WorkItem>[],
  footer: json['footer'] as String,
);

Map<String, dynamic> _$PortalWorkToJson(_PortalWork instance) =>
    <String, dynamic>{
      'kicker': instance.kicker,
      'items': instance.items.map((e) => e.toJson()).toList(),
      'footer': instance.footer,
    };

_UploadedFile _$UploadedFileFromJson(Map<String, dynamic> json) =>
    _UploadedFile(
      id: json['id'] as String,
      filename: json['filename'] as String,
      mime: json['mime'] as String?,
      size: (json['size'] as num?)?.toInt(),
    );

Map<String, dynamic> _$UploadedFileToJson(_UploadedFile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'filename': instance.filename,
      'mime': instance.mime,
      'size': instance.size,
    };
