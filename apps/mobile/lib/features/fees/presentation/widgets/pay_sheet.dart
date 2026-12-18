import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/providers/core_providers.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/utils/money.dart';
import '../../../../core/widgets/blueprint_card.dart';
import '../../../../core/widgets/exa_button.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/typography.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../children/presentation/providers/children_providers.dart';
import '../../../home/presentation/providers/home_providers.dart';
import '../../../notes/presentation/providers/notes_providers.dart';
import '../../domain/entities/fee_models.dart';
import '../providers/fees_providers.dart';

/// Opens the pay sheet for one student, or for several ("Pay for both children":
/// next due per child, one checkout each).
Future<void> showPaySheet(BuildContext context, List<PayInfo> targets) {
  if (targets.isEmpty) return Future.value();
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    constraints: const BoxConstraints(maxWidth: 560),
    builder: (_) => PaySheet(targets: targets),
  );
}

enum _Phase { choose, creating, checkout, waiting, paid, failed }

class _Row {
  _Row(this.info);
  final PayInfo info;
  PaymentOrder? order;
  OrderStatus? status;
}

/// Next due / Full / Custom → order → checkout → poll until the gateway
/// webhook records it → receipt. The sandbox gateway (dev) is completed in
/// the sheet; Razorpay Checkout is not embedded yet and hands over to the web.
class PaySheet extends ConsumerStatefulWidget {
  const PaySheet({super.key, required this.targets});
  final List<PayInfo> targets;

  @override
  ConsumerState<PaySheet> createState() => _PaySheetState();
}

class _PaySheetState extends ConsumerState<PaySheet> {
  late final List<_Row> _rows = [for (final t in widget.targets) _Row(t)];
  var _phase = _Phase.choose;
  var _purpose = PayPurpose.nextDue;
  var _index = 0;
  final _custom = TextEditingController();
  String? _error;

  bool get _multi => _rows.length > 1;
  PayInfo get _first => _rows.first.info;
  _Row get _current => _rows[_index];

  @override
  void dispose() {
    _custom.dispose();
    super.dispose();
  }

  int? get _customPaise => Money.parseRupees(_custom.text);

  String? get _customError {
    if (_purpose != PayPurpose.custom) return null;
    if (_custom.text.trim().isEmpty) return 'Enter the amount to pay';
    final p = _customPaise;
    if (p == null) return 'Enter an amount in rupees';
    if (p % 100 != 0) return 'Pay in whole rupees';
    if (p > _first.full) return 'That is more than the balance (${Money.formatInr(_first.full)})';
    if (p < _first.minPartial && p != _first.full) return 'The minimum part payment is ${Money.formatInr(_first.minPartial)}';
    return null;
  }

  int _amountFor(PayInfo p) => switch (_purpose) {
        PayPurpose.nextDue => p.nextDue,
        PayPurpose.full => p.full,
        PayPurpose.custom => _customPaise ?? 0,
      };

  Future<void> _createOrder() async {
    final repo = ref.read(feesRepositoryProvider);
    setState(() {
      _phase = _Phase.creating;
      _error = null;
    });
    try {
      final row = _current;
      row.order = await repo.createOrder(
        studentId: ref.read(currentUserProvider)?.isParent == true ? row.info.studentId : null,
        purpose: _multi ? PayPurpose.nextDue : _purpose,
        amount: !_multi && _purpose == PayPurpose.custom ? _customPaise : null,
      );
      if (mounted) setState(() => _phase = _Phase.checkout);
    } on ApiException catch (e) {
      if (mounted) {
        setState(() {
          _phase = _Phase.failed;
          _error = e.message;
        });
      }
    }
  }

