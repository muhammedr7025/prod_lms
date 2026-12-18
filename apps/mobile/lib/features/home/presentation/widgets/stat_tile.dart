import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/tokens.dart';
import '../../../../core/widgets/blueprint_card.dart';
import '../../../../core/widgets/feedback.dart';
import '../../../../core/widgets/typography.dart';

/// Kicker + big number + meta line; tappable when [onTap] is set; ink when [attention].
class StatTile extends StatelessWidget {
  const StatTile({super.key, required this.kicker, required this.value, required this.meta, this.onTap, this.attention = false});

  final String kicker;

  /// `null` while loading.
  final String? value;
  final String? meta;
  final VoidCallback? onTap;
  final bool attention;

  @override
  Widget build(BuildContext context) {
    return BlueprintCard(
      tone: attention ? CardTone.ink : CardTone.white,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Kicker(kicker, color: attention ? ExaColors.ink : null),
          const SizedBox(height: 2),
          if (value == null) const Skeleton(height: 30, width: 48) else StatValue(value!),
          const SizedBox(height: 2),
          MetaText(meta ?? '…', color: attention ? ExaColors.ink : null, weight: attention ? FontWeight.w500 : null, maxLines: 2),
        ],
      ),
    );
  }
}

/// Two tiles side by side (equal height).
class TilePair extends StatelessWidget {
  const TilePair({super.key, required this.left, required this.right});
  final Widget left;
  final Widget right;

  @override
  Widget build(BuildContext context) => IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [Expanded(child: left), const SizedBox(width: 10), Expanded(child: right)],
        ),
      );
}
