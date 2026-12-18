import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/tokens.dart';

/// 84 dp ring with the percentage inside; ink when below the threshold.
class AttendanceRing extends StatelessWidget {
  const AttendanceRing({super.key, required this.pct, required this.low, this.size = 84});
  final int pct;
  final bool low;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Attendance $pct%${low ? ', below threshold' : ''}',
      excludeSemantics: true,
      child: SizedBox.square(
        dimension: size,
        child: CustomPaint(
          painter: _RingPainter(pct: pct, color: low ? ExaColors.ink : ExaColors.accent),
          child: Center(
            child: Text(
              '$pct%',
              style: const TextStyle(fontFamily: ExaFonts.heading, fontWeight: FontWeight.w600, fontSize: 20, fontFeatures: [FontFeature.tabularFigures()]),
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({required this.pct, required this.color});
  final int pct;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 10.0;
    final rect = Offset.zero & size;
    final arcRect = rect.deflate(stroke / 2);
    canvas.drawArc(arcRect, 0, math.pi * 2, false, Paint()
      ..color = ExaColors.accent100
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke);
    canvas.drawArc(arcRect, -math.pi / 2, math.pi * 2 * (pct.clamp(0, 100) / 100), false, Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke);
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.pct != pct || old.color != color;
}
