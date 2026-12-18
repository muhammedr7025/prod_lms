import 'package:material_ui/material_ui.dart';

import '../theme/tokens.dart';

/// Small uppercase, letter-spaced label above titles (`Kicker` in packages/ui).
class Kicker extends StatelessWidget {
  const Kicker(this.text, {super.key, this.color, this.maxLines = 2});
  final String text;
  final Color? color;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(fontFamily: ExaFonts.body, fontSize: 10.5, letterSpacing: 1.05, height: 1.4, color: color ?? ExaColors.accent),
    );
  }
}

/// Condensed 17 px card title.
class CardTitle extends StatelessWidget {
  const CardTitle(this.text, {super.key, this.maxLines});
  final String text;
  final int? maxLines;

  @override
  Widget build(BuildContext context) =>
      Text(text, maxLines: maxLines, overflow: maxLines == null ? null : TextOverflow.ellipsis, style: Theme.of(context).textTheme.titleMedium);
}

/// Grey 12 px secondary line.
class MetaText extends StatelessWidget {
  const MetaText(this.text, {super.key, this.color, this.weight, this.maxLines, this.align});
  final String text;
  final Color? color;
  final FontWeight? weight;
  final int? maxLines;
  final TextAlign? align;

  @override
  Widget build(BuildContext context) => Text(
        text,
        maxLines: maxLines,
        textAlign: align,
        overflow: maxLines == null ? null : TextOverflow.ellipsis,
        style: TextStyle(fontSize: 12, height: 1.45, color: color ?? ExaColors.neutral600, fontWeight: weight),
      );
}

/// Big condensed number for stat tiles (`30px` in the web portal).
class StatValue extends StatelessWidget {
  const StatValue(this.text, {super.key, this.size = 30});
  final String text;
  final double size;

  @override
  Widget build(BuildContext context) => Text(
        text,
        style: TextStyle(
          fontFamily: ExaFonts.heading,
          fontWeight: FontWeight.w600,
          fontSize: size,
          height: 1,
          fontFeatures: const [FontFeature.tabularFigures()],
          color: ExaColors.ink,
        ),
      );
}
