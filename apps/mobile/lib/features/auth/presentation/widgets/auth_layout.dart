import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/tokens.dart';
import '../../../../core/widgets/blueprint_card.dart';
import '../../../../core/widgets/typography.dart';

/// Centred card used by the sign-in and security screens (≤ 440 dp wide).
class AuthLayout extends StatelessWidget {
  const AuthLayout({super.key, required this.kicker, required this.title, this.subtitle, required this.children, this.appBar});

  final String kicker;
  final String title;
  final String? subtitle;
  final List<Widget> children;
  final PreferredSizeWidget? appBar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ExaColors.surface,
      appBar: appBar,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: BlueprintCard(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Kicker(kicker),
                    const SizedBox(height: 4),
                    Semantics(header: true, child: Text(title, style: Theme.of(context).textTheme.headlineLarge)),
                    if (subtitle != null) ...[
                      const SizedBox(height: 4),
                      Text(subtitle!, style: const TextStyle(fontSize: 13, color: ExaColors.neutral700)),
                    ],
                    const SizedBox(height: 18),
                    ...children,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Two-option segmented control (blueprint style), ≥ 48 dp tall.
class SegmentedChoice<T> extends StatelessWidget {
  const SegmentedChoice({super.key, required this.value, required this.options, required this.onChanged, required this.label});

  final T value;
  final List<(T, String)> options;
  final ValueChanged<T> onChanged;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      child: DecoratedBox(
        decoration: BoxDecoration(border: Border.all(color: ExaColors.divider)),
        child: Row(
          children: [
            for (var i = 0; i < options.length; i++)
              Expanded(
                child: Semantics(
                  selected: options[i].$1 == value,
                  button: true,
                  child: InkWell(
                    onTap: () => onChanged(options[i].$1),
                    child: Container(
                      constraints: const BoxConstraints(minHeight: ExaSpace.touch),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                      decoration: BoxDecoration(
                        color: options[i].$1 == value ? ExaColors.accent : Colors.transparent,
                        border: i > 0 ? const Border(left: BorderSide(color: ExaColors.divider)) : null,
                      ),
                      child: Text(
                        options[i].$2,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 13, color: options[i].$1 == value ? Colors.white : ExaColors.ink, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
