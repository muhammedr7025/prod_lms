import 'package:material_ui/material_ui.dart';

import '../models/tag_variant.dart';
import '../theme/tokens.dart';

/// Status tag (`Tag` in packages/ui). The variant always comes from the server.
class ExaTag extends StatelessWidget {
  const ExaTag(this.label, {super.key, this.variant = TagVariant.neutral, this.small = false});
  final String label;
  final TagVariant variant;
  final bool small;

  @override
  Widget build(BuildContext context) {
    final (Color bg, Color fg, Color? border) = switch (variant) {
      TagVariant.accent => (ExaColors.accent100, ExaColors.accent800, null),
      TagVariant.neutral => (ExaColors.neutral100, ExaColors.neutral800, null),
      TagVariant.outline => (Colors.transparent, ExaColors.accent700, ExaColors.accent),
      TagVariant.ink => (ExaColors.ink, Colors.white, null),
      TagVariant.solid => (ExaColors.accent, Colors.white, null),
      TagVariant.plain => (Colors.transparent, ExaColors.ink, ExaColors.divider),
    };
    return DecoratedBox(
      decoration: BoxDecoration(color: bg, border: border == null ? null : Border.all(color: border)),
      child: Padding(
        padding: small ? const EdgeInsets.symmetric(horizontal: 6, vertical: 1) : const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: small ? 10 : 11, letterSpacing: 0.2, height: 1.4, color: fg),
        ),
      ),
    );
  }
}
