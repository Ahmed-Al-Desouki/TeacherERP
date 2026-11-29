import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../l10n/app_localizations.dart';
import '../controllers/teacher_request_cubit/teacher_request_cubit.dart';
import '../controllers/teacher_request_cubit/teacher_request_state.dart';
import '../widgets/auth_page_shell.dart';
import '../widgets/teacher_request_camera_panel.dart';
import '../widgets/teacher_request_feedback.dart';
import '../widgets/teacher_request_review_panel.dart';

class TeacherRequestScannerScreen extends StatelessWidget {
  const TeacherRequestScannerScreen({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<TeacherRequestCubit, TeacherRequestState>(
        builder: (context, state) {
          final strings = AppLocalizations.of(context)!;
          final cubit = context.read<TeacherRequestCubit>();
          final hasDecision = state.approval != null || state.wasRejected;
          final isPreviewing =
              state.operation == TeacherRequestOperation.preview;

          return AuthPageShell(
            title: strings.teacherRequestScannerTitle,
            subtitle: strings.teacherRequestScannerSubtitle,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (state.failure != null) ...[
                  TeacherRequestFeedback(failure: state.failure),
                  const SizedBox(height: 14),
                ],
                if (state.preview != null || hasDecision)
                  TeacherRequestReviewPanel(
                    preview: state.preview,
                    approval: state.approval,
                    wasRejected: state.wasRejected,
                    isLoading: state.isLoading,
                    onApprove: cubit.approveRequest,
                    onReject: (reason) => cubit.rejectRequest(reason: reason),
                    onScanAgain: cubit.resetReview,
                  )
                else if (isPreviewing)
                  const _PreviewLoadingCard()
                else
                  TeacherRequestCameraPanel(
                    onTokenScanned: cubit.previewRequest,
                  ),
              ],
            ),
          );
        },
      );
}

class _PreviewLoadingCard extends StatelessWidget {
  const _PreviewLoadingCard();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      constraints: const BoxConstraints(minHeight: 230),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: CircularProgressIndicator(color: scheme.primary),
    );
  }
}
