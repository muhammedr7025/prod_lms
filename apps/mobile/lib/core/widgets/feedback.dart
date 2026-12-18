import 'package:material_ui/material_ui.dart';

import '../network/api_exception.dart';
import '../theme/tokens.dart';
import 'blueprint_card.dart';
import 'exa_button.dart';

/// Pulsing placeholder sized to the content it stands in for.
class Skeleton extends StatefulWidget {
  const Skeleton({super.key, this.height = 16, this.width});
  final double height;
  final double? width;

  @override
  State<Skeleton> createState() => _SkeletonState();
}

class _SkeletonState extends State<Skeleton> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduce = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (reduce) {
      _c.stop();
    } else if (!_c.isAnimating) {
      _c.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: FadeTransition(
        opacity: Tween(begin: 0.55, end: 1.0).animate(_c),
        child: Container(height: widget.height, width: widget.width, color: ExaColors.accent100),
      ),
    );
  }
}

/// A list of skeleton cards (loading state of a list screen).
class SkeletonList extends StatelessWidget {
  const SkeletonList({super.key, this.count = 3, this.height = 84});
  final int count;
  final double height;

  @override
  Widget build(BuildContext context) => Semantics(
        label: 'Loading',
        child: Column(
          children: [
            for (var i = 0; i < count; i++) Padding(padding: const EdgeInsets.only(bottom: 10), child: Skeleton(height: height)),
          ],
        ),
      );
}

/// Error card for a failed query, with the API's message and a retry.
class LoadError extends StatelessWidget {
  const LoadError({super.key, required this.what, required this.error, this.onRetry});
  final String what;
  final Object error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final message = error is ApiException ? (error as ApiException).message : 'Something went wrong. Try again.';
    return BlueprintCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 22),
      child: Column(
        children: [
          Text('Could not load $what', textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 4),
          Text(message, textAlign: TextAlign.center, style: const TextStyle(fontSize: 13, color: ExaColors.neutral700)),
          if (onRetry != null) ...[
            const SizedBox(height: 12),
            ExaButton(label: 'Try again', onPressed: onRetry, icon: Icons.refresh),
          ],
        ],
      ),
    );
  }
}

/// Empty list state inside a card.
class EmptyCard extends StatelessWidget {
  const EmptyCard(this.message, {super.key, this.title});
  final String message;
  final String? title;

  @override
  Widget build(BuildContext context) => BlueprintCard(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          children: [
            if (title != null) ...[
              Text(title!, textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 4),
            ],
            Text(message, textAlign: TextAlign.center, style: const TextStyle(fontSize: 13, color: ExaColors.neutral600)),
          ],
        ),
      );
}

enum IssueKind { blocked, needed, ok }

/// Inline reason line (`Issue` in packages/ui): every blocked action states why.
class IssueLine extends StatelessWidget {
  const IssueLine(this.text, {super.key, this.kind = IssueKind.blocked});
  final String text;
  final IssueKind kind;

  @override
  Widget build(BuildContext context) {
    final (IconData icon, Color color) = switch (kind) {
      IssueKind.blocked => (Icons.block, ExaColors.ink),
      IssueKind.needed => (Icons.error_outline, ExaColors.neutral800),
      IssueKind.ok => (Icons.check_circle_outline, ExaColors.accent700),
    };
    return Semantics(
      liveRegion: kind == IssueKind.blocked,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(padding: const EdgeInsets.only(top: 2), child: Icon(icon, size: 16, color: color)),
          const SizedBox(width: 6),
          Expanded(child: Text(text, style: TextStyle(fontSize: 13, color: color, fontWeight: kind == IssueKind.blocked ? FontWeight.w500 : null))),
        ],
      ),
    );
  }
}

/// Thin progress bar (`Bar` in packages/ui); ink when below a threshold.
class ExaBar extends StatelessWidget {
  const ExaBar({super.key, required this.percent, this.height = 4, this.ink = false});
  final num percent;
  final double height;
  final bool ink;

  @override
  Widget build(BuildContext context) {
    final v = (percent / 100).clamp(0.0, 1.0).toDouble();
    return Semantics(
      value: '${percent.round()}%',
      child: SizedBox(
        height: height,
        child: LayoutBuilder(
          builder: (context, c) => Stack(
            children: [
              Container(color: ExaColors.accent100),
              Container(width: c.maxWidth * v, color: ink ? ExaColors.ink : ExaColors.accent),
            ],
          ),
        ),
      ),
    );
  }
}

/// Floating message (toast).
void showToast(BuildContext context, String message) {
  final messenger = ScaffoldMessenger.maybeOf(context);
  messenger
    ?..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