  Future<void> _completeSandbox({required bool success}) async {
    final repo = ref.read(feesRepositoryProvider);
    final order = _current.order!;
    setState(() {
      _phase = _Phase.waiting;
      _error = null;
    });
    try {
      await repo.completeSandbox(order.orderId, success: success);
      final status = await repo.waitForOutcome(order.orderId);
      _current.status = status;
      if (!mounted) return;
      if (status.status == OrderState.paid) {
        _refreshPortal();
        if (_multi && _index < _rows.length - 1) {
          setState(() => _index++);
          await _createOrder();
        } else {
          setState(() => _phase = _Phase.paid);
        }
      } else {
        setState(() {
          _phase = _Phase.failed;
          _error = switch (status.status) {
            OrderState.failed => 'The payment did not go through. No money was taken.',
            OrderState.expired => 'The payment window expired. Start again.',
            _ => 'Still waiting for the bank. Check the Fees screen in a minute.',
          };
        });
      }
    } on ApiException catch (e) {
      if (mounted) {
        setState(() {
          _phase = _Phase.failed;
          _error = e.message;
        });
      }
    }
  }

  /// Fee clearance changes notes, home and the child switcher too.
  void _refreshPortal() {
    ref
      ..invalidate(portalFeesProvider)
      ..invalidate(portalHomeProvider)
      ..invalidate(portalNotesProvider)
      ..invalidate(portalChildrenProvider);
  }

