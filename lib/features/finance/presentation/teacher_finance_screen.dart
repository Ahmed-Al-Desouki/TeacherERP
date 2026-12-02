import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_teacher_erp/core/di/service_locator.dart';
import 'package:smart_teacher_erp/core/utils/show_snack_bar.dart';
import 'package:smart_teacher_erp/core/widgets/app_state_widgets.dart';
import 'package:smart_teacher_erp/features/home/presentation/widgets/dashboard_center_filter.dart';
import 'package:smart_teacher_erp/features/workspace/presentation/workspace_cubit.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

import 'teacher_finance_cubit.dart';
import 'teacher_finance_widgets.dart';

class TeacherFinanceScreen extends StatelessWidget {
  const TeacherFinanceScreen({super.key});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => getIt<TeacherFinanceCubit>()..load()),
      BlocProvider(
        create: (_) => getIt<WorkspaceCubit>()
          ..load(
            administrator: false,
            teacherDashboardEnabled: false,
            tenantWorkspaceEnabled: false,
          ),
      ),
    ],
    child: const _TeacherFinanceBody(),
  );
}

class _TeacherFinanceBody extends StatelessWidget {
  const _TeacherFinanceBody();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Text(l10n.teacherFinanceTitle),
      ),
      body: BlocConsumer<TeacherFinanceCubit, TeacherFinanceState>(
        listenWhen: (previous, current) =>
            previous.errorMessage != current.errorMessage &&
            current.errorMessage != null,
        listener: (context, state) => showAppSnackBar(
          context,
          message: state.errorMessage ?? l10n.authGenericError,
          type: AppSnackBarType.error,
        ),
        builder: (context, state) {
          if (state.loading && state.report == null) {
            return const TeacherFinanceLoading();
          }
          if (state.report == null) {
            return AppErrorState(
              message: state.errorMessage ?? l10n.authGenericError,
              retryLabel: l10n.workspaceRetry,
              onRetry: () => context.read<TeacherFinanceCubit>().load(),
            );
          }
          final centers = context.watch<WorkspaceCubit>().state.centers;
          return RefreshIndicator(
            onRefresh: () => context.read<TeacherFinanceCubit>().load(),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 28),
              children: [
                FinancePeriodPicker(
                  period: state.period,
                  enabled: !state.isBusy,
                  onPrevious: () =>
                      context.read<TeacherFinanceCubit>().changeMonth(-1),
                  onNext: () =>
                      context.read<TeacherFinanceCubit>().changeMonth(1),
                ),
                if (centers.length > 1) ...[
                  const SizedBox(height: 12),
                  DashboardCenterFilter(
                    centers: centers,
                    selectedCenterId: state.centerId,
                    loading: state.isBusy,
                    errorMessage: null,
                    onSelected: context
                        .read<TeacherFinanceCubit>()
                        .changeCenter,
                  ),
                ],
                const SizedBox(height: 16),
                SegmentedButton<TeacherFinanceTab>(
                  segments: [
                    ButtonSegment(
                      value: TeacherFinanceTab.collections,
                      icon: const Icon(Icons.payments_outlined),
                      label: Text(l10n.teacherFinanceCollectionsTab),
                    ),
                    ButtonSegment(
                      value: TeacherFinanceTab.commissions,
                      icon: const Icon(Icons.account_balance_outlined),
                      label: Text(l10n.teacherFinanceCommissionsTab),
                    ),
                  ],
                  selected: {state.selectedTab},
                  onSelectionChanged: (selection) => context
                      .read<TeacherFinanceCubit>()
                      .selectTab(selection.first),
                ),
                const SizedBox(height: 16),
                if (state.selectedTab == TeacherFinanceTab.collections)
                  TeacherCollectionsTab(
                    report: state.report!,
                    loadingTransactions: state.loadingMoreTransactions,
                    loadingDebts: state.loadingMoreDebts,
                    onLoadTransactions: context
                        .read<TeacherFinanceCubit>()
                        .loadMoreTransactions,
                    onLoadDebts: context
                        .read<TeacherFinanceCubit>()
                        .loadMoreDebts,
                  )
                else
                  TeacherCommissionsTab(
                    summary: state.commissionSummary,
                    commissions: state.commissions,
                    loadingMore: state.loadingMoreCommissions,
                    onLoadMore: context
                        .read<TeacherFinanceCubit>()
                        .loadMoreCommissions,
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
