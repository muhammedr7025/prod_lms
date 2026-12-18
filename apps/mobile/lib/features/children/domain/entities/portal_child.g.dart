// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'portal_child.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PortalChild _$PortalChildFromJson(Map<String, dynamic> json) => _PortalChild(
  studentId: json['studentId'] as String,
  enrollmentId: json['enrollmentId'] as String,
  name: json['name'] as String,
  firstName: json['firstName'] as String,
  initials: json['initials'] as String,
  admissionNo: json['admissionNo'] as String?,
  batchCode: json['batchCode'] as String,
  batchLong: json['batchLong'] as String,
  feeState: $enumDecode(
    _$FeeStateEnumMap,
    json['feeState'],
    unknownValue: FeeState.due,
  ),
  dueAmount: (json['dueAmount'] as num).toInt(),
  pay: json['pay'] == null
      ? null
      : PayInfo.fromJson(json['pay'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PortalChildToJson(_PortalChild instance) =>
    <String, dynamic>{
      'studentId': instance.studentId,
      'enrollmentId': instance.enrollmentId,
      'name': instance.name,
      'firstName': instance.firstName,
      'initials': instance.initials,
      'admissionNo': instance.admissionNo,
      'batchCode': instance.batchCode,
      'batchLong': instance.batchLong,
      'feeState': _$FeeStateEnumMap[instance.feeState]!,
      'dueAmount': instance.dueAmount,
      'pay': instance.pay?.toJson(),
    };

const _$FeeStateEnumMap = {
  FeeState.overdue: 'overdue',
  FeeState.due: 'due',
  FeeState.cleared: 'cleared',
};
