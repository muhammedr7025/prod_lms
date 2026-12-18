import 'package:material_ui/material_ui.dart';

import '../../../../core/models/tag_variant.dart';
import '../../../../core/widgets/blueprint_card.dart';
import '../../../../core/widgets/exa_button.dart';
import '../../../../core/widgets/exa_tag.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/typography.dart';
import '../../domain/entities/fee_models.dart';

/// Fees card (Home, Fees): headline + sub line, Pay now or Cleared. Ink border when overdue.
class FeeCardView extends StatelessWidget {
  const FeeCardView({super.key, required this.fee, this.onPay});

  /// `null` while loading.
  final FeeCard? fee;
  final VoidCallback? onPay;

  @override
  Widget build(BuildContext context) {
    final f = fee;
    if (f == null) return const Skeleton(height: 86);
    final due = f.state != FeeState.cleared;
    return BlueprintCard(
      key: const Key('fee-card'),
      tone: f.state == FeeState.overdue ? CardTone.ink : CardTone.white,
      semanticLabel: 'Fees: ${f.headline}. ${f.sub}',
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Kicker('Fees'),
                CardTitle(f.headline),
                MetaText(f.sub),
              ],
            ),
          ),
          const SizedBox(width: 10),
          if (due && onPay != null)
            ExaButton.primary(label: 'Pay now', onPressed: onPay)
          else if (!due)
            const ExaTag('Cleared', variant: TagVariant.accent),
        ],
      ),
    );
  }
}
