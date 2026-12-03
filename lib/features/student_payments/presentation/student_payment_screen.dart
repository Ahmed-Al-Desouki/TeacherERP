import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_teacher_erp/core/di/service_locator.dart';
import 'package:smart_teacher_erp/core/utils/show_snack_bar.dart';
import 'package:smart_teacher_erp/core/widgets/app_state_widgets.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

import 'student_payment_content.dart';
import 'student_payment_cubit.dart';

class StudentPaymentScreen extends StatelessWidget {
  const StudentPaymentScreen({super.key, required this.sessionId});
  final String sessionId;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<StudentPaymentCubit>()..loadOptions(sessionId),
    child: _StudentPaymentBody(sessionId: sessionId),
  );
}

class _StudentPaymentBody extends StatelessWidget {
  const _StudentPaymentBody({required this.sessionId});
  final String sessionId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Text(l10n.studentPaymentsTitle),
      ),
      body: BlocConsumer<StudentPaymentCubit, StudentPaymentState>(
        listenWhen: (previous, current) =>
            previous.receiptTransactionId != current.receiptTransactionId ||
            previous.error != current.error,
        listener: (context, state) {
          if (state.receiptTransactionId != null) {
            showAppSnackBar(
              context,
              message: l10n.studentPaymentSubmitted,
              type: AppSnackBarType.success,
            );
            context.read<StudentPaymentCubit>().loadOptions(sessionId);
          } else if (state.error) {
            showAppSnackBar(
              context,
              message: l10n.authGenericError,
              type: AppSnackBarType.error,
            );
          }
        },
        builder: (context, state) {
          if (state.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          final details = state.details;
          if (details == null) {
            return AppErrorState(
              message: l10n.authGenericError,
              retryLabel: l10n.workspaceRetry,
              onRetry: () =>
                  context.read<StudentPaymentCubit>().loadOptions(sessionId),
            );
          }
          return StudentPaymentContent(
            details: details,
            working: state.working,
          );
        },
      ),
    );
  }
}
