import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../fees/domain/entities/fee_models.dart';

part 'portal_child.freezed.dart';
part 'portal_child.g.dart';

/// A linked child (parent) or the student themself (`zPortalChildRow`).
@freezed
abstract class PortalChild with _$PortalChild {
  const factory PortalChild({
    required String studentId,
    required String enrollmentId,
    required String name,
    required String firstName,
    required String initials,
    String? admissionNo,
    required String batchCode,
    /// "FS-B · Full Stack Development · Trivandrum"
    required String batchLong,
    @JsonKey(unknownEnumValue: FeeState.due) required FeeState feeState,
    required int dueAmount,
    PayInfo? pay,
  }) = _PortalChild;

  factory PortalChild.fromJson(Map<String, dynamic> json) => _$PortalChildFromJson(json);
}
