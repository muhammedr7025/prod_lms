import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/providers/core_providers.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/utils/async.dart';
import '../../../../core/utils/money.dart';
import '../../../../core/widgets/blueprint_card.dart';
import '../../../../core/widgets/exa_button.dart';
import '../../../../core/widgets/exa_tag.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/layout.dart';
import '../../../../core/widgets/typography.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../children/domain/entities/portal_child.dart';
import '../../../children/presentation/providers/children_providers.dart';
import '../../../children/presentation/widgets/child_switcher.dart';
import '../../domain/entities/fee_models.dart';
import '../providers/fees_providers.dart';
import '../widgets/fee_card_view.dart';
import '../widgets/pay_sheet.dart';

/// Student · Fees and Parent · Fees: instalments, pay, invoices & receipts.
class FeesScreen extends ConsumerWidget {
  const FeesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isParent = ref.watch(currentUserProvider)?.isParent ?? false;
    final fees = ref.watch(portalFeesProvider);
    final data = fees.isReloading ? null : fees.value;

    Future<void> open(String path, String name) async {
      try {
        await ref.read(documentOpenerProvider).openPdf(path, fileName: name);
      } on ApiException catch (e) {
        if (context.mounted) showToast(context, e.message);
      }
    }

    return PortalPage(
      onRefresh: () async {
        ref.invalidate(portalChildrenProvider);
        await settle(ref.refresh(portalFeesProvider.future));
      },
      children: [
        if (isParent) const ChildSwitcher(),
        ScreenHeader(
          kicker: data == null ? null : (isParent ? '${data.studentName} · ${data.kicker}' : data.kicker),
          title: 'Fees',
          action: !isParent && data != null
              ? ExaButton(label: 'Statement', onPressed: () => open(data.statementUrl, 'statement-${data.enrollmentId}.pdf'))
              : null,
        ),
        AsyncSection<PortalFees>(
          value: fees,
          what: 'fees',
          onRetry: () => ref.invalidate(portalFeesProvider),
          loading: const Skeleton(height: 180),
          builder: (d) => _FeesBody(data: d, isParent: isParent, onOpen: open),
        ),
      ],
    );
  }
}

class _FeesBody extends ConsumerWidget {
  const _FeesBody({required this.data, required this.isParent, required this.onOpen});
  final PortalFees data;
  final bool isParent;
  final Future<void> Function(String path, String name) onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final due = data.fee.state != FeeState.cleared && data.pay != null;
    final siblings = isParent ? (ref.watch(portalChildrenProvider).value ?? const <PortalChild>[]) : const <PortalChild>[];
    final withDues = [for (final k in siblings) if (k.pay != null) k.pay!];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FeeCardView(fee: data.fee),
        const SizedBox(height: 12),
        BlueprintCard(
          key: const Key('instalments'),
          padding: EdgeInsets.zero,
          child: data.instalments.isEmpty
              ? const Padding(padding: EdgeInsets.all(20), child: MetaText('No fee schedule on this enrollment yet.', align: TextAlign.center))
              : Column(
                  children: [
                    for (var i = 0; i < data.instalments.length; i++) _InstalmentRow(row: data.instalments[i], last: i == data.instalments.length - 1),
                  ],
                ),
        ),
        const SizedBox(height: 12),
        if (due)
          ExaButton.primary(key: const Key('pay-now'), label: 'Pay ${Money.formatInr(data.pay!.nextDue)} now', expand: true, onPressed: () => showPaySheet(context, [data.pay!]))
        else if (data.pay != null)
          Row(
            children: [
              Expanded(child: MetaText(data.fee.sub)),
              ExaButton(label: 'Pay ahead', onPressed: () => showPaySheet(context, [data.pay!])),
            ],
          ),
        if (isParent && siblings.length > 1) ...[
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ExaButton(
                  key: const Key('pay-all'),
                  label: 'Pay for ${siblings.length > 2 ? 'all' : 'both'} children',
                  onPressed: withDues.isEmpty ? null : () => showPaySheet(context, withDues),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(child: ExaButton(label: 'Statement of account', onPressed: () => onOpen(data.statementUrl, 'statement-${data.enrollmentId}.pdf'))),
            ],
          ),
          const SizedBox(height: 6),
          if (withDues.isEmpty)
            const IssueLine('Nothing is due for any child right now', kind: IssueKind.ok)
          else
            MetaText('${siblings.map((k) => k.pay != null ? '${k.firstName} ${Money.formatInr(k.dueAmount)}' : '${k.firstName} cleared').join(' · ')} · one checkout per child'),
        ] else if (isParent) ...[
          const SizedBox(height: 12),
          ExaButton(label: 'Statement of account', expand: true, onPressed: () => onOpen(data.statementUrl, 'statement-${data.enrollmentId}.pdf')),
        ],
        const SizedBox(height: 12),
        BlueprintCard(
          key: const Key('documents'),
          padding: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Padding(padding: EdgeInsets.fromLTRB(12, 10, 12, 10), child: Kicker('Invoices & receipts')),
              const Divider(),
              if (data.documents.isEmpty) const Padding(padding: EdgeInsets.all(12), child: MetaText('No invoices or receipts yet.')),
              for (final d in data.documents)
                InkWell(
                  onTap: () => onOpen(d.pdfUrl, '${d.number}.pdf'),
                  child: Container(
                    constraints: const BoxConstraints(minHeight: 52),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: ExaColors.divider))),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(d.number, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontFamily: ExaFonts.mono, fontFamilyFallback: ExaFonts.monoFallback, fontSize: 13)),
                              MetaText(d.sub),
                            ],
                          ),
                        ),
                        const Icon(Icons.picture_as_pdf_outlined, color: ExaColors.accent700, semanticLabel: 'Open PDF'),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _InstalmentRow extends StatelessWidget {
  const _InstalmentRow({required this.row, required this.last});
  final FeeInstalmentRow row;
  final bool last;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 56),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: row.highlight ? ExaColors.accent100 : null,
        border: last ? null : const Border(bottom: BorderSide(color: ExaColors.divider)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Text(row.name, style: const TextStyle(fontWeight: FontWeight.w500)), MetaText(row.sub)],
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(Money.formatInr(row.amount), style: const TextStyle(fontWeight: FontWeight.w600, fontFeatures: [FontFeature.tabularFigures()])),
              const SizedBox(height: 2),
              ExaTag(row.tag, variant: row.tagVariant),
            ],
          ),
        ],
      ),
    );
  }
}
