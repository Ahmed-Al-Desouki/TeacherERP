import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/errors/failures.dart';
import '../domain/finance_models.dart';
import '../domain/finance_repository.dart';

class ReceiptApprovalsState {
  const ReceiptApprovalsState({
    this.items = const [],
    this.loading = false,
    this.loadingMore = false,
    this.error = false,
    this.errorMessage,
    this.page = 1,
    this.totalCount = 0,
    this.busyTransactionId,
    this.decisionSequence = 0,
    this.decisionError = false,
    this.lastDecisionApproved = true,
  });

  final List<PendingFinanceReceipt> items;
  final bool loading;
  final bool loadingMore;
  final bool error;
  final String? errorMessage;
  final int page;
  final int totalCount;
  final String? busyTransactionId;
  final int decisionSequence;
  final bool decisionError;
  final bool lastDecisionApproved;

  bool get hasMore => items.length < totalCount;
}

class ReceiptApprovalsCubit extends Cubit<ReceiptApprovalsState> {
  ReceiptApprovalsCubit(this._repository)
    : super(const ReceiptApprovalsState());

  static const _pageSize = 20;
  final FinanceRepository _repository;

  Future<void> load({bool nextPage = false}) async {
    if (state.loading ||
        state.loadingMore ||
        state.busyTransactionId != null ||
        (nextPage && !state.hasMore)) {
      return;
    }
    final requestedPage = nextPage ? state.page + 1 : 1;
    final oldItems = state.items;
    emit(
      ReceiptApprovalsState(
        items: nextPage ? oldItems : const [],
        loading: !nextPage,
        loadingMore: nextPage,
        page: state.page,
        totalCount: state.totalCount,
        decisionSequence: state.decisionSequence,
      ),
    );
    try {
      final result = await _repository.loadPendingReceipts(
        page: requestedPage,
        pageSize: _pageSize,
      );
      emit(
        ReceiptApprovalsState(
          items: [
            ...(nextPage ? oldItems : const <PendingFinanceReceipt>[]),
            ...result.items,
          ],
          page: result.page,
          totalCount: result.totalCount,
          decisionSequence: state.decisionSequence,
        ),
      );
    } catch (error) {
      emit(
        ReceiptApprovalsState(
          items: oldItems,
          page: state.page,
          totalCount: state.totalCount,
          error: true,
          errorMessage: _errorMessage(error),
          decisionSequence: state.decisionSequence,
        ),
      );
    }
  }

  Future<void> decide(
    String transactionId, {
    required bool approve,
  }) async {
    if (state.busyTransactionId != null) return;
    final before = state;
    emit(
      ReceiptApprovalsState(
        items: before.items,
        page: before.page,
        totalCount: before.totalCount,
        busyTransactionId: transactionId,
        decisionSequence: before.decisionSequence,
      ),
    );
    try {
      await _repository.decideReceipt(
        transactionId: transactionId,
        approve: approve,
      );
      final remainingItems = before.items
          .where((item) => item.id != transactionId)
          .toList(growable: false);
      final sequence = before.decisionSequence + 1;
      emit(
        ReceiptApprovalsState(
          items: remainingItems,
          page: before.page,
          totalCount: (before.totalCount - 1)
              .clamp(0, before.totalCount)
              .toInt(),
          decisionSequence: sequence,
          lastDecisionApproved: approve,
        ),
      );
      try {
        final refreshed = await _repository.loadPendingReceipts(
          page: 1,
          pageSize: _pageSize,
        );
        emit(
          ReceiptApprovalsState(
            items: refreshed.items,
            page: refreshed.page,
            totalCount: refreshed.totalCount,
            decisionSequence: sequence,
            lastDecisionApproved: approve,
          ),
        );
      } catch (_) {
        // The confirmed decision is reflected locally; pull-to-refresh retries the queue.
      }
    } catch (error) {
      emit(
        ReceiptApprovalsState(
          items: before.items,
          page: before.page,
          totalCount: before.totalCount,
          error: true,
          errorMessage: _errorMessage(error),
          decisionSequence: before.decisionSequence + 1,
          decisionError: true,
          lastDecisionApproved: approve,
        ),
      );
    }
  }

  String? _errorMessage(Object error) => error is DioException
      ? ServerFailure.fromDioException(error).errmessage
      : null;
}
