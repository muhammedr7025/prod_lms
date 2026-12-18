import 'package:material_ui/material_ui.dart';

import '../theme/tokens.dart';

/// Card tones from `packages/ui` (`cardVariants.tone`).
enum CardTone { white, line, tint, surface, ink, accent, dashed }

/// The blueprint "wireframe object": square, 1 px border, registration-mark
/// corners. `tone: ink` is the attention state (overdue, absence, low attendance).
class BlueprintCard extends StatelessWidget {
  const BlueprintCard({
    super.key,
    required this.child,
    this.tone = CardTone.white,
    this.padding = const EdgeInsets.all(14),
    this.onTap,
    this.corners = true,
    this.semanticLabel,
  });

  final Widget child;
  final CardTone tone;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final bool corners;
  final String? semanticLabel;

  Color get _background => switch (tone) {
        CardTone.line || CardTone.dashed => Colors.transparent,
        CardTone.tint => ExaColors.accent100,
        CardTone.surface => ExaColors.surface,
        _ => Colors.white,
      };

  Color get _border => switch (tone) {
        CardTone.ink => ExaColors.ink,
        CardTone.accent => ExaColors.accent,
        _ => ExaColors.divider,
      };

  @override
  Widget build(BuildContext context) {
    Widget body = Padding(padding: padding, child: child);
    if (onTap != null) {
      body = Material(
        type: MaterialType.transparency,
        child: InkWell(onTap: onTap, hoverColor: ExaColors.accent100, highlightColor: ExaColors.accent100, child: body),
      );
    }
    final decorated = CustomPaint(
      foregroundPainter: _FramePainter(color: _border, dashed: tone == CardTone.dashed, corners: corners),
      child: ColoredBox(color: _background, child: body),
    );
    return Semantics(
      container: true,
      button: onTap != null,
      label: semanticLabel,
      child: decorated,
    );
  }
}

class _FramePainter extends CustomPainter {
  _FramePainter({required this.color, required this.dashed, required this.corners});
  final Color color;
  final bool dashed;
  final bool corners;

  @override
  void paint(Canvas canvas, Size size) {
    final border = Paint()
      ..color = color
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;
    final rect = Rect.fromLTWH(0.5, 0.5, size.width - 1, size.height - 1);
    if (dashed) {
      _dashedRect(canvas, rect, border);
    } else {
      canvas.drawRect(rect, border);
    }
    if (!corners) return;
    // Registration marks: an 11 px cross centred on each corner (drawn outside the box).
    final mark = Paint()
      ..color = ExaColors.corner
      ..strokeWidth = 1;
    const arm = 5.5;
    for (final p in [Offset.zero, Offset(size.width, 0), Offset(0, size.height), Offset(size.width, size.height)]) {
      canvas
        ..drawLine(p.translate(-arm, 0), p.translate(arm, 0), mark)
        ..drawLine(p.translate(0, -arm), p.translate(0, arm), mark);
    }
  }

  void _dashedRect(Canvas canvas, Rect r, Paint paint) {
    const dash = 4.0;
    const gap = 3.0;
    void line(Offset a, Offset b) {
      final length = (b - a).distance;
      final dir = (b - a) / length;
      for (var d = 0.0; d < length; d += dash + gap) {
        canvas.drawLine(a + dir * d, a + dir * (d + dash).clamp(0, length), paint);
      }
    }

    line(r.topLeft, r.topRight);
    line(r.topRight, r.bottomRight);
    line(r.bottomRight, r.bottomLeft);
    line(r.bottomLeft, r.topLeft);
  }

  @override
  bool shouldRepaint(_FramePainter old) => old.color != color || old.dashed != dashed || old.corners != corners;
}
