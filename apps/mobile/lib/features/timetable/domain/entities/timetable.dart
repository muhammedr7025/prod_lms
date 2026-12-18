import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/models/tag_variant.dart';

part 'timetable.freezed.dart';
part 'timetable.g.dart';

/// `class` is a Dart keyword, hence `classSession`.
@JsonEnum()
enum TimetableKind {
  @JsonValue('class')
  classSession,
  exam,
  holiday,
}

@freezed
abstract class TimetableItem with _$TimetableItem {
  const factory TimetableItem({
    required String id,
    @JsonKey(unknownEnumValue: TimetableKind.classSession) required TimetableKind kind,
    required String title,
    required String sub,
    required String tag,
    @JsonKey(unknownEnumValue: TagVariant.neutral) required TagVariant tagVariant,
  }) = _TimetableItem;

  factory TimetableItem.fromJson(Map<String, dynamic> json) => _$TimetableItemFromJson(json);
}

@freezed
abstract class TimetableDay with _$TimetableDay {
  const factory TimetableDay({
    required String date,
    /// "Mon 13 Oct"
    required String label,
    required bool today,
    required bool past,
    @Default(<TimetableItem>[]) List<TimetableItem> items,
  }) = _TimetableDay;

  factory TimetableDay.fromJson(Map<String, dynamic> json) => _$TimetableDayFromJson(json);
}

/// `GET /api/portal/timetable?week=` (`zPortalTimetable`).
@freezed
abstract class PortalTimetable with _$PortalTimetable {
  const factory PortalTimetable({
    required String kicker,
    required String monday,
    required String prev,
    required String next,
    required bool isCurrent,
    @Default(<TimetableDay>[]) List<TimetableDay> days,
  }) = _PortalTimetable;

  factory PortalTimetable.fromJson(Map<String, dynamic> json) => _$PortalTimetableFromJson(json);
}
