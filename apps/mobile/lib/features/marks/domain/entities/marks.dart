import 'package:freezed_annotation/freezed_annotation.dart';

part 'marks.freezed.dart';
part 'marks.g.dart';

@freezed
abstract class MarkComponent with _$MarkComponent {
  const factory MarkComponent({required String name, double? score, required double max}) = _MarkComponent;

  factory MarkComponent.fromJson(Map<String, dynamic> json) => _$MarkComponentFromJson(json);
}

/// One published exam result (`zMarkItem`).
@freezed
abstract class MarkItem with _$MarkItem {
  const factory MarkItem({
    required String examId,
    /// "Thu 8 Oct"
    required String when,
    required String name,
    required double score,
    required double max,
    required int pct,
    required String grade,
    /// "Batch average 71.5 · A"
    required String meta,
    @Default(<MarkComponent>[]) List<MarkComponent> components,
  }) = _MarkItem;

  factory MarkItem.fromJson(Map<String, dynamic> json) => _$MarkItemFromJson(json);
}

@freezed
abstract class TrendPoint with _$TrendPoint {
  const factory TrendPoint({required String label, required int pct}) = _TrendPoint;

  factory TrendPoint.fromJson(Map<String, dynamic> json) => _$TrendPointFromJson(json);
}

/// `GET /api/portal/marks` (`zPortalMarks`).
@freezed
abstract class PortalMarks with _$PortalMarks {
  const factory PortalMarks({
    required String kicker,
    @Default(<MarkItem>[]) List<MarkItem> items,
    /// Oldest → newest, last 6 published exams.
    @Default(<TrendPoint>[]) List<TrendPoint> trend,
    String? nextExam,
    String? reportCardUrl,
    required String note,
  }) = _PortalMarks;

  factory PortalMarks.fromJson(Map<String, dynamic> json) => _$PortalMarksFromJson(json);
}

/// Formats a mark without a trailing `.0` (`42`, `41.5`, `1.75`).
String formatMark(num v) {
  if (v == v.roundToDouble()) return v.toInt().toString();
  final s = v.toStringAsFixed(2);
  return s.replaceFirst(RegExp(r'0+$'), '').replaceFirst(RegExp(r'\.$'), '');
}
