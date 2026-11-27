import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/route_names.dart';
import '../../../widgets/widgets.dart';

/// Home tab root. Replaced by the real dashboard (backend data) in Phase 3.
class HomeTabScreen extends StatelessWidget {
  const HomeTabScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PhasePlaceholder(
      title: 'Home',
      icon: Icons.dashboard_rounded,
      phase: 3,
      description:
          'Your personal dashboard. It will show only real results from your account — nothing made up.',
      upcoming: const [
        'Personal welcome and profile avatar',
        'Overall job readiness score',
        'Latest assessment score and completed assessments',
        'Weak topics preview and recommendations',
        'CV and interview practice status',
        'Quick actions: assessment, CV, interview, progress',
      ],
      footer: kDebugMode
          ? AppButton.outline(
              label: 'Open UI kit (debug only)',
              icon: Icons.palette_outlined,
              onPressed: () => context.push(Routes.uiKit),
            )
          : null,
    );
  }
}