  @override
  Widget build(BuildContext context) {
    final readOnly = ref.watch(currentUserProvider)?.readOnly ?? false;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Kicker(_multi ? 'Pay for ${_rows.length == 2 ? 'both' : 'all'} children' : '${_first.firstName} · ${_first.instalmentLabel}'),
            const SizedBox(height: 2),
            Text(_title, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 14),
            ..._body(readOnly),
          ],
        ),
      ),
    );
  }

  String get _title => switch (_phase) {
        _Phase.paid => 'Payment received',
        _Phase.failed => 'Payment not completed',
        _ => _multi ? 'Next due for each child' : _first.title,
      };

  List<Widget> _body(bool readOnly) {
    switch (_phase) {
      case _Phase.choose:
        if (_first.gateway != 'sandbox') return _webHandOver();
        return [
          if (!_multi) ...[
            _Option(
              selected: _purpose == PayPurpose.nextDue,
              title: 'Next due · ${Money.formatInr(_first.nextDue)}',
              sub: _first.dueLine,
              onTap: () => setState(() => _purpose = PayPurpose.nextDue),
            ),
            if (_first.full != _first.nextDue)
              _Option(
                selected: _purpose == PayPurpose.full,
                title: 'Full balance · ${Money.formatInr(_first.full)}',
                sub: 'Clears every remaining instalment',
                onTap: () => setState(() => _purpose = PayPurpose.full),
              ),
            _Option(
              selected: _purpose == PayPurpose.custom,
              title: 'Custom amount',
              sub: 'At least ${Money.formatInr(_first.minPartial)}',
              onTap: () => setState(() => _purpose = PayPurpose.custom),
            ),
            if (_purpose == PayPurpose.custom)
              Padding(
                padding: const EdgeInsets.only(top: 4, bottom: 8),
                child: TextField(
                  controller: _custom,
                  autofocus: true,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(labelText: 'Amount (₹)', prefixText: '₹ ', errorText: _custom.text.isEmpty ? null : _customError),
                ),
              ),
          ] else
            for (final r in _rows) _Line(label: r.info.studentName, value: Money.formatInr(r.info.nextDue)),
          const SizedBox(height: 6),
          MetaText('${_first.gatewayLabel} · amounts are confirmed by the server'),
          const SizedBox(height: 12),
          if (readOnly) const IssueLine('You are viewing as this user (read-only) — payments are disabled'),
          ExaButton.primary(
            key: const Key('pay-confirm'),
            label: _multi
                ? 'Pay ${Money.formatInr(_rows.fold(0, (s, r) => s + r.info.nextDue))}'
                : 'Pay ${Money.formatInr(_amountFor(_first))}',
            expand: true,
            onPressed: readOnly || _customError != null ? null : _createOrder,
          ),
        ];
      case _Phase.creating:
        return [_Progress(_multi ? 'Creating order for ${_current.info.firstName}…' : 'Creating your order…')];
      case _Phase.checkout:
        final order = _current.order!;
        return [
          BlueprintCard(
            tone: CardTone.tint,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Kicker('Sandbox gateway · no real money'),
                CardTitle(Money.formatInr(order.amount)),
                MetaText(order.description),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ExaButton.primary(key: const Key('sandbox-pay'), label: 'Pay ${Money.formatInr(order.amount)} with UPI', expand: true, onPressed: () => _completeSandbox(success: true)),
          const SizedBox(height: 8),
          ExaButton(label: 'Simulate a failed payment', expand: true, onPressed: () => _completeSandbox(success: false)),
        ];
      case _Phase.waiting:
        return [const _Progress('Confirming with the bank…')];
      case _Phase.paid:
        final paid = _rows.where((r) => r.status?.status == OrderState.paid).toList();
        final cleared = paid.any((r) => r.status!.feeCleared);
        return [
          const Icon(Icons.check_circle_outline, size: 48, color: ExaColors.accent),
          const SizedBox(height: 8),
          for (final r in paid)
            _Line(label: '${r.info.firstName} · ${r.status!.receiptNumber ?? 'receipt pending'}', value: Money.formatInr(r.status!.amount)),
          if (cleared) const Padding(padding: EdgeInsets.only(top: 8), child: IssueLine('Fees cleared — fee-gated notes unlock now', kind: IssueKind.ok)),
          const SizedBox(height: 14),
          if (paid.length == 1 && paid.first.status!.receiptId != null) ...[
            ExaButton(
              label: 'Open receipt',
              icon: Icons.picture_as_pdf_outlined,
              expand: true,
              onPressed: () => _openReceipt(paid.first.status!),
            ),
            const SizedBox(height: 8),
          ],
          ExaButton.primary(label: 'Done', expand: true, onPressed: () => Navigator.of(context).pop()),
        ];
      case _Phase.failed:
        return [
          IssueLine(_error ?? 'The payment did not go through.'),
          const SizedBox(height: 14),
          ExaButton.primary(label: 'Try again', expand: true, onPressed: () => setState(() => _phase = _Phase.choose)),
          const SizedBox(height: 8),
          ExaButton(label: 'Close', expand: true, onPressed: () => Navigator.of(context).pop()),
        ];
    }
  }

  /// Razorpay Checkout is not embedded in the app yet (needs the native SDK):
  /// hand over to the web portal, where it works today.
  List<Widget> _webHandOver() {
    final isParent = ref.read(currentUserProvider)?.isParent ?? false;
    final url = ref.read(appConfigProvider).webUrl(isParent ? '/parent/fees' : '/student/fees').toString();
    return [
      const IssueLine('Card and UPI payments through Razorpay open in the web portal for now.', kind: IssueKind.needed),
      const SizedBox(height: 12),
      ExaButton.primary(
        label: 'Pay on the web portal',
        icon: Icons.open_in_new,
        expand: true,
        onPressed: () async {
          try {
            await ref.read(documentOpenerProvider).openUrl(url);
          } on ApiException catch (e) {
            if (mounted) setState(() => _error = e.message);
          }
        },
      ),
      if (_error != null) Padding(padding: const EdgeInsets.only(top: 8), child: IssueLine(_error!)),
      const SizedBox(height: 8),
      const MetaText('Pull down on the Fees screen afterwards to see the receipt.'),
    ];
  }

  Future<void> _openReceipt(OrderStatus s) async {
    try {
      await ref.read(documentOpenerProvider).openPdf('/api/documents/receipts/${s.receiptId}.pdf', fileName: '${s.receiptNumber ?? 'receipt'}.pdf');
    } on ApiException catch (e) {
      if (mounted) showToast(context, e.message);
    }
  }
}

class _Option extends StatelessWidget {
  const _Option({required this.selected, required this.title, required this.sub, required this.onTap});
  final bool selected;
  final String title;
  final String sub;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: BlueprintCard(
        tone: selected ? CardTone.accent : CardTone.white,
        corners: false,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        onTap: onTap,
        child: Row(
          children: [
            Icon(selected ? Icons.radio_button_checked : Icons.radio_button_unchecked, color: selected ? ExaColors.accent : ExaColors.neutral600),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [Text(title, style: const TextStyle(fontWeight: FontWeight.w600)), MetaText(sub)],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Expanded(child: Text(label)),
            Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontFeatures: [FontFeature.tabularFigures()])),
          ],
        ),
      );
}

class _Progress extends StatelessWidget {
  const _Progress(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Column(children: [const CircularProgressIndicator(), const SizedBox(height: 12), Text(text)]),
      );
}
