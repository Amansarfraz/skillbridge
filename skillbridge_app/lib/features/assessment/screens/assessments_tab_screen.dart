import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../widgets/widgets.dart';

/// Assessments tab root. Becomes the Skill Categories screen in Phase 3–4.
class AssessmentsTabScreen extends StatelessWidget {
  const AssessmentsTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PhasePlaceholder(
      title: 'Assessments',
      icon: Icons.quiz_rounded,
      phase: 4,
      color: AppColors.secondary,
      description: 'NSCT-style timed MCQ tests across six skill categories, scored on the server.',
      upcoming: [
        'Six categories loaded from the database',
        'Instructions, duration and passing percentage',
        'One question at a time with timer and review flags',
        'Secure submission — answers checked only on the server',
        'Results with topic-wise strengths and weak areas',
      ],
    );
  }
}
