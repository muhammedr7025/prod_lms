import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/models/tag_variant.dart';

part 'work.freezed.dart';
part 'work.g.dart';

@JsonEnum()
enum WorkStatus { pending, submitted, graded, late, closed }

@freezed
abstract class WorkSubmission with _$WorkSubmission {
  const factory WorkSubmission({
    required DateTime submittedAt,
    /// "Submitted Sun 11 Oct 18:00 · 1 day late"
    required String line,
    String? fileName,
    String? text,
    String? feedback,
  }) = _WorkSubmission;

  factory WorkSubmission.fromJson(Map<String, dynamic> json) => _$WorkSubmissionFromJson(json);
}

/// One assignment (`zWorkItem`).
@freezed
abstract class WorkItem with _$WorkItem {
  const factory WorkItem({
    required String id,
    required String batchCode,
    required String title,
    String? instructions,
    required String dueLabel,
    required int max,
    @JsonKey(unknownEnumValue: WorkStatus.closed) required WorkStatus status,
    required String statusLabel,
    @JsonKey(unknownEnumValue: TagVariant.neutral) required TagVariant tagVariant,
    required bool canSubmit,
    String? blockedReason,
    WorkSubmission? submission,
  }) = _WorkItem;

  factory WorkItem.fromJson(Map<String, dynamic> json) => _$WorkItemFromJson(json);
}

/// `GET /api/portal/work`.
@freezed
abstract class PortalWork with _$PortalWork {
  const factory PortalWork({required String kicker, @Default(<WorkItem>[]) List<WorkItem> items, required String footer}) = _PortalWork;

  factory PortalWork.fromJson(Map<String, dynamic> json) => _$PortalWorkFromJson(json);
}

/// `POST /api/files?purpose=submission` result.
@freezed
abstract class UploadedFile with _$UploadedFile {
  const factory UploadedFile({required String id, required String filename, String? mime, int? size}) = _UploadedFile;

  factory UploadedFile.fromJson(Map<String, dynamic> json) => _$UploadedFileFromJson(json);
}
