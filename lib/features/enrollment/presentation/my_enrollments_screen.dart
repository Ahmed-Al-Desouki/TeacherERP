import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_state_widgets.dart';
import '../../../l10n/app_localizations.dart';
import 'enrollment_actions.dart';
import 'enrollment_cards.dart';
import 'enrollment_cubit.dart';
import 'enrollment_state.dart';

class MyEnrollmentsScreen extends StatelessWidget {
  const MyEnrollmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return AppScaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Text(strings.enrollmentMyRequests),
      ),
      body: BlocBuilder<EnrollmentCubit, EnrollmentState>(
        builder: (context, state) {
          final cubit = context.read<EnrollmentCubit>();
          if (state.loadStatus == EnrollmentLoadStatus.loading &&
              state.enrollments.isEmpty &&
              state.studentRequests.isEmpty) {
            return const AppLoadingState();
          }
          if (state.loadStatus == EnrollmentLoadStatus.failure &&
              state.enrollments.isEmpty &&
              state.studentRequests.isEmpty) {
            return AppErrorState(
              message: state.loadError ?? strings.authGenericError,
              retryLabel: strings.workspaceRetry,
              onRetry: cubit.loadMine,
            );
          }

          final entries = <Widget>[
            FilledButton.icon(
              onPressed: state.isActing
                  ? null
                  : () => unawaited(
                      requestEnrollmentByCode(context: context, cubit: cubit),
                    ),
              icon: const Icon(Icons.qr_code_2_rounded),
              label: Text(strings.enrollmentRequestByCode),
            ),
            const SizedBox(height: 18),
            _SectionHeading(
              title: strings.enrollmentActiveGroups,
              icon: Icons.school_outlined,
            ),
            const SizedBox(height: 8),
            if (state.enrollments.isEmpty)
              _EmptySection(title: strings.enrollmentNoActiveGroups)
            else
              for (final enrollment in state.enrollments) ...[
                StudentEnrollmentCard(
                  key: ValueKey(enrollment.id),
                  enrollment: enrollment,
                ),
                const SizedBox(height: 8),
              ],
            const SizedBox(height: 12),
            _SectionHeading(
              title: strings.enrollmentPendingRequests,
              icon: Icons.assignment_outlined,
            ),
            const SizedBox(height: 8),
            if (state.studentRequests.isEmpty)
              _EmptySection(title: strings.enrollmentNoMyRequests)
            else
              for (final request in state.studentRequests) ...[
                StudentEnrollmentRequestCard(
                  key: ValueKey(request.id),
                  request: request,
                  isBusy: state.isActing,
                  onCancel: () => unawaited(
                    cancelStudentEnrollmentRequest(
                      context: context,
                      cubit: cubit,
                      request: request,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            if (state.loadError != null) ...[
              const SizedBox(height: 6),
              Text(
                state.loadError!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            if (state.hasMore)
              Center(
                child: TextButton.icon(
                  onPressed: state.loadingMore ? null : cubit.loadMore,
                  icon: state.loadingMore
                      ? const SizedBox.square(
                          dimension: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.expand_more_rounded),
                  label: Text(strings.enrollmentLoadMore),
                ),
              ),
          ];

          return RefreshIndicator(
            onRefresh: cubit.loadMine,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 28),
              children: entries,
            ),
          );
        },
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title, required this.icon});
  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Icon(icon, color: Theme.of(context).colorScheme.primary),
      const SizedBox(width: 8),
      Text(title, style: Theme.of(context).textTheme.titleMedium),
    ],
  );
}

class _EmptySection extends StatelessWidget {
  const _EmptySection({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.fromSTEB(12, 10, 12, 10),
    child: Text(
      title,
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    ),
  );
}
