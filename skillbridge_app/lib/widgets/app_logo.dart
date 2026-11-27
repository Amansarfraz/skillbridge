import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';

/// SkillBridge mark: a bridge arc over a rising step, drawn in code
/// so no image asset is required.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 72, this.onDark = false});

  final double size;

  /// White tile with gradient mark (for dark/gradient backgrounds).
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: onDark ? Colors.white : null,
        gradient: onDark ? null : AppColors.brandGradient,
        borderRadius: BorderRadius.circular(size * 0.28),
        boxShadow: [
          BoxShadow(
            color: (onDark ? Colors.black : AppColors.primary).withValues(alpha: 0.18),
            blurRadius: size * 0.3,
            offset: Offset(0, size * 0.1),
          ),
        ],
      ),
      child: CustomPaint(
        painter: _BridgeMarkPainter(color: onDark ? AppColors.primary : Colors.white),
      ),
    );
  }
}

class _BridgeMarkPainter extends CustomPainter {
  _BridgeMarkPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = w * 0.075;

    // Bridge arc
    final arc = Path()
      ..moveTo(w * 0.22, h * 0.64)
      ..quadraticBezierTo(w * 0.5, h * 0.22, w * 0.78, h * 0.64);
    canvas.drawPath(arc, stroke);

    // Deck
    canvas.drawLine(Offset(w * 0.2, h * 0.72), Offset(w * 0.8, h * 0.72), stroke);

    // Pillars
    final thin = Paint()
      ..color = color.withValues(alpha: 0.85)
      ..strokeCap = StrokeCap.round
      ..strokeWidth = w * 0.05;
    canvas.drawLine(Offset(w * 0.38, h * 0.47), Offset(w * 0.38, h * 0.72), thin);
    canvas.drawLine(Offset(w * 0.62, h * 0.47), Offset(w * 0.62, h * 0.72), thin);

    // Accent dot (the "future")
    canvas.drawCircle(
      Offset(w * 0.5, h * 0.3),
      w * 0.055,
      Paint()..color = AppColors.accent,
    );
  }

  @override
  bool shouldRepaint(_BridgeMarkPainter old) => old.color != color;
}
