import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_spacing.dart';

/// Performance band labels — must match backend rules.
String performanceLabel(double percentage) {
  if (percentage >= 80) return 'Strong';
  if (percentage >= 60) return 'Good';
  if (percentage >= 50) return 'Average';
  return 'Needs Improvement';
}

/// Topic row: name, status pill, percentage and an animated bar.
class TopicProgressBar extends StatelessWidget {
  const TopicProgressBar({
    super.key,
    required this.topic,
    required this.percentage,
    this.showStatus = true,
  });

  final String topic;
  final double percentage;
  final bool showStatus;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final value = percentage.clamp(0, 100).toDouble();
    final color = AppColors.forPercentage(value);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(topic,
                  style: textTheme.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
            ),
            if (showStatus) ...[
              StatusPill(label: performanceLabel(value), color: color),
              const SizedBox(width: AppSpacing.xs),
            ],
            Text('${value.round()}%',
                style: textTheme.titleSmall?.copyWith(color: color)),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: value / 100),
          duration: const Duration(milliseconds: 900),
          curve: Curves.easeOutCubic,
          builder: (context, v, _) => ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: v,
              minHeight: 8,
              color: color,
              backgroundColor: color.withValues(alpha: 0.12),
            ),
          ),
        ),
      ],
    );
  }
}

/// Small coloured label, e.g. "Strong", "Passed", "In progress".
class StatusPill extends StatelessWidget {
  const StatusPill({super.key, required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(color: color, letterSpacing: 0.2),
      ),
    );
  }
}
