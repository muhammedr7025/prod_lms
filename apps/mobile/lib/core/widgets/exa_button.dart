import 'package:material_ui/material_ui.dart';

import '../theme/tokens.dart';

enum ExaButtonVariant { primary, secondary, ink, ghost }

/// Button with the web kit's variants, a `loading` state and ≥ 48 dp height.
class ExaButton extends StatelessWidget {
  const ExaButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = ExaButtonVariant.secondary,
    this.loading = false,
    this.icon,
    this.expand = false,
  });

  const ExaButton.primary({super.key, required this.label, required this.onPressed, this.loading = false, this.icon, this.expand = false})
      : variant = ExaButtonVariant.primary;

  final String label;
  final VoidCallback? onPressed;
  final ExaButtonVariant variant;
  final bool loading;
  final IconData? icon;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !loading;
    final onTap = enabled ? onPressed : null;
    final fg = switch (variant) {
      ExaButtonVariant.primary || ExaButtonVariant.ink => Colors.white,
      ExaButtonVariant.ghost => ExaColors.accent700,
      ExaButtonVariant.secondary => ExaColors.ink,
    };
    final content = Row(
      mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (loading)
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2, color: fg)),
          )
        else if (icon != null)
          Padding(padding: const EdgeInsets.only(right: 6), child: Icon(icon, size: 18)),
        Flexible(
          // Phrases may wrap to two lines; a single word ("Previous" on a 320 dp
          // phone) shrinks slightly rather than breaking mid-word.
          child: label.contains(' ')
              ? Text(label, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis)
              : FittedBox(fit: BoxFit.scaleDown, child: Text(label, maxLines: 1, softWrap: false)),
        ),
      ],
    );
    final Widget button = switch (variant) {
      ExaButtonVariant.primary => FilledButton(onPressed: onTap, child: content),
      ExaButtonVariant.ink => FilledButton(
          onPressed: onTap,
          style: FilledButton.styleFrom(backgroundColor: ExaColors.ink, disabledBackgroundColor: ExaColors.ink.withValues(alpha: 0.45)),
          child: content,
        ),
      ExaButtonVariant.secondary => OutlinedButton(onPressed: onTap, child: content),
      ExaButtonVariant.ghost => TextButton(onPressed: onTap, child: content),
    };
    final semantic = Semantics(button: true, enabled: enabled, label: loading ? '$label, working' : null, excludeSemantics: loading, child: button);
    return expand ? SizedBox(width: double.infinity, child: semantic) : semantic;
  }
}
