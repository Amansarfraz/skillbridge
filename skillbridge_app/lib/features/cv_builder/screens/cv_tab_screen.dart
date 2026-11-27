import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../widgets/widgets.dart';

/// CV Builder tab root. Becomes Template Selection in Phase 6.
class CvTabScreen extends StatelessWidget {
  const CvTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PhasePlaceholder(
      title: 'CV Builder',
      icon: Icons.description_rounded,
      phase: 6,
      color: AppColors.success,
      description: 'Build a professional CV, preview it and export a PDF you can save or share.',
      upcoming: [
        'Two templates: Modern Professional and Classic Professional',
        'Education, projects, experience, certifications and languages',
        'Fresher CV support (no work experience needed)',
        'Completion percentage',
        'PDF preview, save and share on Android',
      ],
    );
  }
}
