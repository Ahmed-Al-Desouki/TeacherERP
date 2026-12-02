import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:smart_teacher_erp/core/di/service_locator.dart';
import 'package:smart_teacher_erp/core/utils/show_snack_bar.dart';
import 'package:smart_teacher_erp/core/widgets/app_state_widgets.dart';
import 'package:smart_teacher_erp/l10n/app_localizations.dart';

import 'administration_finance_cubit.dart';
import 'administration_finance_widgets.dart';
import 'administration_paymob_review_flow.dart';
import 'teacher_finance_widgets.dart';

class AdministrationFinanceScreen extends StatelessWidget {
  const AdministrationFinanceScreen({super.key, this.initialTab});

  final AdministrationFinanceTab? initialTab;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) {
      final cubit = getIt<AdministrationFinanceCubit>();
      if (initialTab != null) cubit.selectTab(initialTab!);
      return cubit..load();
    },
    child: const _AdministrationFinanceBody(),
  );
}

class _AdministrationFinanceBody extends StatelessWidget {
  const _AdministrationFinanceBody();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: Text(l10n.adminFinanceTitle),
      ),
      body: BlocConsumer<AdministrationFinanceCubit, AdministrationFinanceState>(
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
          if (state.report == null ||
              state.adjustments == null ||
              state.commissionSummaries == null ||
              state.commissions == null ||
              state.commissionSettings == null) {
            return AppErrorState(
              message: state.errorMessage ?? l10n.authGenericError,
              retryLabel: l10n.workspaceRetry,
              onRetry: () => context.read<AdministrationFinanceCubit>().load(),
            );
          }
          final cubit = context.read<AdministrationFinanceCubit>();
          return RefreshIndicator(
            onRefresh: cubit.load,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 28),
              children: [
                FinancePeriodPicker(
                  period: state.period,
                  enabled: !state.isBusy,
                  onPrevious: () => cubit.changeMonth(-1),
                  onNext: () => cubit.changeMonth(1),
                ),
                const SizedBox(height: 16),
                SegmentedButton<AdministrationFinanceTab>(
                  segments: [
                    ButtonSegment(
                      value: AdministrationFinanceTab.collections,
                      icon: const Icon(Icons.payments_outlined),
                      label: Text(l10n.adminFinanceCollectionsTab),
                    ),
                    ButtonSegment(
                      value: AdministrationFinanceTab.paymobReviews,
                      icon: const Icon(Icons.fact_check_outlined),
                      label: Text(l10n.adminFinancePaymobReviewsTab),
                    ),
                    ButtonSegment(
                      value: AdministrationFinanceTab.commissions,
                      icon: const Icon(Icons.account_balance_outlined),
                      label: Text(l10n.adminFinanceCommissionsTab),
                    ),
                  ],
                  selected: {state.selectedTab},
                  onSelectionChanged: (selection) =>
                      cubit.selectTab(selection.first),
                ),
                const SizedBox(height: 16),
                switch (state.selectedTab) {
                  AdministrationFinanceTab.collections =>
                    TeacherCollectionsTab(
                      report: state.report!,
                      loadingTransactions: state.loadingMoreTransactions,
                      loadingDebts: state.loadingMoreDebts,
                      onLoadTransactions: cubit.loadMoreTransactions,
                      onLoadDebts: cubit.loadMoreDebts,
                    ),
                  AdministrationFinanceTab.paymobReviews =>
                    AdministrationPaymobReviewsTab(
                      page: state.adjustments!,
                      busyId: state.resolvingAdjustmentId,
                      loadingMore: state.loadingMoreAdjustments,
                      onLoadMore: cubit.loadMoreAdjustments,
                      onResolve: (item, approved) =>
                          openPaymobResolutionDialog(context, item, approved),
                    ),
                  AdministrationFinanceTab.commissions =>
                    AdministrationCommissionsTab(
                      summaries: state.commissionSummaries!,
                      commissions: state.commissions!,
                      settings: state.commissionSettings!,
                      loadingMore: state.loadingMoreCommissions,
                      savingSettings: state.savingSettings,
                      onLoadMore: cubit.loadMoreCommissions,
                      onSaveSettings: (amounts) async {
                        final saved = await cubit.saveCommissionSettings(
                          perSessionAmount: amounts.$1,
                          monthlySubscriptionAmount: amounts.$2,
                        );
                        if (saved != null && context.mounted) {
                          showAppSnackBar(
                            context,
                            message: l10n.adminFinanceSettingsSaved,
                            type: AppSnackBarType.success,
                          );
                        }
                      },
                    ),
                },
              ],
            ),
          );
        },
      ),
    );
  }
}
