// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fee_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FeeCard _$FeeCardFromJson(Map<String, dynamic> json) => _FeeCard(
  state: $enumDecode(
    _$FeeStateEnumMap,
    json['state'],
    unknownValue: FeeState.due,
  ),
  headline: json['headline'] as String,
  sub: json['sub'] as String,
  amount: (json['amount'] as num).toInt(),
);

Map<String, dynamic> _$FeeCardToJson(_FeeCard instance) => <String, dynamic>{
  'state': _$FeeStateEnumMap[instance.state]!,
  'headline': instance.headline,
  'sub': instance.sub,
  'amount': instance.amount,
};

const _$FeeStateEnumMap = {
  FeeState.overdue: 'overdue',
  FeeState.due: 'due',
  FeeState.cleared: 'cleared',
};

_PayInfo _$PayInfoFromJson(Map<String, dynamic> json) => _PayInfo(
  studentId: json['studentId'] as String,
  studentName: json['studentName'] as String,
  firstName: json['firstName'] as String,
  instalmentLabel: json['instalmentLabel'] as String,
  title: json['title'] as String,
  dueLine: json['dueLine'] as String,
  overdue: json['overdue'] as bool,
  nextDue: (json['nextDue'] as num).toInt(),
  full: (json['full'] as num).toInt(),
  minPartial: (json['minPartial'] as num).toInt(),
  gateway: json['gateway'] as String,
  gatewayLabel: json['gatewayLabel'] as String,
);

Map<String, dynamic> _$PayInfoToJson(_PayInfo instance) => <String, dynamic>{
  'studentId': instance.studentId,
  'studentName': instance.studentName,
  'firstName': instance.firstName,
  'instalmentLabel': instance.instalmentLabel,
  'title': instance.title,
  'dueLine': instance.dueLine,
  'overdue': instance.overdue,
  'nextDue': instance.nextDue,
  'full': instance.full,
  'minPartial': instance.minPartial,
  'gateway': instance.gateway,
  'gatewayLabel': instance.gatewayLabel,
};

_FeeInstalmentRow _$FeeInstalmentRowFromJson(Map<String, dynamic> json) =>
    _FeeInstalmentRow(
      id: json['id'] as String,
      name: json['name'] as String,
      sub: json['sub'] as String,
      amount: (json['amount'] as num).toInt(),
      tag: json['tag'] as String,
      tagVariant: $enumDecode(
        _$TagVariantEnumMap,
        json['tagVariant'],
        unknownValue: TagVariant.neutral,
      ),
      highlight: json['highlight'] as bool,
    );

Map<String, dynamic> _$FeeInstalmentRowToJson(_FeeInstalmentRow instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'sub': instance.sub,
      'amount': instance.amount,
      'tag': instance.tag,
      'tagVariant': _$TagVariantEnumMap[instance.tagVariant]!,
      'highlight': instance.highlight,
    };

const _$TagVariantEnumMap = {
  TagVariant.accent: 'accent',
  TagVariant.neutral: 'neutral',
  TagVariant.outline: 'outline',
  TagVariant.ink: 'ink',
  TagVariant.solid: 'solid',
  TagVariant.plain: 'plain',
};

_FeeDocument _$FeeDocumentFromJson(Map<String, dynamic> json) => _FeeDocument(
  id: json['id'] as String,
  kind: json['kind'] as String,
  number: json['number'] as String,
  sub: json['sub'] as String,
  pdfUrl: json['pdfUrl'] as String,
  printUrl: json['printUrl'] as String,
);

Map<String, dynamic> _$FeeDocumentToJson(_FeeDocument instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kind': instance.kind,
      'number': instance.number,
      'sub': instance.sub,
      'pdfUrl': instance.pdfUrl,
      'printUrl': instance.printUrl,
    };

_PortalFees _$PortalFeesFromJson(Map<String, dynamic> json) => _PortalFees(
  studentId: json['studentId'] as String,
  enrollmentId: json['enrollmentId'] as String,
  studentName: json['studentName'] as String,
  kicker: json['kicker'] as String,
  fee: FeeCard.fromJson(json['fee'] as Map<String, dynamic>),
  outstanding: (json['outstanding'] as num).toInt(),
  statementUrl: json['statementUrl'] as String,
  instalments:
      (json['instalments'] as List<dynamic>?)
          ?.map((e) => FeeInstalmentRow.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <FeeInstalmentRow>[],
  pay: json['pay'] == null
      ? null
      : PayInfo.fromJson(json['pay'] as Map<String, dynamic>),
  documents:
      (json['documents'] as List<dynamic>?)
          ?.map((e) => FeeDocument.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <FeeDocument>[],
);

Map<String, dynamic> _$PortalFeesToJson(_PortalFees instance) =>
    <String, dynamic>{
      'studentId': instance.studentId,
      'enrollmentId': instance.enrollmentId,
      'studentName': instance.studentName,
      'kicker': instance.kicker,
      'fee': instance.fee.toJson(),
      'outstanding': instance.outstanding,
      'statementUrl': instance.statementUrl,
      'instalments': instance.instalments.map((e) => e.toJson()).toList(),
      'pay': instance.pay?.toJson(),
      'documents': instance.documents.map((e) => e.toJson()).toList(),
    };

_PaymentOrder _$PaymentOrderFromJson(Map<String, dynamic> json) =>
    _PaymentOrder(
      orderId: json['orderId'] as String,
      gateway: json['gateway'] as String,
      externalOrderId: json['externalOrderId'] as String,
      keyId: json['keyId'] as String?,
      amount: (json['amount'] as num).toInt(),
      description: json['description'] as String,
      sandboxUrl: json['sandboxUrl'] as String?,
    );

Map<String, dynamic> _$PaymentOrderToJson(_PaymentOrder instance) =>
    <String, dynamic>{
      'orderId': instance.orderId,
      'gateway': instance.gateway,
      'externalOrderId': instance.externalOrderId,
      'keyId': instance.keyId,
      'amount': instance.amount,
      'description': instance.description,
      'sandboxUrl': instance.sandboxUrl,
    };

_OrderStatus _$OrderStatusFromJson(Map<String, dynamic> json) => _OrderStatus(
  orderId: json['orderId'] as String,
  status: $enumDecode(
    _$OrderStateEnumMap,
    json['status'],
    unknownValue: OrderState.created,
  ),
  amount: (json['amount'] as num).toInt(),
  receiptNumber: json['receiptNumber'] as String?,
  receiptId: json['receiptId'] as String?,
  feeCleared: json['feeCleared'] as bool,
  paidAt: json['paidAt'] == null
      ? null
      : DateTime.parse(json['paidAt'] as String),
);

Map<String, dynamic> _$OrderStatusToJson(_OrderStatus instance) =>
    <String, dynamic>{
      'orderId': instance.orderId,
      'status': _$OrderStateEnumMap[instance.status]!,
      'amount': instance.amount,
      'receiptNumber': instance.receiptNumber,
      'receiptId': instance.receiptId,
      'feeCleared': instance.feeCleared,
      'paidAt': instance.paidAt?.toIso8601String(),
    };

const _$OrderStateEnumMap = {
  OrderState.created: 'created',
  OrderState.paid: 'paid',
  OrderState.failed: 'failed',
  OrderState.expired: 'expired',
};
