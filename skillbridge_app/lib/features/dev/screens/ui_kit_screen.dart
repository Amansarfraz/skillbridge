import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../widgets/widgets.dart';

/// Debug-only gallery of the SkillBridge UI kit.
/// Every value here is a visual SAMPLE for checking the design — this screen
/// is not reachable in release builds and never shows student data.
class UiKitScreen extends StatefulWidget {
  const UiKitScreen({super.key});

  @override
  State<UiKitScreen> createState() => _UiKitScreenState();
}

class _UiKitScreenState extends State<UiKitScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _loading = false;
  int _stateTab = 0;

  Future<void> _fakeSubmit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _loading = true);
    await Future<void>.delayed(const Duration(seconds: 1));
    if (!mounted) return;
    setState(() => _loading = false);
    AppSnack.success(context, 'Validation passed — button prevented double taps.');
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('UI Kit (debug)')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
        children: [
          _label('Sample data — design preview only'),
          GradientHeader(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Job readiness',
                          style: textTheme.titleMedium?.copyWith(color: Colors.white)),
                      const SizedBox(height: 4),
                      Text('Internal progress indicator',
                          style: textTheme.bodySmall
                              ?.copyWith(color: Colors.white.withValues(alpha: 0.8))),
                    ],
                  ),
                ),
                ScoreRing(
                  percentage: 74.5,
                  size: 96,
                  color: Colors.white,
                  trackColor: Colors.white.withValues(alpha: 0.2),
                  valueStyle: textTheme.titleLarge?.copyWith(color: Colors.white),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          const SectionHeader(title: 'Stat cards', subtitle: 'null value renders as "—"'),
          const Row(
            children: [
              Expanded(
                child: StatCard(
                    label: 'Latest score', value: '82%', icon: Icons.insights_rounded),
              ),
              SizedBox(width: AppSpacing.sm),
              Expanded(
                child: StatCard(
                  label: 'Interviews',
                  value: null,
                  icon: Icons.record_voice_over_rounded,
                  color: AppColors.secondary,
                  caption: 'No attempts yet',
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          const SectionHeader(title: 'Quick actions'),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: AppSpacing.sm,
            crossAxisSpacing: AppSpacing.sm,
            childAspectRatio: 1.15,
            children: [
              QuickActionCard(
                  icon: Icons.quiz_rounded,
                  title: 'Start Assessment',
                  subtitle: 'Test a skill category',
                  onTap: () => AppSnack.info(context, 'Quick action tapped')),
              QuickActionCard(
                  icon: Icons.description_rounded,
                  title: 'Build My CV',
                  subtitle: 'Two templates',
                  color: AppColors.success,
                  onTap: () => AppSnack.info(context, 'Quick action tapped')),
              QuickActionCard(
                  icon: Icons.record_voice_over_rounded,
                  title: 'Practice Interview',
                  subtitle: 'Text-based practice',
                  color: AppColors.secondary,
                  onTap: () => AppSnack.info(context, 'Quick action tapped')),
              QuickActionCard(
                  icon: Icons.trending_up_rounded,
                  title: 'View Progress',
                  subtitle: 'History and trends',
                  color: AppColors.accent,
                  onTap: () => AppSnack.info(context, 'Quick action tapped')),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          const SectionHeader(title: 'Topic bars'),
          const AppCard(
            child: Column(
              children: [
                TopicProgressBar(topic: 'Python Basics', percentage: 90),
                SizedBox(height: AppSpacing.md),
                TopicProgressBar(topic: 'SQL Joins', percentage: 65),
                SizedBox(height: AppSpacing.md),
                TopicProgressBar(topic: 'Networking', percentage: 55),
                SizedBox(height: AppSpacing.md),
                TopicProgressBar(topic: 'Variables', percentage: 40),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          const SectionHeader(title: 'Form + buttons'),
          AppCard(
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  AppTextField(
                    label: 'Email',
                    hint: 'you@university.edu',
                    prefixIcon: Icons.mail_outline_rounded,
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) => (v == null || !v.contains('@')) ? 'Enter a valid email' : null,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppTextField(
                    label: 'Password',
                    hint: 'At least 8 characters',
                    prefixIcon: Icons.lock_outline_rounded,
                    isPassword: true,
                    validator: (v) => (v == null || v.length < 8) ? 'Minimum 8 characters' : null,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  AppButton.gradient(
                      label: 'Validate', isLoading: _loading, onPressed: _fakeSubmit),
                  const SizedBox(height: AppSpacing.sm),
                  AppButton.outline(
                    label: 'Confirm dialog',
                    icon: Icons.logout_rounded,
                    onPressed: () async {
                      final ok = await showConfirmDialog(context,
                          title: 'Log out?',
                          message: 'You will need to sign in again.',
                          confirmLabel: 'Log out',
                          destructive: true);
                      if (!context.mounted) return;
                      AppSnack.info(context, ok ? 'Confirmed' : 'Cancelled');
                    },
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  const AppButton(label: 'Disabled', onPressed: null),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          const SectionHeader(title: 'Screen states'),
          SegmentedButton<int>(
            segments: const [
              ButtonSegment(value: 0, label: Text('Loading')),
              ButtonSegment(value: 1, label: Text('Empty')),
              ButtonSegment(value: 2, label: Text('Error')),
            ],
            selected: {_stateTab},
            showSelectedIcon: false,
            onSelectionChanged: (s) => setState(() => _stateTab = s.first),
          ),
          const SizedBox(height: AppSpacing.sm),
          AppCard(
            padding: EdgeInsets.zero,
            child: SizedBox(
              height: 340,
              child: switch (_stateTab) {
                0 => const SkeletonList(count: 3),
                1 => EmptyStateView(
                    icon: Icons.rocket_launch_rounded,
                    title: 'Take your first assessment',
                    message: 'Your scores and weak topics will appear here.',
                    actionLabel: 'Start now',
                    onAction: () => AppSnack.info(context, 'Empty-state action')),
                _ => ErrorStateView(onRetry: () => AppSnack.info(context, 'Retry tapped')),
              },
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          const SectionHeader(title: 'Logo'),
          const Row(
            children: [
              AppLogo(size: 64),
              SizedBox(width: AppSpacing.md),
              StatusPill(label: 'Passed', color: AppColors.success),
              SizedBox(width: AppSpacing.xs),
              StatusPill(label: 'Needs Improvement', color: AppColors.error),
            ],
          ),
        ],
      ),
    );
  }

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
        child: Text(text.toUpperCase(), style: Theme.of(context).textTheme.labelSmall),
      );
}
