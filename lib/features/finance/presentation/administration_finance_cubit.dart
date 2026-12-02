import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/errors/failures.dart';
import '../domain/finance_models.dart';
import '../domain/finance_repository.dart';

enum AdministrationFinanceTab { collections, paymobReviews, commissions }

class AdministrationFinanceState {
  AdministrationFinanceState.initial()
    : period = DateTime(DateTime.now().year, DateTime.now().month),
      selectedTab = AdministrationFinanceTab.collections,
      loading = false,
      loadingMoreTransactions = false,
      loadingMoreDebts = false,
      loadingMoreAdjustments = false,
      loadingMoreCommissions = false,
      savingSettings = false,
      resolvingAdjustmentId = null,
      errorMessage = null,
      report = null,
      adjustments = null,
      commissionSummaries = null,
      commissions = null,
      commissionSettings = null;

  const AdministrationFinanceState({
    required this.period,
    required this.selectedTab,
    required this.loading,
    required this.loadingMoreTransactions,
    required this.loadingMoreDebts,
    required this.loadingMoreAdjustments,
    required this.loadingMoreCommissions,
    required this.savingSettings,
    required this.resolvingAdjustmentId,
    required this.errorMessage,
    this.report,
    this.adjustments,
    this.commissionSummaries,
    this.commissions,
    this.commissionSettings,
  });

  final DateTime period;
  final AdministrationFinanceTab selectedTab;
  final bool loading;
  final bool loadingMoreTransactions;
  final bool loadingMoreDebts;
  final bool loadingMoreAdjustments;
  final bool loadingMoreCommissions;
  final bool savingSettings;
  final String? resolvingAdjustmentId;
  final String? errorMessage;
  final MonthlyCollectionReport? report;
  final FinancePage<PendingPaymobAdjustment>? adjustments;
  final List<TeacherPlatformCommissionSummary>? commissionSummaries;
  final FinancePage<TeacherPlatformCommission>? commissions;
  final PlatformCommissionSettings? commissionSettings;

  bool get isBusy =>
      loading ||
      loadingMoreTransactions ||
      loadingMoreDebts ||
      loadingMoreAdjustments ||
      loadingMoreCommissions ||
      savingSettings ||
      resolvingAdjustmentId != null;

  AdministrationFinanceState copyWith({
    DateTime? period,
    AdministrationFinanceTab? selectedTab,
    bool? loading,
    bool? loadingMoreTransactions,
    bool? loadingMoreDebts,
    bool? loadingMoreAdjustments,
    bool? loadingMoreCommissions,
    bool? savingSettings,
    String? resolvingAdjustmentId,
    bool clearResolvingAdjustment = false,
    String? errorMessage,
    bool clearError = false,
    MonthlyCollectionReport? report,
    bool clearReport = false,
    FinancePage<PendingPaymobAdjustment>? adjustments,
    bool clearAdjustments = false,
    List<TeacherPlatformCommissionSummary>? commissionSummaries,
    bool clearCommissionSummaries = false,
    FinancePage<TeacherPlatformCommission>? commissions,
    bool clearCommissions = false,
    PlatformCommissionSettings? commissionSettings,
    bool clearCommissionSettings = false,
  }) =>
      AdministrationFinanceState(
        period: period ?? this.period,
        selectedTab: selectedTab ?? this.selectedTab,
        loading: loading ?? this.loading,
        loadingMoreTransactions:
            loadingMoreTransactions ?? this.loadingMoreTransactions,
        loadingMoreDebts: loadingMoreDebts ?? this.loadingMoreDebts,
        loadingMoreAdjustments:
            loadingMoreAdjustments ?? this.loadingMoreAdjustments,
        loadingMoreCommissions:
            loadingMoreCommissions ?? this.loadingMoreCommissions,
        savingSettings: savingSettings ?? this.savingSettings,
        resolvingAdjustmentId: clearResolvingAdjustment
            ? null
            : resolvingAdjustmentId ?? this.resolvingAdjustmentId,
        errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
        report: clearReport ? null : report ?? this.report,
        adjustments: clearAdjustments ? null : adjustments ?? this.adjustments,
        commissionSummaries: clearCommissionSummaries
            ? null
            : commissionSummaries ?? this.commissionSummaries,
        commissions: clearCommissions ? null : commissions ?? this.commissions,
        commissionSettings: clearCommissionSettings
            ? null
            : commissionSettings ?? this.commissionSettings,
      );
}

