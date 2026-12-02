import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/widgets/app_state_widgets.dart';
import '../../../l10n/app_localizations.dart';

class StudentNoMembershipState extends StatelessWidget {
  const StudentNoMembershipState({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppEmptyState(
      title: l10n.studentNoGroup,
      description: l10n.enrollmentNoActiveGroups,
      icon: Icons.groups_outlined,
      actionLabel: l10n.studentEnrollments,
      onAction: () => context.push(AppRouter.kMyEnrollments),
    );
  }
}
