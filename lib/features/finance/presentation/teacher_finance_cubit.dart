import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/errors/failures.dart';
import '../domain/finance_models.dart';
import '../domain/finance_repository.dart';

enum TeacherFinanceTab { collections, commissions }

class TeacherFinanceState {
  TeacherFinanceState.initial()
    : period = DateTime(DateTime.now().year, DateTime.now().month),
      centerId = null,
      selectedTab = TeacherFinanceTab.collections,
      loading = false,
      loadingMoreTransactions = false,
      loadingMoreDebts = false,
      loadingMoreCommissions = false,
      errorMessage = null,
      report = null,
      commissions = null,
      commissionSummary = null;

  const TeacherFinanceState({
    required this.period,
    required this.selectedTab,
    required this.loading,
    required this.loadingMoreTransactions,
    required this.loadingMoreDebts,
    required this.loadingMoreCommissions,
    required this.errorMessage,
    this.centerId,
    this.report,
    this.commissions,
    this.commissionSummary,
  });

  final DateTime period;
  final String? centerId;
  final TeacherFinanceTab selectedTab;
  final bool loading;
  final bool loadingMoreTransactions;
  final bool loadingMoreDebts;
  final bool loadingMoreCommissions;
  final String? errorMessage;
  final MonthlyCollectionReport? report;
  final FinancePage<TeacherPlatformCommission>? commissions;
  final TeacherPlatformCommissionSummary? commissionSummary;

  bool get isBusy =>
      loading ||
      loadingMoreTransactions ||
      loadingMoreDebts ||
      loadingMoreCommissions;

  TeacherFinanceState copyWith({
    DateTime? period,
    String? centerId,
    bool clearCenter = false,
    TeacherFinanceTab? selectedTab,
    bool? loading,
    bool? loadingMoreTransactions,
    bool? loadingMoreDebts,
    bool? loadingMoreCommissions,
    String? errorMessage,
    bool clearError = false,
    MonthlyCollectionReport? report,
    bool clearReport = false,
    FinancePage<TeacherPlatformCommission>? commissions,
    bool clearCommissions = false,
    TeacherPlatformCommissionSummary? commissionSummary,
    bool clearCommissionSummary = false,
  }) => TeacherFinanceState(
    period: period ?? this.period,
    centerId: clearCenter ? null : centerId ?? this.centerId,
    selectedTab: selectedTab ?? this.selectedTab,
    loading: loading ?? this.loading,
    loadingMoreTransactions:
        loadingMoreTransactions ?? this.loadingMoreTransactions,
    loadingMoreDebts: loadingMoreDebts ?? this.loadingMoreDebts,
    loadingMoreCommissions:
        loadingMoreCommissions ?? this.loadingMoreCommissions,
    errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    report: clearReport ? null : report ?? this.report,
    commissions: clearCommissions ? null : commissions ?? this.commissions,
    commissionSummary: clearCommissionSummary
        ? null
        : commissionSummary ?? this.commissionSummary,
  );
}

class TeacherFinanceCubit extends Cubit<TeacherFinanceState> {
  TeacherFinanceCubit(this._repository)
    : super(TeacherFinanceState.initial());

  static const _pageSize = 20;
  final FinanceRepository _repository;

  Future<void> load({
    DateTime? period,
    String? centerId,
    bool setCenter = false,
  }) async {
    if (state.loading || state.loadingMoreTransactions || state.loadingMoreDebts || state.loadingMoreCommissions) return;
    final targetPeriod = period == null
        ? state.period
        : DateTime(period.year, period.month);
    final targetCenterId = setCenter ? centerId : state.centerId;
    emit(
      state.copyWith(
        period: targetPeriod,
        centerId: targetCenterId,
        clearCenter: setCenter && centerId == null,
        loading: true,
        clearError: true,
        clearReport: true,
        clearCommissions: true,
        clearCommissionSummary: true,
      ),
    );
    try {
      final results = await Future.wait<Object>([
        _repository.loadMonthlyCollections(
          year: targetPeriod.year,
          month: targetPeriod.month,
          page: 1,
          pageSize: _pageSize,
          debtPage: 1,
          debtPageSize: _pageSize,
          centerId: targetCenterId,
        ),
        _repository.loadTeacherCommissions(
          year: targetPeriod.year,
          month: targetPeriod.month,
          unsettledOnly: false,
          page: 1,
          pageSize: _pageSize,
          centerId: targetCenterId,
        ),
        _repository.loadTeacherCommissionSummary(
          year: targetPeriod.year,
          month: targetPeriod.month,
          centerId: targetCenterId,
        ),
      ]);
      emit(
        state.copyWith(
          loading: false,
          report: results[0] as MonthlyCollectionReport,
          commissions: results[1] as FinancePage<TeacherPlatformCommission>,
          commissionSummary:
              results[2] as TeacherPlatformCommissionSummary,
          clearError: true,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          loading: false,
          errorMessage: _errorMessage(error),
        ),
      );
    }
  }

  void selectTab(TeacherFinanceTab tab) =>
      emit(state.copyWith(selectedTab: tab));

  Future<void> changeMonth(int monthOffset) async {
    if (state.loading) return;
    await load(
      period: DateTime(state.period.year, state.period.month + monthOffset),
    );
  }

  Future<void> changeCenter(String? centerId) async {
    if (centerId == state.centerId) return;
    await load(centerId: centerId, setCenter: true);
  }

  Future<void> loadMoreTransactions() async {
    final report = state.report;
    if (report == null ||
        state.loading ||
        state.loadingMoreTransactions ||
        !report.transactions.hasMore) {
      return;
    }
    emit(state.copyWith(loadingMoreTransactions: true, clearError: true));
    try {
      final next = await _repository.loadMonthlyCollections(
        year: state.period.year,
        month: state.period.month,
        page: report.transactions.page + 1,
        pageSize: _pageSize,
        debtPage: report.outstandingDebts.page,
        debtPageSize: _pageSize,
        centerId: state.centerId,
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
    if (report == null ||
        state.loading ||
        state.loadingMoreDebts ||
        !report.outstandingDebts.hasMore) {
      return;
    }
    emit(state.copyWith(loadingMoreDebts: true, clearError: true));
    try {
      final next = await _repository.loadMonthlyCollections(
        year: state.period.year,
        month: state.period.month,
        page: report.transactions.page,
        pageSize: _pageSize,
        debtPage: report.outstandingDebts.page + 1,
        debtPageSize: _pageSize,
        centerId: state.centerId,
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

  Future<void> loadMoreCommissions() async {
    final current = state.commissions;
    if (current == null ||
        state.loading ||
        state.loadingMoreCommissions ||
        !current.hasMore) {
      return;
    }
    emit(state.copyWith(loadingMoreCommissions: true, clearError: true));
    try {
      final next = await _repository.loadTeacherCommissions(
        year: state.period.year,
        month: state.period.month,
        unsettledOnly: false,
        page: current.page + 1,
        pageSize: _pageSize,
        centerId: state.centerId,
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

  String? _errorMessage(Object error) => error is DioException
      ? ServerFailure.fromDioException(error).errmessage
      : null;
}
