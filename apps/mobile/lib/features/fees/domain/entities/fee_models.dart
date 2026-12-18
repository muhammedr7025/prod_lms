import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/models/tag_variant.dart';

part 'fee_models.freezed.dart';
part 'fee_models.g.dart';

/// `zFeeState` — overdue (ink), due, cleared.
@JsonEnum()
enum FeeState { overdue, due, cleared }

/// Fees card on Home / Fees (`zFeeCard`). Amounts are paise.
@freezed
abstract class FeeCard with _$FeeCard {
  const factory FeeCard({
    @JsonKey(unknownEnumValue: FeeState.due) required FeeState state,
    /// "₹15,000 overdue" / "All fees cleared"
    required String headline,
    required String sub,
    required int amount,
  }) = _FeeCard;

  factory FeeCard.fromJson(Map<String, dynamic> json) => _$FeeCardFromJson(json);
}

/// What the pay sheet needs (`zPayInfo`); the server recomputes amounts on order.
@freezed
abstract class PayInfo with _$PayInfo {
  const factory PayInfo({
    required String studentId,
    required String studentName,
    required String firstName,
    required String instalmentLabel,
    /// "Instalment 2 · ₹15,000"
    required String title,
    /// "due 10 Oct · 1 day overdue"
    required String dueLine,
    required bool overdue,
    required int nextDue,
    required int full,
    required int minPartial,
    /// razorpay | sandbox
    required String gateway,
    required String gatewayLabel,
  }) = _PayInfo;

  const PayInfo._();

  bool get isSandbox => gateway == 'sandbox';

  factory PayInfo.fromJson(Map<String, dynamic> json) => _$PayInfoFromJson(json);
}

@freezed
abstract class FeeInstalmentRow with _$FeeInstalmentRow {
  const factory FeeInstalmentRow({
    required String id,
    required String name,
    required String sub,
    required int amount,
    required String tag,
    @JsonKey(unknownEnumValue: TagVariant.neutral) required TagVariant tagVariant,
    required bool highlight,
  }) = _FeeInstalmentRow;

  factory FeeInstalmentRow.fromJson(Map<String, dynamic> json) => _$FeeInstalmentRowFromJson(json);
}

@freezed
abstract class FeeDocument with _$FeeDocument {
  const factory FeeDocument({
    required String id,
    /// invoice | receipt | credit_note
    required String kind,
    required String number,
    required String sub,
    required String pdfUrl,
    required String printUrl,
  }) = _FeeDocument;

  factory FeeDocument.fromJson(Map<String, dynamic> json) => _$FeeDocumentFromJson(json);
}

/// `GET /api/portal/fees`.
@freezed
abstract class PortalFees with _$PortalFees {
  const factory PortalFees({
    required String studentId,
    required String enrollmentId,
    required String studentName,
    required String kicker,
    required FeeCard fee,
    required int outstanding,
    required String statementUrl,
    @Default(<FeeInstalmentRow>[]) List<FeeInstalmentRow> instalments,
    PayInfo? pay,
    @Default(<FeeDocument>[]) List<FeeDocument> documents,
  }) = _PortalFees;

  factory PortalFees.fromJson(Map<String, dynamic> json) => _$PortalFeesFromJson(json);
}

/// next_due | full | custom (`zPayPurpose`).
enum PayPurpose {
  nextDue('next_due'),
  full('full'),
  custom('custom');

  const PayPurpose(this.wire);
  final String wire;
}

/// `POST /api/portal/payments/orders` (`zOrder`).
@freezed
abstract class PaymentOrder with _$PaymentOrder {
  const factory PaymentOrder({
    required String orderId,
    required String gateway,
    required String externalOrderId,
    String? keyId,
    required int amount,
    required String description,
    String? sandboxUrl,
  }) = _PaymentOrder;

  factory PaymentOrder.fromJson(Map<String, dynamic> json) => _$PaymentOrderFromJson(json);
}

@JsonEnum()
enum OrderState { created, paid, failed, expired }

/// `GET /api/portal/payments/orders/:orderId` (`zOrderStatus`).
@freezed
abstract class OrderStatus with _$OrderStatus {
  const factory OrderStatus({
    required String orderId,
    @JsonKey(unknownEnumValue: OrderState.created) required OrderState status,
    required int amount,
    String? receiptNumber,
    String? receiptId,
    required bool feeCleared,
    DateTime? paidAt,
  }) = _OrderStatus;

  factory OrderStatus.fromJson(Map<String, dynamic> json) => _$OrderStatusFromJson(json);
}
