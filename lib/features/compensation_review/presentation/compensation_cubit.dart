import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/errors/failures.dart';
import '../domain/compensation_models.dart';
import '../domain/compensation_repository.dart';

class CompensationState {
  const CompensationState({
    this.items = const [],
    this.loading = false,
    this.loadingMore = false,
    this.error = false,
    this.errorMessage,
    this.page = 1,
    this.totalCount = 0,
    this.busyRecordId,
  });
  final List<PendingCompensation> items;
  final bool loading;
  final bool loadingMore;
  final bool error;
  final String? errorMessage;
  final int page;
  final int totalCount;
  final String? busyRecordId;
  bool get hasMore => items.length < totalCount;
}

class CompensationCubit extends Cubit<CompensationState> {
  CompensationCubit(this._repository)
    : super(const CompensationState());
  final CompensationRepository _repository;

  Future<void> load({bool nextPage = false}) async {
    if (state.loading ||
        state.loadingMore ||
        state.busyRecordId != null ||
        (nextPage && !state.hasMore))
      return;
    final page = nextPage ? state.page + 1 : 1;
    emit(
      CompensationState(
        items: nextPage ? state.items : const [],
        loading: !nextPage,
        loadingMore: nextPage,
        page: state.page,
        totalCount: state.totalCount,
      ),
    );
    try {
      final result = await _repository.loadPending(page: page, pageSize: 20);
      emit(
        CompensationState(
          items: [
            ...(nextPage ? state.items : const <PendingCompensation>[]),
            ...result.items,
          ],
          page: result.page,
          totalCount: result.totalCount,
        ),
      );
    } catch (error) {
      final message = error is DioException
          ? ServerFailure.fromDioException(error).errmessage
          : null;
      emit(
        CompensationState(
          items: state.items,
          page: state.page,
          totalCount: state.totalCount,
          error: true,
          errorMessage: message,
        ),
      );
    }
  }

  Future<void> decide(String recordId, {required bool approve}) async {
    if (state.busyRecordId != null) return;
    emit(
      CompensationState(
        items: state.items,
        page: state.page,
        totalCount: state.totalCount,
        busyRecordId: recordId,
      ),
    );
    try {
      await _repository.decide(recordId: recordId, approve: approve);
      final refreshed = await _repository.loadPending(page: 1, pageSize: 20);
      emit(
        CompensationState(
          items: refreshed.items,
          page: refreshed.page,
          totalCount: refreshed.totalCount,
        ),
      );
    } catch (error) {
      final message = error is DioException
          ? ServerFailure.fromDioException(error).errmessage
          : null;
      emit(
        CompensationState(
          items: state.items,
          page: state.page,
          totalCount: state.totalCount,
          error: true,
          errorMessage: message,
        ),
      );
    }
  }
}
