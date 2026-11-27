import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';

/// Animated circular score indicator (0–100).
/// If [percentage] is null the ring is empty and shows "—".
class ScoreRing extends StatelessWidget {
  const ScoreRing({
    super.key,
    required this.percentage,
    this.size = 120,
    this.strokeWidth = 10,
    this.label,
    this.color,
    this.trackColor,
    this.valueStyle,
    this.labelStyle,
  });

  final double? percentage;
  final double size;
  final double strokeWidth;
  final String? label;
  final Color? color;
  final Color? trackColor;
  final TextStyle? valueStyle;
  final TextStyle? labelStyle;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final target = (percentage ?? 0).clamp(0, 100).toDouble();
    final ringColor = color ?? AppColors.forPercentage(target);

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: target),
      duration: const Duration(milliseconds: 1100),
      curve: Curves.easeOutCubic,
      builder: (context, value, _) {
        return SizedBox(
          width: size,
          height: size,
          child: CustomPaint(
            painter: _RingPainter(
              progress: value / 100,
              color: ringColor,
              trackColor: trackColor ?? ringColor.withValues(alpha: 0.12),
              strokeWidth: strokeWidth,
            ),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    percentage == null ? '—' : '${value.round()}%',
                    style: valueStyle ??
                        textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: size * 0.22,
                        ),
                  ),
                  if (label != null)
                    Text(
                      label!,
                      style: labelStyle ?? textTheme.labelMedium,
                      textAlign: TextAlign.center,
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.progress,
    required this.color,
    required this.trackColor,
    required this.strokeWidth,
  });

  final double progress;
  final Color color;
  final Color trackColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = (size.shortestSide - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final track = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, track);

    if (progress <= 0) return;
    final arc = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = strokeWidth;
    canvas.drawArc(rect, -math.pi / 2, 2 * math.pi * progress, false, arc);
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.progress != progress || old.color != color || old.trackColor != trackColor;
}
