import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/models/tag_variant.dart';
import '../../../fees/domain/entities/fee_models.dart';

part 'notes.freezed.dart';
part 'notes.g.dart';

@JsonEnum()
enum NoteStatus { open, locked, scheduled }

@freezed
abstract class NoteItem with _$NoteItem {
  const factory NoteItem({
    required String id,
    required String title,
    /// PDF | Slides | Video | XLSX | ZIP | Link
    required String type,
    required String meta,
    @JsonKey(unknownEnumValue: NoteStatus.scheduled) required NoteStatus status,
    /// "Open" / "Locked · Pay now" / "Scheduled · 24 Oct"
    required String label,
    @JsonKey(unknownEnumValue: TagVariant.neutral) required TagVariant tagVariant,
  }) = _NoteItem;

  factory NoteItem.fromJson(Map<String, dynamic> json) => _$NoteItemFromJson(json);
}

@freezed
abstract class NoteGroup with _$NoteGroup {
  const factory NoteGroup({required String module, @Default(<NoteItem>[]) List<NoteItem> items}) = _NoteGroup;

  factory NoteGroup.fromJson(Map<String, dynamic> json) => _$NoteGroupFromJson(json);
}

@freezed
abstract class LockedBanner with _$LockedBanner {
  const factory LockedBanner({required String text, required String payLabel}) = _LockedBanner;

  factory LockedBanner.fromJson(Map<String, dynamic> json) => _$LockedBannerFromJson(json);
}

/// `GET /api/portal/notes` (`zPortalNotes`).
@freezed
abstract class PortalNotes with _$PortalNotes {
  const factory PortalNotes({
    required String kicker,
    required int available,
    required int total,
    LockedBanner? lockedBanner,
    PayInfo? pay,
    @Default(<NoteGroup>[]) List<NoteGroup> groups,
  }) = _PortalNotes;

  factory PortalNotes.fromJson(Map<String, dynamic> json) => _$PortalNotesFromJson(json);
}

/// `POST /api/portal/notes/:id/open` — a 5-minute signed URL.
@freezed
abstract class NoteOpen with _$NoteOpen {
  const factory NoteOpen({required String kind, required String url, DateTime? expiresAt, required bool watermarked}) = _NoteOpen;

  factory NoteOpen.fromJson(Map<String, dynamic> json) => _$NoteOpenFromJson(json);
}
