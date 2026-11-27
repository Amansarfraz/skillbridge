import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_spacing.dart';
import 'app_card.dart';
import 'fade_slide_in.dart';

/// Honest placeholder for a tab whose feature arrives in a later phase.
/// It shows no fake data — only what is coming and when.
class PhasePlaceholder extends StatelessWidget {
  const PhasePlaceholder({
    super.key,
    required this.title,
    required this.icon,
    required this.phase,
    required this.description,
    required this.upcoming,
    this.color = AppColors.primary,
    this.footer,
  });

  final String title;
  final IconData icon;
  final int phase;
  final String description;
  final List<String> upcoming;
  final Color color;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenPadding, AppSpacing.xs, AppSpacing.screenPadding, AppSpacing.xxl),
        children: [
          FadeSlideIn(
            child: AppCard(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconBadge(icon: icon, color: color, size: 52),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: AppColors.warningSoft,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'Coming in Phase $phase',
                          style: textTheme.labelSmall?.copyWith(color: AppColors.warning),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(title, style: textTheme.headlineSmall),
                  const SizedBox(height: AppSpacing.xs),
                  Text(description,
                      style: textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary)),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text('What this tab will do', style: textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          for (var i = 0; i < upcoming.length; i++)
            FadeSlideIn(
              delay: Duration(milliseconds: 80 + i * 60),
              child: Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Icon(Icons.check_circle_outline_rounded, size: 18, color: color),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(child: Text(upcoming[i], style: textTheme.bodyMedium)),
                  ],
                ),
              ),
            ),
          if (footer != null) ...[
            const SizedBox(height: AppSpacing.lg),
            footer!,
          ],
        ],
      ),
    );
  }
}