class AdministrationFinanceCubit
    extends Cubit<AdministrationFinanceState> {
  AdministrationFinanceCubit(this._repository)
    : super(AdministrationFinanceState.initial());

  static const _pageSize = 20;
  final FinanceRepository _repository;

  Future<void> load({DateTime? period}) async {
    if (state.isBusy) return;
    final targetPeriod = period == null
        ? state.period
        : DateTime(period.year, period.month);
    emit(
      state.copyWith(
        period: targetPeriod,
        loading: true,
        clearError: true,
        clearReport: true,
        clearAdjustments: true,
        clearCommissionSummaries: true,
        clearCommissions: true,
        clearCommissionSettings: true,
      ),
    );
    try {
      final results = await Future.wait<Object>([
        _repository.loadAdministratorMonthlyCollections(
          year: targetPeriod.year,
          month: targetPeriod.month,
          page: 1,
          pageSize: _pageSize,
          debtPage: 1,
          debtPageSize: _pageSize,
        ),
        _repository.loadPendingPaymobAdjustments(page: 1, pageSize: _pageSize),
        _repository.loadAdministratorCommissionSummaries(
          year: targetPeriod.year,
          month: targetPeriod.month,
        ),
        _repository.loadAdministratorCommissions(
          year: targetPeriod.year,
          month: targetPeriod.month,
          unsettledOnly: false,
          page: 1,
          pageSize: _pageSize,
        ),
        _repository.loadPlatformCommissionSettings(),
      ]);
      emit(
        state.copyWith(
          loading: false,
          report: results[0] as MonthlyCollectionReport,
          adjustments: results[1] as FinancePage<PendingPaymobAdjustment>,
          commissionSummaries:
              results[2] as List<TeacherPlatformCommissionSummary>,
          commissions: results[3]
              as FinancePage<TeacherPlatformCommission>,
          commissionSettings: results[4] as PlatformCommissionSettings,
          clearError: true,
        ),
      );
    } catch (error) {
      emit(state.copyWith(loading: false, errorMessage: _errorMessage(error)));
    }
  }

  void selectTab(AdministrationFinanceTab tab) =>
      emit(state.copyWith(selectedTab: tab));

  Future<void> changeMonth(int offset) async {
    if (state.isBusy) return;
    await load(period: DateTime(state.period.year, state.period.month + offset));
  }

  Future<void> loadMoreTransactions() async {
    final report = state.report;
    if (report == null || state.isBusy || !report.transactions.hasMore) return;
    emit(state.copyWith(loadingMoreTransactions: true, clearError: true));
    try {
      final next = await _repository.loadAdministratorMonthlyCollections(
        year: state.period.year,
        month: state.period.month,
        page: report.transactions.page + 1,
        pageSize: _pageSize,
        debtPage: report.outstandingDebts.page,
        debtPageSize: _pageSize,
      );
      final current = state.report ?? report;
      emit(
        state.copyWith(
          loadingMoreTransactions: false,
          report: MonthlyCollectionReport(
            year: current.year,
            month: current.month,
            totals: next.totals,
            byMethodAndType: next.byMethodAndType,
            transactions: FinancePage(
              items: [...current.transactions.items, ...next.transactions.items],
              page: next.transactions.page,
              pageSize: next.transactions.pageSize,
              totalCount: next.transactions.totalCount,
            ),
            outstandingDebts: current.outstandingDebts,
          ),
          clearError: true,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          loadingMoreTransactions: false,
          errorMessage: _errorMessage(error),
        ),
      );
    }
  }

  Future<void> loadMoreDebts() async {
    final report = state.report;
    if (report == null || state.isBusy || !report.outstandingDebts.hasMore) {
      return;
    }
    emit(state.copyWith(loadingMoreDebts: true, clearError: true));
    try {
      final next = await _repository.loadAdministratorMonthlyCollections(
        year: state.period.year,
        month: state.period.month,
        page: report.transactions.page,
        pageSize: _pageSize,
        debtPage: report.outstandingDebts.page + 1,
        debtPageSize: _pageSize,
      );
      final current = state.report ?? report;
      emit(
        state.copyWith(
          loadingMoreDebts: false,
          report: MonthlyCollectionReport(
            year: current.year,
            month: current.month,
            totals: next.totals,
            byMethodAndType: next.byMethodAndType,
            transactions: current.transactions,
            outstandingDebts: FinancePage(
              items: [
                ...current.outstandingDebts.items,
                ...next.outstandingDebts.items,
              ],
              page: next.outstandingDebts.page,
              pageSize: next.outstandingDebts.pageSize,
              totalCount: next.outstandingDebts.totalCount,
            ),
          ),
          clearError: true,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          loadingMoreDebts: false,
          errorMessage: _errorMessage(error),
        ),
      );
    }
  }

  Future<void> loadMoreAdjustments() async {
    final current = state.adjustments;
    if (current == null || state.isBusy || !current.hasMore) return;
    emit(state.copyWith(loadingMoreAdjustments: true, clearError: true));
    try {
      final next = await _repository.loadPendingPaymobAdjustments(
        page: current.page + 1,
        pageSize: _pageSize,
      );
      emit(
        state.copyWith(
          loadingMoreAdjustments: false,
          adjustments: FinancePage(
            items: [...current.items, ...next.items],
            page: next.page,
            pageSize: next.pageSize,
            totalCount: next.totalCount,
          ),
          clearError: true,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          loadingMoreAdjustments: false,
          errorMessage: _errorMessage(error),
        ),
      );
    }
  }

  Future<void> loadMoreCommissions() async {
    final current = state.commissions;
    if (current == null || state.isBusy || !current.hasMore) return;
    emit(state.copyWith(loadingMoreCommissions: true, clearError: true));
    try {
      final next = await _repository.loadAdministratorCommissions(
        year: state.period.year,
        month: state.period.month,
        unsettledOnly: false,
        page: current.page + 1,
        pageSize: _pageSize,
      );
      emit(
        state.copyWith(
          loadingMoreCommissions: false,
          commissions: FinancePage(
            items: [...current.items, ...next.items],
            page: next.page,
            pageSize: next.pageSize,
            totalCount: next.totalCount,
          ),
          clearError: true,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          loadingMoreCommissions: false,
          errorMessage: _errorMessage(error),
        ),
      );
    }
  }

  Future<PaymobAdjustmentResolution?> resolveAdjustment({
    required String reviewId,
    required bool approved,
    required double studentDebtAdjustmentAmount,
    required double commissionReversalAmount,
    required String? decisionNote,
  }) async {
    if (state.isBusy) return null;
    emit(
      state.copyWith(
        resolvingAdjustmentId: reviewId,
        clearError: true,
      ),
    );
    try {
      final result = await _repository.resolvePaymobAdjustment(
        reviewId: reviewId,
        approved: approved,
        studentDebtAdjustmentAmount: studentDebtAdjustmentAmount,
        commissionReversalAmount: commissionReversalAmount,
        decisionNote: decisionNote,
      );
      final page = state.adjustments;
      if (page != null) {
        final refreshed = await _repository.loadPendingPaymobAdjustments(
          page: page.page,
          pageSize: page.pageSize,
        );
        emit(
          state.copyWith(
            clearResolvingAdjustment: true,
            adjustments: refreshed,
            clearError: true,
          ),
        );
      } else {
        emit(state.copyWith(clearResolvingAdjustment: true, clearError: true));
      }
      return result;
    } catch (error) {
      emit(
        state.copyWith(
          clearResolvingAdjustment: true,
          errorMessage: _errorMessage(error),
        ),
      );
      return null;
    }
  }

  Future<PlatformCommissionSettings?> saveCommissionSettings({
    required double perSessionAmount,
    required double monthlySubscriptionAmount,
  }) async {
    if (state.isBusy) return null;
    emit(state.copyWith(savingSettings: true, clearError: true));
    try {
      final result = await _repository.updatePlatformCommissionSettings(
        perSessionAmount: perSessionAmount,
        monthlySubscriptionAmount: monthlySubscriptionAmount,
      );
      emit(
        state.copyWith(
          savingSettings: false,
          commissionSettings: result,
          clearError: true,
        ),
      );
      return result;
    } catch (error) {
      emit(
        state.copyWith(
          savingSettings: false,
          errorMessage: _errorMessage(error),
        ),
      );
      return null;
    }
  }

  String? _errorMessage(Object error) => error is DioException
      ? ServerFailure.fromDioException(error).errmessage
      : null;
}
