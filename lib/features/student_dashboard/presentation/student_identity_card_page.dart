import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_teacher_erp/core/widgets/app_state_widgets.dart';
import 'package:smart_teacher_erp/features/student_dashboard/presentation/student_dashboard_cubit.dart';
import 'package:smart_teacher_erp/features/student_dashboard/presentation/student_identity_card.dart';
import 'package:smart_teacher_erp/features/student_dashboard/presentation/student_no_membership_state.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

class StudentIdentityCardPage extends StatelessWidget {
  const StudentIdentityCardPage({super.key, required this.studentId});

  final String studentId;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<StudentDashboardCubit, StudentDashboardState>(
        builder: (context, state) {
          final l10n = AppLocalizations.of(context)!;
          if (state.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.noMembership) return const StudentNoMembershipState();
          final data = state.data;
          final card = data?.card;
          if (card == null) {
            return AppErrorState(
              message: l10n.authGenericError,
              retryLabel: l10n.workspaceRetry,
              onRetry: () =>
                  context.read<StudentDashboardCubit>().load(studentId),
            );
          }
          return Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 24, 16, 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                StudentIdentityCard(
                  card: card,
                  isOffline: data?.isOffline ?? false,
                ),
              ],
            ),
          );
        },
      );
}
