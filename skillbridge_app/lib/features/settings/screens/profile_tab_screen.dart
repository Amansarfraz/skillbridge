import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../widgets/widgets.dart';

/// Profile tab root. Becomes Profile & Settings in Phase 2 / 8.
class ProfileTabScreen extends StatelessWidget {
  const ProfileTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PhasePlaceholder(
      title: 'Profile',
      icon: Icons.person_rounded,
      phase: 2,
      color: AppColors.accent,
      description: 'Your student profile, account security and app information.',
      upcoming: [
        'View and edit your education and career profile',
        'Change password through Firebase',
        'Secure logout with confirmation',
        'About and privacy information',
      ],
    );
  }
}
